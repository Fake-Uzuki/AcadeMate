import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/sync_engine.dart';
import '../domain/budget_analytics.dart';

class BudgetValidationException implements Exception {
  const BudgetValidationException(this.message);
  final String message;

  @override
  String toString() => message;
}

class BudgetRepository {
  BudgetRepository({
    required this.db,
    required this.userId,
    this.syncEngine,
  });

  final AppDatabase db;
  final String userId;
  final SyncEngine? syncEngine;
  static const Uuid _uuid = Uuid();

  void _notifySync() => syncEngine?.scheduleSync();

  String _nowIso() => DateTime.now().toUtc().toIso8601String();

  // ---------------------------------------------------------------------------
  // Streams
  // ---------------------------------------------------------------------------

  Stream<List<LocalExpenseCategory>> watchCategories({
    bool includeArchived = false,
  }) {
    final query = db.select(db.localExpenseCategories)
      ..where((t) {
        final base = t.userId.equals(userId) & t.deletedAt.isNull();
        return includeArchived ? base : base & t.archivedAt.isNull();
      })
      ..orderBy([(t) => OrderingTerm.asc(t.name)]);
    return query.watch();
  }

  Stream<List<LocalPaymentMethod>> watchPaymentMethods({
    bool includeArchived = false,
  }) {
    final query = db.select(db.localPaymentMethods)
      ..where((t) {
        final base = t.userId.equals(userId) & t.deletedAt.isNull();
        return includeArchived ? base : base & t.archivedAt.isNull();
      })
      ..orderBy([
        (t) => OrderingTerm.desc(t.isDefault),
        (t) => OrderingTerm.asc(t.name),
      ]);
    return query.watch();
  }

  Stream<List<LocalTransaction>> watchTransactionsForMonth(String periodMonth) {
    final prefix = monthPrefix(periodMonth);
    final query = db.select(db.localTransactions)
      ..where(
        (t) =>
            t.userId.equals(userId) &
            t.deletedAt.isNull() &
            t.transactionDate.like('$prefix%'),
      )
      ..orderBy([
        (t) => OrderingTerm.desc(t.transactionDate),
        (t) => OrderingTerm.desc(t.createdAt),
      ]);
    return query.watch();
  }

  Stream<List<LocalBudget>> watchBudgetsForMonth(String periodMonth) {
    final query = db.select(db.localBudgets)
      ..where(
        (t) =>
            t.userId.equals(userId) &
            t.deletedAt.isNull() &
            t.periodMonth.equals(periodMonth),
      );
    return query.watch();
  }

  Stream<List<LocalRecurringRule>> watchRecurringRules() {
    final query = db.select(db.localRecurringRules)
      ..where((t) => t.userId.equals(userId) & t.deletedAt.isNull())
      ..orderBy([(t) => OrderingTerm.asc(t.nextRunDate)]);
    return query.watch();
  }

  Stream<List<LocalRecurringRule>> watchDueManualRecurringRules(String todayIso) {
    final query = db.select(db.localRecurringRules)
      ..where(
        (t) =>
            t.userId.equals(userId) &
            t.deletedAt.isNull() &
            t.isActive.equals(true) &
            t.autoCreate.equals(false) &
            t.nextRunDate.isSmallerOrEqualValue(todayIso),
      )
      ..orderBy([(t) => OrderingTerm.asc(t.nextRunDate)]);
    return query.watch();
  }

  // ---------------------------------------------------------------------------
  // Transactions CRUD
  // ---------------------------------------------------------------------------

