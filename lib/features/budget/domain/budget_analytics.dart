import 'dart:math';

import '../../../core/database/app_database.dart';
import '../../../core/money/money.dart';

/// Aggregated financial metrics for a single calendar month (`YYYY-MM`).
class MonthlyFinanceSummary {
  const MonthlyFinanceSummary({
    required this.currencyCode,
    required this.minorUnitDigits,
    required this.totalExpenseMinor,
    required this.totalRefundMinor,
    required this.totalIncomeMinor,
    required this.categoryNetSpentMinor,
  });

  final String currencyCode;
  final int minorUnitDigits;
  final int totalExpenseMinor;
  final int totalRefundMinor;
  final int totalIncomeMinor;

  /// Per-category net spending (`expense - refund`). Excludes `income` and `transfer`.
  final Map<String, int> categoryNetSpentMinor;

  int get netSpentMinor => totalExpenseMinor - totalRefundMinor;

  /// Net cash flow = `income + refund - expense`. Transfers are neutral (0).
  int get netCashFlowMinor => totalIncomeMinor + totalRefundMinor - totalExpenseMinor;

  Money get netSpent => Money(
        netSpentMinor,
        currencyCode: currencyCode,
        minorUnitDigits: minorUnitDigits,
      );

  Money get totalIncome => Money(
        totalIncomeMinor,
        currencyCode: currencyCode,
        minorUnitDigits: minorUnitDigits,
      );

  Money get totalRefund => Money(
        totalRefundMinor,
        currencyCode: currencyCode,
        minorUnitDigits: minorUnitDigits,
      );

  Money get netCashFlow => Money(
        netCashFlowMinor,
        currencyCode: currencyCode,
        minorUnitDigits: minorUnitDigits,
      );
}

class BudgetProgress {
  const BudgetProgress({
    required this.budget,
    required this.categoryName,
    required this.spentMinor,
    required this.minorUnitDigits,
  });

  final LocalBudget budget;
  final String? categoryName;
  final int spentMinor;
  final int minorUnitDigits;

  bool get isOverall => budget.categoryId == null;
  int get limitMinor => budget.limitAmountMinor;
  int get remainingMinor => limitMinor - spentMinor;

  double get ratio =>
      limitMinor <= 0 ? 0 : (spentMinor <= 0 ? 0 : spentMinor / limitMinor);

  int get percentRounded => (ratio * 100).round();

  bool get isExceeded => spentMinor >= limitMinor;
  bool get isWarning =>
      !isExceeded && (spentMinor * 100) >= (limitMinor * budget.alertThresholdPct);

  Money get spent => Money(
        spentMinor,
        currencyCode: budget.currencyCode,
        minorUnitDigits: minorUnitDigits,
      );

  Money get limit => Money(
        limitMinor,
        currencyCode: budget.currencyCode,
        minorUnitDigits: minorUnitDigits,
      );

  Money get remaining => Money(
        remainingMinor,
        currencyCode: budget.currencyCode,
        minorUnitDigits: minorUnitDigits,
      );
}

/// Computes exact minor-unit monthly summary from live non-deleted transactions.
///
/// Accounting rules:
/// - `expense`: +amount to net spent & category spent; -amount to cash flow
/// - `refund`:  -amount to net spent & category spent; +amount to cash flow
/// - `income`:  +amount to total income & cash flow; 0 to spending/budgets
/// - `transfer`: 0 to spending/budgets and 0 to income/cash flow
MonthlyFinanceSummary computeMonthlySummary({
  required Iterable<LocalTransaction> transactions,
  required String currencyCode,
  required int minorUnitDigits,
}) {
  var totalExpense = 0;
  var totalRefund = 0;
  var totalIncome = 0;
  final categoryNet = <String, int>{};

  for (final tx in transactions) {
    if (tx.deletedAt != null) continue;
    switch (tx.transactionType) {
      case 'expense':
        totalExpense += tx.amountMinor;
        if (tx.categoryId != null) {
          categoryNet[tx.categoryId!] =
              (categoryNet[tx.categoryId!] ?? 0) + tx.amountMinor;
        }
      case 'refund':
        totalRefund += tx.amountMinor;
        if (tx.categoryId != null) {
          categoryNet[tx.categoryId!] =
              (categoryNet[tx.categoryId!] ?? 0) - tx.amountMinor;
        }
      case 'income':
        totalIncome += tx.amountMinor;
      case 'transfer':
        // Transfers move value between payment methods and never alter budgets or cash flow.
        break;
    }
  }

  return MonthlyFinanceSummary(
    currencyCode: currencyCode,
    minorUnitDigits: minorUnitDigits,
    totalExpenseMinor: totalExpense,
    totalRefundMinor: totalRefund,
    totalIncomeMinor: totalIncome,
    categoryNetSpentMinor: categoryNet,
  );
}

