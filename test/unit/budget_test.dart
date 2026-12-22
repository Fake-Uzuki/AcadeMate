import 'package:academate/core/database/app_database.dart';
import 'package:academate/features/budget/data/budget_repository.dart';
import 'package:academate/features/budget/domain/budget_analytics.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  late BudgetRepository repo;

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    repo = BudgetRepository(db: db, userId: 'u1');
    await repo.seedLocalDefaultsIfEmpty();
  });

  tearDown(() async {
    await db.close();
  });

  test('computes exact minor-unit summary across expense, refund, income, transfer', () async {
    final cats = await repo.watchCategories().first;
    final pms = await repo.watchPaymentMethods().first;
    final food = cats.firstWhere((c) => c.name == 'Food & Dining');
    final allowance = cats.firstWhere((c) => c.name == 'Allowance');

    await repo.saveTransaction(
      transactionType: 'expense',
      amountMinor: 15050, // ₱150.50
      currencyCode: 'PHP',
      transactionDate: '2026-12-10',
      merchantOrTitle: 'Lunch',
      categoryId: food.id,
      paymentMethodId: pms[0].id,
    );
    await repo.saveTransaction(
      transactionType: 'refund',
      amountMinor: 5025, // -₱50.25 net spent
      currencyCode: 'PHP',
      transactionDate: '2026-12-11',
      merchantOrTitle: 'Lunch Refund',
      categoryId: food.id,
      paymentMethodId: pms[0].id,
    );
    await repo.saveTransaction(
      transactionType: 'income',
      amountMinor: 200000, // ₱2,000.00
      currencyCode: 'PHP',
      transactionDate: '2026-12-01',
      merchantOrTitle: 'Monthly Allowance',
      categoryId: allowance.id,
      paymentMethodId: pms[0].id,
    );
    await repo.saveTransaction(
      transactionType: 'transfer',
      amountMinor: 50000, // excluded from budget & income
      currencyCode: 'PHP',
      transactionDate: '2026-12-05',
      merchantOrTitle: 'Cash to E-Wallet',
      paymentMethodId: pms[0].id,
      destinationPaymentMethodId: pms[1].id,
    );

    final txs = await repo.watchTransactionsForMonth('2026-12-01').first;
    final summary = computeMonthlySummary(
      transactions: txs,
      currencyCode: 'PHP',
      minorUnitDigits: 2,
    );

    expect(summary.netSpentMinor, 10025); // 15050 - 5025
    expect(summary.totalIncomeMinor, 200000);
    expect(summary.netCashFlowMinor, 189975); // 200000 - 10025
    expect(summary.categoryNetSpentMinor[food.id], 10025);
  });

  test('editing or deleting a past transaction updates historical totals immediately', () async {
    final cats = await repo.watchCategories().first;
    final food = cats.firstWhere((c) => c.name == 'Food & Dining');

    final txId = await repo.saveTransaction(
      transactionType: 'expense',
      amountMinor: 30000,
      currencyCode: 'PHP',
      transactionDate: '2026-11-15',
      merchantOrTitle: 'Books',
      categoryId: food.id,
    );

    var novTxs = await repo.watchTransactionsForMonth('2026-11-01').first;
    expect(
      computeMonthlySummary(
        transactions: novTxs,
        currencyCode: 'PHP',
        minorUnitDigits: 2,
      ).netSpentMinor,
      30000,
    );

    // Edit amount
    await repo.saveTransaction(
      id: txId,
      transactionType: 'expense',
      amountMinor: 12000,
      currencyCode: 'PHP',
      transactionDate: '2026-11-15',
      merchantOrTitle: 'Books (discount)',
      categoryId: food.id,
    );
    novTxs = await repo.watchTransactionsForMonth('2026-11-01').first;
    expect(
      computeMonthlySummary(
        transactions: novTxs,
        currencyCode: 'PHP',
        minorUnitDigits: 2,
      ).netSpentMinor,
      12000,
    );

    // Soft delete
    await repo.softDeleteTransaction(txId);
    novTxs = await repo.watchTransactionsForMonth('2026-11-01').first;
    expect(
      computeMonthlySummary(
        transactions: novTxs,
        currencyCode: 'PHP',
        minorUnitDigits: 2,
      ).netSpentMinor,
      0,
    );
  });

  test('monthly budgets reset with no rollover and copyLastMonthBudgets works', () async {
    await repo.saveBudget(
      periodMonth: '2026-11-01',
      limitAmountMinor: 500000,
      currencyCode: 'PHP',
    );
    final decBefore = await repo.watchBudgetsForMonth('2026-12-01').first;
    expect(decBefore, isEmpty);

    final copied = await repo.copyLastMonthBudgets('2026-12-01');
    expect(copied, 1);

    final decAfter = await repo.watchBudgetsForMonth('2026-12-01').first;
    expect(decAfter.single.limitAmountMinor, 500000);
  });

  test('recurring date clamping handles Jan 31 -> Feb 28 and leap year Feb 29', () {
    expect(
      computeNextRecurringDate('2026-01-31', 'monthly', dayOfMonth: 31),
      '2026-02-28',
    );
    expect(
      computeNextRecurringDate('2028-01-31', 'monthly', dayOfMonth: 31),
      '2028-02-29',
    );
  });

  test('materializeDueRecurringRules creates once and prevents duplicates', () async {
    final cats = await repo.watchCategories().first;
    final bills = cats.firstWhere((c) => c.name == 'Bills & Load');

    await repo.saveRecurringRule(
      transactionType: 'expense',
      categoryId: bills.id,
      amountMinor: 29900,
      currencyCode: 'PHP',
      title: 'Mobile Load',
      frequency: 'monthly',
      dayOfMonth: 15,
      nextRunDate: '2026-12-15',
      autoCreate: true,
    );

    final firstRun = await repo.materializeDueRecurringRules('2026-12-20');
    final secondRun = await repo.materializeDueRecurringRules('2026-12-20');
    expect(firstRun, 1);
    expect(secondRun, 0);

    final txs = await repo.watchTransactionsForMonth('2026-12-01').first;
    expect(txs.length, 1);
    expect(txs.single.amountMinor, 29900);
  });

  test('blocks deleting category with active transaction, allows archiving', () async {
    final cats = await repo.watchCategories().first;
    final food = cats.firstWhere((c) => c.name == 'Food & Dining');

    await repo.saveTransaction(
      transactionType: 'expense',
      amountMinor: 9500,
      currencyCode: 'PHP',
      transactionDate: '2026-12-02',
      merchantOrTitle: 'Snacks',
      categoryId: food.id,
    );

    await expectLater(
      repo.softDeleteCategory(food.id),
      throwsA(isA<BudgetValidationException>()),
    );

    await repo.setCategoryArchived(food.id, true);
    final activeCats = await repo.watchCategories(includeArchived: false).first;
    final allCats = await repo.watchCategories(includeArchived: true).first;
    expect(activeCats.any((c) => c.id == food.id), isFalse);
    expect(allCats.any((c) => c.id == food.id), isTrue);
  });
}