  Future<String> saveTransaction({
    String? id,
    required String transactionType, // expense | income | refund | transfer
    required int amountMinor,
    required String currencyCode,
    required String transactionDate, // YYYY-MM-DD
    required String merchantOrTitle,
    String? categoryId,
    String? paymentMethodId,
    String? destinationPaymentMethodId,
    String? refundOfTransactionId,
    String? recurringRuleId,
    String? recurringOccurrenceDate,
    String? note,
  }) async {
    final title = merchantOrTitle.trim();
    if (amountMinor <= 0) {
      throw const BudgetValidationException('Amount must be greater than zero.');
    }
    if (title.isEmpty) {
      throw const BudgetValidationException('Enter a title or merchant name.');
    }
    if (transactionType == 'transfer') {
      if (paymentMethodId == null || destinationPaymentMethodId == null) {
        throw const BudgetValidationException(
          'Select both source and destination payment methods.',
        );
      }
      if (paymentMethodId == destinationPaymentMethodId) {
        throw const BudgetValidationException(
          'Source and destination payment methods must be different.',
        );
      }
    } else if (categoryId == null) {
      throw const BudgetValidationException('Select a category.');
    }

    final isNew = id == null;
    final txId = id ?? _uuid.v7();
    final nowIso = _nowIso();

    await db.transaction(() async {
      final existing = isNew
          ? null
          : await (db.select(db.localTransactions)
                ..where((t) => t.id.equals(txId)))
              .getSingleOrNull();

      final baseVersion = existing?.version ?? 0;
      final createdAt = existing?.createdAt ?? nowIso;
      final effectiveCatId = transactionType == 'transfer' ? null : categoryId;
      final effectiveDestId =
          transactionType == 'transfer' ? destinationPaymentMethodId : null;
      final effectiveRefundId =
          transactionType == 'refund' ? refundOfTransactionId : null;
      final cleanNote =
          (note?.trim().isEmpty ?? true) ? null : note!.trim();

      await db.into(db.localTransactions).insertOnConflictUpdate(
            LocalTransactionsCompanion.insert(
              id: txId,
              userId: userId,
              transactionType: transactionType,
              categoryId: Value(effectiveCatId),
              paymentMethodId: Value(paymentMethodId),
              destinationPaymentMethodId: Value(effectiveDestId),
              refundOfTransactionId: Value(effectiveRefundId),
              recurringRuleId: Value(recurringRuleId ?? existing?.recurringRuleId),
              recurringOccurrenceDate: Value(
                recurringOccurrenceDate ?? existing?.recurringOccurrenceDate,
              ),
              amountMinor: amountMinor,
              currencyCode: currencyCode.toUpperCase(),
              transactionDate: transactionDate,
              merchantOrTitle: title,
              note: Value(cleanNote),
              version: Value(baseVersion + 1),
              createdAt: createdAt,
              updatedAt: nowIso,
              deletedAt: const Value(null),
            ),
          );

      await db.enqueueMutation(
        entityType: 'transactions',
        entityId: txId,
        operation: 'upsert',
        baseVersion: baseVersion,
        isNewLocalRecord: isNew,
        payload: {
          'id': txId,
          'user_id': userId,
          'transaction_type': transactionType,
          'category_id': effectiveCatId,
          'payment_method_id': paymentMethodId,
          'destination_payment_method_id': effectiveDestId,
          'refund_of_transaction_id': effectiveRefundId,
          'recurring_rule_id': recurringRuleId ?? existing?.recurringRuleId,
          'recurring_occurrence_date':
              recurringOccurrenceDate ?? existing?.recurringOccurrenceDate,
          'amount_minor': amountMinor,
          'currency_code': currencyCode.toUpperCase(),
          'transaction_date': transactionDate,
          'merchant_or_title': title,
          'note': cleanNote,
          'created_at': createdAt,
          'updated_at': nowIso,
          'deleted_at': null,
        },
      );
    });

    _notifySync();
    return txId;
  }

