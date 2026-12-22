import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/money/money.dart';
import '../../auth/data/auth_repository.dart';
import '../data/budget_repository.dart';
import '../domain/budget_analytics.dart';

class SelectedBudgetMonthNotifier extends Notifier<String> {
  @override
  String build() => monthStartKey(DateTime.now());

  void previous() => state = shiftMonthKey(state, -1);
  void next() => state = shiftMonthKey(state, 1);
  void setMonth(String periodMonth) => state = periodMonth;
}

final selectedBudgetMonthProvider =
    NotifierProvider<SelectedBudgetMonthNotifier, String>(
  SelectedBudgetMonthNotifier.new,
);

final userProfileProvider = StreamProvider<LocalProfile?>((ref) {
  final db = ref.watch(appDatabaseProvider).asData?.value;
  final user = ref.watch(currentUserProvider);
  if (db == null || user == null) return Stream.value(null);
  return (db.select(db.localProfiles)..where((t) => t.id.equals(user.id)))
      .watchSingleOrNull();
});

final userCurrencyProvider = Provider<({String code, int minorDigits})>((ref) {
  final profile = ref.watch(userProfileProvider).asData?.value;
  final code = profile?.currencyCode ?? 'PHP';
  final digits = profile?.currencyMinorUnit ?? Money.defaultMinorUnitDigits(code);
  return (code: code, minorDigits: digits);
});

final budgetRepositoryProvider = Provider<BudgetRepository?>((ref) {
  final db = ref.watch(appDatabaseProvider).asData?.value;
  final user = ref.watch(currentUserProvider);
  if (db == null || user == null) return null;
  final syncEngine = ref.watch(syncEngineProvider);
  return BudgetRepository(db: db, userId: user.id, syncEngine: syncEngine);
});

final budgetCategoriesProvider =
    StreamProvider<List<LocalExpenseCategory>>((ref) {
  final repo = ref.watch(budgetRepositoryProvider);
  if (repo == null) return Stream.value(const []);
  return repo.watchCategories(includeArchived: false);
});

final allBudgetCategoriesProvider =
    StreamProvider<List<LocalExpenseCategory>>((ref) {
  final repo = ref.watch(budgetRepositoryProvider);
  if (repo == null) return Stream.value(const []);
  return repo.watchCategories(includeArchived: true);
});

final paymentMethodsProvider = StreamProvider<List<LocalPaymentMethod>>((ref) {
  final repo = ref.watch(budgetRepositoryProvider);
  if (repo == null) return Stream.value(const []);
  return repo.watchPaymentMethods(includeArchived: false);
});

final allPaymentMethodsProvider =
    StreamProvider<List<LocalPaymentMethod>>((ref) {
  final repo = ref.watch(budgetRepositoryProvider);
  if (repo == null) return Stream.value(const []);
  return repo.watchPaymentMethods(includeArchived: true);
});

final monthTransactionsProvider = StreamProvider<List<LocalTransaction>>((ref) {
  final repo = ref.watch(budgetRepositoryProvider);
  final month = ref.watch(selectedBudgetMonthProvider);
  if (repo == null) return Stream.value(const []);
  return repo.watchTransactionsForMonth(month);
});

final monthBudgetsProvider = StreamProvider<List<LocalBudget>>((ref) {
  final repo = ref.watch(budgetRepositoryProvider);
  final month = ref.watch(selectedBudgetMonthProvider);
  if (repo == null) return Stream.value(const []);
  return repo.watchBudgetsForMonth(month);
});

final recurringRulesProvider = StreamProvider<List<LocalRecurringRule>>((ref) {
  final repo = ref.watch(budgetRepositoryProvider);
  if (repo == null) return Stream.value(const []);
  return repo.watchRecurringRules();
});

final dueManualRecurringProvider =
    StreamProvider<List<LocalRecurringRule>>((ref) {
  final repo = ref.watch(budgetRepositoryProvider);
  if (repo == null) return Stream.value(const []);
  return repo.watchDueManualRecurringRules(formatDateKey(DateTime.now()));
});

final monthlyFinanceSummaryProvider = Provider<MonthlyFinanceSummary>((ref) {
  final currency = ref.watch(userCurrencyProvider);
  final txs = ref.watch(monthTransactionsProvider).asData?.value ?? const [];
  return computeMonthlySummary(
    transactions: txs,
    currencyCode: currency.code,
    minorUnitDigits: currency.minorDigits,
  );
});

final budgetProgressListProvider = Provider<List<BudgetProgress>>((ref) {
  final budgets = ref.watch(monthBudgetsProvider).asData?.value ?? const [];
  final summary = ref.watch(monthlyFinanceSummaryProvider);
  final cats = ref.watch(allBudgetCategoriesProvider).asData?.value ?? const [];
  final namesById = {for (final c in cats) c.id: c.name};
  return computeBudgetProgress(
    budgets: budgets,
    summary: summary,
    categoryNamesById: namesById,
  );
});