List<BudgetProgress> computeBudgetProgress({
  required Iterable<LocalBudget> budgets,
  required MonthlyFinanceSummary summary,
  required Map<String, String> categoryNamesById,
}) {
  final list = <BudgetProgress>[];
  for (final b in budgets) {
    if (b.deletedAt != null) continue;
    final spent = b.categoryId == null
        ? summary.netSpentMinor
        : (summary.categoryNetSpentMinor[b.categoryId!] ?? 0);
    final digits = Money.defaultMinorUnitDigits(b.currencyCode);
    list.add(
      BudgetProgress(
        budget: b,
        categoryName: b.categoryId == null ? null : categoryNamesById[b.categoryId!],
        spentMinor: spent,
        minorUnitDigits: digits,
      ),
    );
  }
  // Overall budget first, then alphabetical by category name.
  list.sort((a, b) {
    if (a.isOverall && !b.isOverall) return -1;
    if (!a.isOverall && b.isOverall) return 1;
    return (a.categoryName ?? '').compareTo(b.categoryName ?? '');
  });
  return list;
}

/// Pure local calendar date helpers (`YYYY-MM-DD` and `YYYY-MM-01`).
String formatDateKey(DateTime dt) {
  final y = dt.year.toString().padLeft(4, '0');
  final m = dt.month.toString().padLeft(2, '0');
  final d = dt.day.toString().padLeft(2, '0');
  return '$y-$m-$d';
}

String monthStartKey(DateTime dt) {
  final y = dt.year.toString().padLeft(4, '0');
  final m = dt.month.toString().padLeft(2, '0');
  return '$y-$m-01';
}

String shiftMonthKey(String periodMonth, int monthDelta) {
  final parts = periodMonth.split('-');
  final year = int.parse(parts[0]);
  final month = int.parse(parts[1]);
  final shifted = DateTime.utc(year, month + monthDelta, 1);
  return monthStartKey(shifted);
}

String previousMonthKey(String periodMonth) => shiftMonthKey(periodMonth, -1);

String monthPrefix(String periodMonth) => periodMonth.substring(0, 7);

int daysInMonth(int year, int month) => DateTime.utc(year, month + 1, 0).day;

/// Computes the next occurrence date (`YYYY-MM-DD`) for a recurring rule.
///
/// For `monthly` and `yearly` frequencies, days beyond the target month's length
/// are clamped (e.g., `dayOfMonth = 31` in Feb -> Feb 28 or Feb 29 on leap years).
String computeNextRecurringDate(
  String currentDate,
  String frequency, {
  int? dayOfMonth,
}) {
  final parts = currentDate.split('-');
  final year = int.parse(parts[0]);
  final month = int.parse(parts[1]);
  final day = int.parse(parts[2]);
  final base = DateTime.utc(year, month, day);

  switch (frequency) {
    case 'daily':
      return formatDateKey(base.add(const Duration(days: 1)));
    case 'weekly':
      return formatDateKey(base.add(const Duration(days: 7)));
    case 'biweekly':
      return formatDateKey(base.add(const Duration(days: 14)));
    case 'monthly':
      final target = DateTime.utc(year, month + 1, 1);
      final desiredDay = dayOfMonth ?? day;
      final clampedDay = min(desiredDay, daysInMonth(target.year, target.month));
      return formatDateKey(DateTime.utc(target.year, target.month, clampedDay));
    case 'yearly':
      final nextYear = year + 1;
      final clampedDay = min(day, daysInMonth(nextYear, month));
      return formatDateKey(DateTime.utc(nextYear, month, clampedDay));
    default:
      return formatDateKey(base.add(const Duration(days: 30)));
  }
}