  Future<void> softDeleteTransaction(String id) async {
    final nowIso = _nowIso();
    await db.transaction(() async {
      final existing = await (db.select(db.localTransactions)
            ..where((t) => t.id.equals(id) & t.userId.equals(userId)))
          .getSingleOrNull();
      if (existing == null) return;

      await (db.update(db.localTransactions)..where((t) => t.id.equals(id)))
          .write(
        LocalTransactionsCompanion(
          deletedAt: Value(nowIso),
          updatedAt: Value(nowIso),
          version: Value(existing.version + 1),
        ),
      );

      await db.enqueueMutation(
        entityType: 'transactions',
        entityId: id,
        operation: 'soft_delete',
        baseVersion: existing.version,
        payload: {
          'id': id,
          'user_id': userId,
          'transaction_type': existing.transactionType,
          'category_id': existing.categoryId,
          'payment_method_id': existing.paymentMethodId,
          'destination_payment_method_id': existing.destinationPaymentMethodId,
          'amount_minor': existing.amountMinor,
          'currency_code': existing.currencyCode,
          'transaction_date': existing.transactionDate,
          'merchant_or_title': existing.merchantOrTitle,
          'updated_at': nowIso,
          'deleted_at': nowIso,
        },
      );
    });
    _notifySync();
  }

  // ---------------------------------------------------------------------------
  // Budgets (reset monthly; no automatic rollover)
  // ---------------------------------------------------------------------------

  Future<String> saveBudget({
    String? id,
    required String periodMonth, // YYYY-MM-01
    String? categoryId,
    required int limitAmountMinor,
    required String currencyCode,
    int alertThresholdPct = 80,
  }) async {
    if (limitAmountMinor <= 0) {
      throw const BudgetValidationException(
        'Budget limit must be greater than zero.',
      );
    }

    final normalizedMonth = monthStartKey(DateTime.parse(periodMonth));
    final nowIso = _nowIso();
    late final String budgetId;

    await db.transaction(() async {
      // Find existing active budget for the same (periodMonth, categoryId) to avoid duplicates.
      final existing = id != null
          ? await (db.select(db.localBudgets)..where((t) => t.id.equals(id)))
              .getSingleOrNull()
          : await (db.select(db.localBudgets)
                ..where(
                  (t) =>
                      t.userId.equals(userId) &
                      t.periodMonth.equals(normalizedMonth) &
                      t.deletedAt.isNull() &
                      (categoryId == null
                          ? t.categoryId.isNull()
                          : t.categoryId.equals(categoryId)),
                ))
              .getSingleOrNull();

      final isNew = existing == null;
      budgetId = existing?.id ?? _uuid.v7();
      final baseVersion = existing?.version ?? 0;
      final createdAt = existing?.createdAt ?? nowIso;

      await db.into(db.localBudgets).insertOnConflictUpdate(
            LocalBudgetsCompanion.insert(
              id: budgetId,
              userId: userId,
              periodMonth: normalizedMonth,
              categoryId: Value(categoryId),
              limitAmountMinor: limitAmountMinor,
              currencyCode: currencyCode.toUpperCase(),
              alertThresholdPct: Value(alertThresholdPct.clamp(50, 100)),
              version: Value(baseVersion + 1),
              createdAt: createdAt,
              updatedAt: nowIso,
              deletedAt: const Value(null),
            ),
          );

      await db.enqueueMutation(
        entityType: 'budgets',
        entityId: budgetId,
        operation: 'upsert',
        baseVersion: baseVersion,
        isNewLocalRecord: isNew,
        payload: {
          'id': budgetId,
          'user_id': userId,
          'period_month': normalizedMonth,
          'category_id': categoryId,
          'limit_amount_minor': limitAmountMinor,
          'currency_code': currencyCode.toUpperCase(),
          'alert_threshold_pct': alertThresholdPct.clamp(50, 100),
          'created_at': createdAt,
          'updated_at': nowIso,
          'deleted_at': null,
        },
      );
    });

    _notifySync();
    return budgetId;
  }

