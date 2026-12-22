import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/config/env.dart';
import '../../../core/money/money.dart';
import '../../../core/widgets/sync_status_chip.dart';
import '../domain/budget_analytics.dart';
import 'add_transaction_sheet.dart';
import 'budget_providers.dart';
import 'manage_budgets_sheet.dart';

class BudgetScreen extends ConsumerStatefulWidget {
  const BudgetScreen({super.key});

  @override
  ConsumerState<BudgetScreen> createState() => _BudgetScreenState();
}

class _BudgetScreenState extends ConsumerState<BudgetScreen> {
  bool _initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      _initialized = true;
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final repo = ref.read(budgetRepositoryProvider);
        if (repo == null) return;
        if (!Env.isSupabaseConfigured) {
          await repo.seedLocalDefaultsIfEmpty();
        }
        await repo.materializeDueRecurringRules(formatDateKey(DateTime.now()));
      });
    }
  }

  static const _chartColors = [
    Color(0xFF4F46E5),
    Color(0xFFEF4444),
    Color(0xFF10B981),
    Color(0xFFF59E0B),
    Color(0xFF8B5CF6),
    Color(0xFFEC4899),
    Color(0xFF06B6D4),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final selectedMonth = ref.watch(selectedBudgetMonthProvider);
    final summary = ref.watch(monthlyFinanceSummaryProvider);
    final budgets = ref.watch(budgetProgressListProvider);
    final txs = ref.watch(monthTransactionsProvider).asData?.value ?? const [];
    final cats = ref.watch(allBudgetCategoriesProvider).asData?.value ?? const [];
    final dueManual =
        ref.watch(dueManualRecurringProvider).asData?.value ?? const [];
    final catNames = {for (final c in cats) c.id: c.name};

    final overallBudget = budgets.where((b) => b.isOverall).firstOrNull;
    final monthLabel = selectedMonth.substring(0, 7);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Budget'),
        actions: [
          const SyncStatusChip(),
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'budgets') {
                ManageBudgetsSheet.show(context, periodMonth: selectedMonth);
              } else if (value == 'categories') {
                context.push('/budget/categories');
              } else if (value == 'recurring') {
                context.push('/budget/recurring');
              } else if (value == 'settings') {
                context.push('/settings');
              }
            },
            itemBuilder: (_) => const [
              PopupMenuItem(value: 'budgets', child: Text('Set Monthly Budget')),
              PopupMenuItem(
                value: 'categories',
                child: Text('Categories & Payment Methods'),
              ),
              PopupMenuItem(value: 'recurring', child: Text('Recurring Rules')),
              PopupMenuItem(value: 'settings', child: Text('Settings')),
            ],
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () =>
            AddTransactionSheet.show(context, defaultMonth: selectedMonth),
        icon: const Icon(Icons.add),
        label: const Text('Transaction'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
        children: [
          // Month selector
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                tooltip: 'Previous month',
                icon: const Icon(Icons.chevron_left),
                onPressed: () =>
                    ref.read(selectedBudgetMonthProvider.notifier).previous(),
              ),
              Text(
                monthLabel,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              IconButton(
                tooltip: 'Next month',
                icon: const Icon(Icons.chevron_right),
                onPressed: () =>
                    ref.read(selectedBudgetMonthProvider.notifier).next(),
              ),
            ],
          ),
          const SizedBox(height: 8),

          // Summary card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: _MetricTile(
                          label: 'Net Spent',
                          value: summary.netSpent.format(),
                          color: theme.colorScheme.error,
                        ),
                      ),
                      Expanded(
                        child: _MetricTile(
                          label: 'Income',
                          value: summary.totalIncome.format(),
                          color: Colors.green,
                        ),
                      ),
                      Expanded(
                        child: _MetricTile(
                          label: 'Cash Flow',
                          value: summary.netCashFlow.format(showPlus: true),
                          color: summary.netCashFlow.isNegative
                              ? theme.colorScheme.error
                              : Colors.green,
                        ),
                      ),
                    ],
                  ),
                  if (overallBudget != null) ...[
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Overall Budget (${overallBudget.percentRounded}%)',
                          style: theme.textTheme.labelLarge,
                        ),
                        Text(
                          overallBudget.isExceeded
                              ? 'Exceeded by ${(-overallBudget.remaining).format()}'
                              : '${overallBudget.remaining.format()} left',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: overallBudget.isExceeded
                                ? theme.colorScheme.error
                                : overallBudget.isWarning
                                    ? Colors.orange
                                    : theme.colorScheme.onSurface,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: overallBudget.ratio.clamp(0.0, 1.0),
                        minHeight: 10,
                        color: overallBudget.isExceeded
                            ? theme.colorScheme.error
                            : overallBudget.isWarning
                                ? Colors.orange
                                : theme.colorScheme.primary,
                      ),
                    ),
                  ] else ...[
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      children: [
                        TextButton.icon(
                          onPressed: () => ManageBudgetsSheet.show(
                            context,
                            periodMonth: selectedMonth,
                          ),
                          icon: const Icon(Icons.add_chart, size: 18),
                          label: const Text('Set Budget'),
                        ),
                        TextButton.icon(
                          onPressed: () async {
                            final copied = await ref
                                .read(budgetRepositoryProvider)
                                ?.copyLastMonthBudgets(selectedMonth);
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    (copied ?? 0) > 0
                                        ? 'Copied $copied budget(s) from last month.'
                                        : 'No budgets found in last month.',
                                  ),
                                ),
                              );
                            }
                          },
                          icon: const Icon(Icons.copy, size: 18),
                          label: const Text("Copy Last Month's Budgets"),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),

          // Manual recurring bills due
          if (dueManual.isNotEmpty) ...[
            const SizedBox(height: 16),
            Text('Bills Due for Confirmation', style: theme.textTheme.titleSmall),
            const SizedBox(height: 8),
            ...dueManual.map(
              (rule) => Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: const Icon(Icons.event_repeat),
                  title: Text(rule.title),
                  subtitle: Text('Due ${rule.nextRunDate}'),
                  trailing: FilledButton.tonal(
                    onPressed: () => ref
                        .read(budgetRepositoryProvider)
                        ?.confirmManualRecurringRule(rule),
                    child: const Text('Confirm'),
                  ),
                ),
              ),
            ),
          ],

          // Category spending chart
          if (summary.categoryNetSpentMinor.entries
              .any((e) => e.value > 0)) ...[
            const SizedBox(height: 16),
            Text('Spending by Category', style: theme.textTheme.titleSmall),
            const SizedBox(height: 8),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: SizedBox(
                  height: 180,
                  child: Row(
                    children: [
                      Expanded(
                        child: PieChart(
                          PieChartData(
                            sectionsSpace: 2,
                            centerSpaceRadius: 36,
                            sections: _buildPieSections(summary, catNames),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ListView(
                          shrinkWrap: true,
                          children: _buildLegend(summary, catNames),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],

          // Category budget bars
          if (budgets.any((b) => !b.isOverall)) ...[
            const SizedBox(height: 16),
            Text('Category Budgets', style: theme.textTheme.titleSmall),
            const SizedBox(height: 8),
            ...budgets.where((b) => !b.isOverall).map(
                  (bp) => Card(
                    margin: const EdgeInsets.only(bottom: 8),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(bp.categoryName ?? 'Category'),
                              Text(
                                '${bp.spent.format()} / ${bp.limit.format()}',
                                style: const TextStyle(fontSize: 12),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          LinearProgressIndicator(
                            value: bp.ratio.clamp(0.0, 1.0),
                            color: bp.isExceeded
                                ? theme.colorScheme.error
                                : bp.isWarning
                                    ? Colors.orange
                                    : theme.colorScheme.secondary,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
          ],

          const SizedBox(height: 16),
          Text('Transactions (${txs.length})', style: theme.textTheme.titleSmall),
          const SizedBox(height: 8),
          if (txs.isEmpty)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'No transactions recorded for this month yet.',
                  textAlign: TextAlign.center,
                ),
              ),
            )
          else
            ...txs.map((tx) {
              final money = Money(
                tx.amountMinor,
                currencyCode: tx.currencyCode,
                minorUnitDigits: Money.defaultMinorUnitDigits(tx.currencyCode),
              );
              final (icon, sign, color) = switch (tx.transactionType) {
                'income' => (Icons.south_west, '+', Colors.green),
                'refund' => (Icons.replay, '+', Colors.teal),
                'transfer' => (Icons.swap_horiz, '', theme.colorScheme.primary),
                _ => (Icons.north_east, '-', theme.colorScheme.error),
              };
              final subtitle = tx.transactionType == 'transfer'
                  ? 'Transfer · ${tx.transactionDate}'
                  : '${catNames[tx.categoryId] ?? 'Uncategorized'} · ${tx.transactionDate}';

              return Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: Icon(icon, color: color),
                  title: Text(tx.merchantOrTitle),
                  subtitle: Text(subtitle),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '$sign${money.format()}',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: color,
                        ),
                      ),
                      IconButton(
                        tooltip: 'Delete transaction',
                        icon: const Icon(Icons.delete_outline, size: 18),
                        onPressed: () => ref
                            .read(budgetRepositoryProvider)
                            ?.softDeleteTransaction(tx.id),
                      ),
                    ],
                  ),
                  onTap: () => AddTransactionSheet.show(
                    context,
                    existing: tx,
                    defaultMonth: selectedMonth,
                  ),
                ),
              );
            }),
        ],
      ),
    );
  }

  List<PieChartSectionData> _buildPieSections(
    MonthlyFinanceSummary summary,
    Map<String, String> catNames,
  ) {
    final positive = summary.categoryNetSpentMinor.entries
        .where((e) => e.value > 0)
        .toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final total = positive.fold<int>(0, (sum, e) => sum + e.value);
    return List.generate(positive.length, (i) {
      final entry = positive[i];
      final pct = total == 0 ? 0 : (entry.value * 100 / total).round();
      return PieChartSectionData(
        value: entry.value.toDouble(),
        color: _chartColors[i % _chartColors.length],
        title: pct >= 8 ? '$pct%' : '',
        radius: 42,
        titleStyle: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      );
    });
  }

  List<Widget> _buildLegend(
    MonthlyFinanceSummary summary,
    Map<String, String> catNames,
  ) {
    final positive = summary.categoryNetSpentMinor.entries
        .where((e) => e.value > 0)
        .toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    return List.generate(positive.length, (i) {
      final entry = positive[i];
      final money = Money(
        entry.value,
        currencyCode: summary.currencyCode,
        minorUnitDigits: summary.minorUnitDigits,
      );
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 2),
        child: Row(
          children: [
            Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                color: _chartColors[i % _chartColors.length],
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                catNames[entry.key] ?? 'Other',
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 12),
              ),
            ),
            Text(
              money.format(),
              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      );
    });
  }
}

class _MetricTile extends StatelessWidget {
  const _MetricTile({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: Theme.of(context).textTheme.labelSmall),
        const SizedBox(height: 2),
        Text(
          value,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
  }
}