  Future<void> softDeleteBudget(String id) async {
    final nowIso = _nowIso();
    await db.transaction(() async {
      final existing = await (db.select(db.localBudgets)
            ..where((t) => t.id.equals(id) & t.userId.equals(userId)))
          .getSingleOrNull();
      if (existing == null) return;

      await (db.update(db.localBudgets)..where((t) => t.id.equals(id))).write(
        LocalBudgetsCompanion(
          deletedAt: Value(nowIso),
          updatedAt: Value(nowIso),
          version: Value(existing.version + 1),
        ),
      );
      await db.enqueueMutation(
        entityType: 'budgets',
        entityId: id,
        operation: 'soft_delete',
        baseVersion: existing.version,
        payload: {
          'id': id,
          'user_id': userId,
          'period_month': existing.periodMonth,
          'category_id': existing.categoryId,
          'limit_amount_minor': existing.limitAmountMinor,
          'currency_code': existing.currencyCode,
          'alert_threshold_pct': existing.alertThresholdPct,
          'updated_at': nowIso,
          'deleted_at': nowIso,
        },
      );
    });
    _notifySync();
  }

  /// Copies last month's budget limits (without rolling over unused balances).
  Future<int> copyLastMonthBudgets(String targetPeriodMonth) async {
    final prevMonth = previousMonthKey(targetPeriodMonth);
    final prevBudgets = await (db.select(db.localBudgets)
          ..where(
            (t) =>
                t.userId.equals(userId) &
                t.periodMonth.equals(prevMonth) &
                t.deletedAt.isNull(),
          ))
        .get();

    var copied = 0;
    for (final b in prevBudgets) {
      await saveBudget(
        periodMonth: targetPeriodMonth,
        categoryId: b.categoryId,
        limitAmountMinor: b.limitAmountMinor,
        currencyCode: b.currencyCode,
        alertThresholdPct: b.alertThresholdPct,
      );
      copied++;
    }
    return copied;
  }

  // ---------------------------------------------------------------------------
  // Categories & Payment Methods
  // ---------------------------------------------------------------------------

  Future<String> saveCategory({
    String? id,
    required String name,
    String kind = 'expense',
    String icon = 'category',
    String colorHex = '#6366F1',
  }) async {
    final cleanName = name.trim();
    if (cleanName.isEmpty || cleanName.length > 50) {
      throw const BudgetValidationException(
        'Category name must be 1–50 characters.',
      );
    }

    final nowIso = _nowIso();
    final isNew = id == null;
    final catId = id ?? _uuid.v7();

    await db.transaction(() async {
      final existing = isNew
          ? null
          : await (db.select(db.localExpenseCategories)
                ..where((t) => t.id.equals(catId)))
              .getSingleOrNull();
      final baseVersion = existing?.version ?? 0;
      final createdAt = existing?.createdAt ?? nowIso;

      await db.into(db.localExpenseCategories).insertOnConflictUpdate(
            LocalExpenseCategoriesCompanion.insert(
              id: catId,
              userId: userId,
              name: cleanName,
              kind: Value(kind),
              icon: Value(icon),
              colorHex: Value(colorHex),
              isSystemDefault: Value(existing?.isSystemDefault ?? false),
              archivedAt: Value(existing?.archivedAt),
              version: Value(baseVersion + 1),
              createdAt: createdAt,
              updatedAt: nowIso,
              deletedAt: const Value(null),
            ),
          );

      await db.enqueueMutation(
        entityType: 'expense_categories',
        entityId: catId,
        operation: 'upsert',
        baseVersion: baseVersion,
        isNewLocalRecord: isNew,
        payload: {
          'id': catId,
          'user_id': userId,
          'name': cleanName,
          'kind': kind,
          'icon': icon,
          'color_hex': colorHex,
          'is_system_default': existing?.isSystemDefault ?? false,
          'archived_at': existing?.archivedAt,
          'created_at': createdAt,
          'updated_at': nowIso,
          'deleted_at': null,
        },
      );
    });
    _notifySync();
    return catId;
  }

  Future<void> setCategoryArchived(String id, bool archived) async {
    final nowIso = _nowIso();
    await db.transaction(() async {
      final existing = await (db.select(db.localExpenseCategories)
            ..where((t) => t.id.equals(id) & t.userId.equals(userId)))
          .getSingleOrNull();
      if (existing == null) return;

      final archivedAt = archived ? nowIso : null;
      await (db.update(db.localExpenseCategories)..where((t) => t.id.equals(id)))
          .write(
        LocalExpenseCategoriesCompanion(
          archivedAt: Value(archivedAt),
          updatedAt: Value(nowIso),
          version: Value(existing.version + 1),
        ),
      );
      await db.enqueueMutation(
        entityType: 'expense_categories',
        entityId: id,
        operation: 'upsert',
        baseVersion: existing.version,
        payload: {
          'id': id,
          'user_id': userId,
          'name': existing.name,
          'kind': existing.kind,
          'icon': existing.icon,
          'color_hex': existing.colorHex,
          'is_system_default': existing.isSystemDefault,
          'archived_at': archivedAt,
          'updated_at': nowIso,
          'deleted_at': existing.deletedAt,
        },
      );
    });
    _notifySync();
  }

  /// Blocks soft-deleting a category that is referenced by active transactions.
  Future<void> softDeleteCategory(String id) async {
    final countExp = db.localTransactions.id.count();
    final refCount = await (db.selectOnly(db.localTransactions)
          ..addColumns([countExp])
          ..where(
            db.localTransactions.userId.equals(userId) &
                db.localTransactions.categoryId.equals(id) &
                db.localTransactions.deletedAt.isNull(),
          ))
        .map((r) => r.read(countExp) ?? 0)
        .getSingle();

    if (refCount > 0) {
      throw const BudgetValidationException(
        'This category has active transactions. Archive it instead to protect historical reports.',
      );
    }

    final nowIso = _nowIso();
    await db.transaction(() async {
      final existing = await (db.select(db.localExpenseCategories)
            ..where((t) => t.id.equals(id) & t.userId.equals(userId)))
          .getSingleOrNull();
      if (existing == null) return;
      await (db.update(db.localExpenseCategories)..where((t) => t.id.equals(id)))
          .write(
        LocalExpenseCategoriesCompanion(
          deletedAt: Value(nowIso),
          updatedAt: Value(nowIso),
          version: Value(existing.version + 1),
        ),
      );
      await db.enqueueMutation(
        entityType: 'expense_categories',
        entityId: id,
        operation: 'soft_delete',
        baseVersion: existing.version,
        payload: {
          'id': id,
          'user_id': userId,
          'name': existing.name,
          'kind': existing.kind,
          'icon': existing.icon,
          'color_hex': existing.colorHex,
          'updated_at': nowIso,
          'deleted_at': nowIso,
        },
      );
    });
    _notifySync();
  }

  Future<String> savePaymentMethod({
    String? id,
    required String name,
    required String methodType,
    bool isDefault = false,
  }) async {
    final cleanName = name.trim();
    if (cleanName.isEmpty || cleanName.length > 50) {
      throw const BudgetValidationException(
        'Payment method name must be 1–50 characters.',
      );
    }
    final nowIso = _nowIso();
    final isNew = id == null;
    final pmId = id ?? _uuid.v7();

    await db.transaction(() async {
      final existing = isNew
          ? null
          : await (db.select(db.localPaymentMethods)
                ..where((t) => t.id.equals(pmId)))
              .getSingleOrNull();
      final baseVersion = existing?.version ?? 0;
      final createdAt = existing?.createdAt ?? nowIso;

      await db.into(db.localPaymentMethods).insertOnConflictUpdate(
            LocalPaymentMethodsCompanion.insert(
              id: pmId,
              userId: userId,
              name: cleanName,
              methodType: methodType,
              isDefault: Value(isDefault),
              archivedAt: Value(existing?.archivedAt),
              version: Value(baseVersion + 1),
              createdAt: createdAt,
              updatedAt: nowIso,
              deletedAt: const Value(null),
            ),
          );

      await db.enqueueMutation(
        entityType: 'payment_methods',
        entityId: pmId,
        operation: 'upsert',
        baseVersion: baseVersion,
        isNewLocalRecord: isNew,
        payload: {
          'id': pmId,
          'user_id': userId,
          'name': cleanName,
          'method_type': methodType,
          'is_default': isDefault,
          'archived_at': existing?.archivedAt,
          'created_at': createdAt,
          'updated_at': nowIso,
          'deleted_at': null,
        },
      );
    });
    _notifySync();
    return pmId;
  }

  Future<void> setPaymentMethodArchived(String id, bool archived) async {
    final nowIso = _nowIso();
    await db.transaction(() async {
      final existing = await (db.select(db.localPaymentMethods)
            ..where((t) => t.id.equals(id) & t.userId.equals(userId)))
          .getSingleOrNull();
      if (existing == null) return;
      final archivedAt = archived ? nowIso : null;
      await (db.update(db.localPaymentMethods)..where((t) => t.id.equals(id)))
          .write(
        LocalPaymentMethodsCompanion(
          archivedAt: Value(archivedAt),
          updatedAt: Value(nowIso),
          version: Value(existing.version + 1),
        ),
      );
      await db.enqueueMutation(
        entityType: 'payment_methods',
        entityId: id,
        operation: 'upsert',
        baseVersion: existing.version,
        payload: {
          'id': id,
          'user_id': userId,
          'name': existing.name,
          'method_type': existing.methodType,
          'is_default': existing.isDefault,
          'archived_at': archivedAt,
          'updated_at': nowIso,
          'deleted_at': existing.deletedAt,
        },
      );
    });
    _notifySync();
  }

  // ---------------------------------------------------------------------------
  // Recurring Rules & Idempotent Materialization
  // ---------------------------------------------------------------------------

  Future<String> saveRecurringRule({
    String? id,
    required String transactionType, // expense | income
    required String categoryId,
    String? paymentMethodId,
    required int amountMinor,
    required String currencyCode,
    required String title,
    required String frequency,
    int? dayOfMonth,
    required String nextRunDate,
    String? endDate,
    bool autoCreate = true,
    bool isActive = true,
  }) async {
    final cleanTitle = title.trim();
    if (cleanTitle.isEmpty) {
      throw const BudgetValidationException('Enter a recurring bill title.');
    }
    if (amountMinor <= 0) {
      throw const BudgetValidationException('Amount must be greater than zero.');
    }

    final nowIso = _nowIso();
    final isNew = id == null;
    final ruleId = id ?? _uuid.v7();

    await db.transaction(() async {
      final existing = isNew
          ? null
          : await (db.select(db.localRecurringRules)
                ..where((t) => t.id.equals(ruleId)))
              .getSingleOrNull();
      final baseVersion = existing?.version ?? 0;
      final createdAt = existing?.createdAt ?? nowIso;

      await db.into(db.localRecurringRules).insertOnConflictUpdate(
            LocalRecurringRulesCompanion.insert(
              id: ruleId,
              userId: userId,
              transactionType: Value(transactionType),
              categoryId: categoryId,
              paymentMethodId: Value(paymentMethodId),
              amountMinor: amountMinor,
              currencyCode: currencyCode.toUpperCase(),
              title: cleanTitle,
              frequency: frequency,
              dayOfMonth: Value(dayOfMonth),
              nextRunDate: nextRunDate,
              endDate: Value(endDate),
              autoCreate: Value(autoCreate),
              isActive: Value(isActive),
              version: Value(baseVersion + 1),
              createdAt: createdAt,
              updatedAt: nowIso,
              deletedAt: const Value(null),
            ),
          );

      await db.enqueueMutation(
        entityType: 'recurring_rules',
        entityId: ruleId,
        operation: 'upsert',
        baseVersion: baseVersion,
        isNewLocalRecord: isNew,
        payload: {
          'id': ruleId,
          'user_id': userId,
          'transaction_type': transactionType,
          'category_id': categoryId,
          'payment_method_id': paymentMethodId,
          'amount_minor': amountMinor,
          'currency_code': currencyCode.toUpperCase(),
          'title': cleanTitle,
          'frequency': frequency,
          'day_of_month': dayOfMonth,
          'next_run_date': nextRunDate,
          'end_date': endDate,
          'auto_create': autoCreate,
          'is_active': isActive,
          'created_at': createdAt,
          'updated_at': nowIso,
          'deleted_at': null,
        },
      );
    });
    _notifySync();
    return ruleId;
  }

  Future<void> softDeleteRecurringRule(String id) async {
    final nowIso = _nowIso();
    await db.transaction(() async {
      final existing = await (db.select(db.localRecurringRules)
            ..where((t) => t.id.equals(id) & t.userId.equals(userId)))
          .getSingleOrNull();
      if (existing == null) return;
      await (db.update(db.localRecurringRules)..where((t) => t.id.equals(id)))
          .write(
        LocalRecurringRulesCompanion(
          deletedAt: Value(nowIso),
          updatedAt: Value(nowIso),
          version: Value(existing.version + 1),
        ),
      );
      await db.enqueueMutation(
        entityType: 'recurring_rules',
        entityId: id,
        operation: 'soft_delete',
        baseVersion: existing.version,
        payload: {
          'id': id,
          'user_id': userId,
          'transaction_type': existing.transactionType,
          'category_id': existing.categoryId,
          'amount_minor': existing.amountMinor,
          'currency_code': existing.currencyCode,
          'title': existing.title,
          'frequency': existing.frequency,
          'next_run_date': existing.nextRunDate,
          'updated_at': nowIso,
          'deleted_at': nowIso,
        },
      );
    });
    _notifySync();
  }

  /// Materializes all due `autoCreate = true` recurring rules up to [todayIso].
  ///
  /// Uses `(recurringRuleId, recurringOccurrenceDate)` lookup to guarantee
  /// zero duplicate transactions even when called repeatedly or across devices.
  Future<int> materializeDueRecurringRules(String todayIso) async {
    final rules = await (db.select(db.localRecurringRules)
          ..where(
            (t) =>
                t.userId.equals(userId) &
                t.deletedAt.isNull() &
                t.isActive.equals(true) &
                t.autoCreate.equals(true) &
                t.nextRunDate.isSmallerOrEqualValue(todayIso),
          ))
        .get();

    var createdCount = 0;
    for (final rule in rules) {
      var runDate = rule.nextRunDate;
      var active = rule.isActive;
      var safety = 0;

      while (active && runDate.compareTo(todayIso) <= 0 && safety < 36) {
        safety++;
        if (rule.endDate != null && runDate.compareTo(rule.endDate!) > 0) {
          active = false;
          break;
        }

        final existingTx = await (db.select(db.localTransactions)
              ..where(
                (t) =>
                    t.recurringRuleId.equals(rule.id) &
                    t.recurringOccurrenceDate.equals(runDate),
              ))
            .getSingleOrNull();

        if (existingTx == null) {
          await saveTransaction(
            transactionType: rule.transactionType,
            amountMinor: rule.amountMinor,
            currencyCode: rule.currencyCode,
            transactionDate: runDate,
            merchantOrTitle: rule.title,
            categoryId: rule.categoryId,
            paymentMethodId: rule.paymentMethodId,
            recurringRuleId: rule.id,
            recurringOccurrenceDate: runDate,
            note: 'Recurring bill',
          );
          createdCount++;
        }

        runDate = computeNextRecurringDate(
          runDate,
          rule.frequency,
          dayOfMonth: rule.dayOfMonth,
        );
        if (rule.endDate != null && runDate.compareTo(rule.endDate!) > 0) {
          active = false;
        }
      }

      if (runDate != rule.nextRunDate || active != rule.isActive) {
        await saveRecurringRule(
          id: rule.id,
          transactionType: rule.transactionType,
          categoryId: rule.categoryId,
          paymentMethodId: rule.paymentMethodId,
          amountMinor: rule.amountMinor,
          currencyCode: rule.currencyCode,
          title: rule.title,
          frequency: rule.frequency,
          dayOfMonth: rule.dayOfMonth,
          nextRunDate: runDate,
          endDate: rule.endDate,
          autoCreate: rule.autoCreate,
          isActive: active,
        );
      }
    }
    return createdCount;
  }

  /// Manually confirms a due recurring rule (`autoCreate = false`) and advances its date.
  Future<void> confirmManualRecurringRule(LocalRecurringRule rule) async {
    final occurrence = rule.nextRunDate;
    final existingTx = await (db.select(db.localTransactions)
          ..where(
            (t) =>
                t.recurringRuleId.equals(rule.id) &
                t.recurringOccurrenceDate.equals(occurrence),
          ))
        .getSingleOrNull();

    if (existingTx == null) {
      await saveTransaction(
        transactionType: rule.transactionType,
        amountMinor: rule.amountMinor,
        currencyCode: rule.currencyCode,
        transactionDate: occurrence,
        merchantOrTitle: rule.title,
        categoryId: rule.categoryId,
        paymentMethodId: rule.paymentMethodId,
        recurringRuleId: rule.id,
        recurringOccurrenceDate: occurrence,
        note: 'Confirmed recurring bill',
      );
    }

    final nextDate = computeNextRecurringDate(
      occurrence,
      rule.frequency,
      dayOfMonth: rule.dayOfMonth,
    );
    final stillActive =
        rule.endDate == null || nextDate.compareTo(rule.endDate!) <= 0;

    await saveRecurringRule(
      id: rule.id,
      transactionType: rule.transactionType,
      categoryId: rule.categoryId,
      paymentMethodId: rule.paymentMethodId,
      amountMinor: rule.amountMinor,
      currencyCode: rule.currencyCode,
      title: rule.title,
      frequency: rule.frequency,
      dayOfMonth: rule.dayOfMonth,
      nextRunDate: nextDate,
      endDate: rule.endDate,
      autoCreate: rule.autoCreate,
      isActive: stillActive,
    );
  }

  /// Seeds default categories and payment methods locally only when running without
  /// a live Supabase backend (e.g. offline demo/testing).
  Future<void> seedLocalDefaultsIfEmpty() async {
    final cats = await (db.select(db.localExpenseCategories)
          ..where((t) => t.userId.equals(userId)))
        .get();
    if (cats.isEmpty) {
      for (final item in const [
        ('Food & Dining', 'expense', 'restaurant', '#EF4444'),
        ('Transportation', 'expense', 'directions_bus', '#F59E0B'),
        ('School & Books', 'expense', 'menu_book', '#3B82F6'),
        ('Bills & Load', 'expense', 'receipt_long', '#8B5CF6'),
        ('Personal & Fun', 'expense', 'sports_esports', '#EC4899'),
        ('Allowance', 'income', 'payments', '#10B981'),
        ('Other', 'both', 'category', '#6B7280'),
      ]) {
        await saveCategory(
          name: item.$1,
          kind: item.$2,
          icon: item.$3,
          colorHex: item.$4,
        );
      }
    }

    final pms = await (db.select(db.localPaymentMethods)
          ..where((t) => t.userId.equals(userId)))
        .get();
    if (pms.isEmpty) {
      for (final item in const [
        ('Cash', 'cash', true),
        ('E-Wallet', 'ewallet', false),
        ('Debit Card', 'debit', false),
        ('Bank Transfer', 'bank_transfer', false),
      ]) {
        await savePaymentMethod(
          name: item.$1,
          methodType: item.$2,
          isDefault: item.$3,
        );
      }
    }
  }
}
