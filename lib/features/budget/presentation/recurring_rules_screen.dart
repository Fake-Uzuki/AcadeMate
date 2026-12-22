import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/money/money.dart';
import '../domain/budget_analytics.dart';
import 'budget_providers.dart';

class RecurringRulesScreen extends ConsumerWidget {
  const RecurringRulesScreen({super.key});

  Future<void> _addRule(BuildContext context, WidgetRef ref) async {
    final cats = ref.read(budgetCategoriesProvider).asData?.value ?? const [];
    if (cats.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Create a category first.')),
      );
      return;
    }

    final titleController = TextEditingController();
    final amountController = TextEditingController();
    var type = 'expense';
    var frequency = 'monthly';
    var categoryId = cats.first.id;
    var autoCreate = true;
    var nextDate = formatDateKey(DateTime.now());
    final currency = ref.read(userCurrencyProvider);

    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          title: const Text('New Recurring Rule'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(value: 'expense', label: Text('Expense')),
                    ButtonSegment(value: 'income', label: Text('Income')),
                  ],
                  selected: {type},
                  onSelectionChanged: (s) => setState(() => type = s.first),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: titleController,
                  decoration: const InputDecoration(labelText: 'Title'),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: amountController,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  decoration: InputDecoration(
                    labelText: 'Amount (${currency.code})',
                  ),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: categoryId,
                  decoration: const InputDecoration(labelText: 'Category'),
                  items: cats
                      .map((c) =>
                          DropdownMenuItem(value: c.id, child: Text(c.name)))
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setState(() => categoryId = v);
                  },
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: frequency,
                  decoration: const InputDecoration(labelText: 'Frequency'),
                  items: const [
                    DropdownMenuItem(value: 'daily', child: Text('Daily')),
                    DropdownMenuItem(value: 'weekly', child: Text('Weekly')),
                    DropdownMenuItem(value: 'biweekly', child: Text('Biweekly')),
                    DropdownMenuItem(value: 'monthly', child: Text('Monthly')),
                    DropdownMenuItem(value: 'yearly', child: Text('Yearly')),
                  ],
                  onChanged: (v) {
                    if (v != null) setState(() => frequency = v);
                  },
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Auto-create on due date'),
                  value: autoCreate,
                  onChanged: (v) => setState(() => autoCreate = v),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );

    final title = titleController.text;
    final parsed = Money.tryParse(
      amountController.text,
      currencyCode: currency.code,
      minorUnitDigits: currency.minorDigits,
    );
    titleController.dispose();
    amountController.dispose();

    if (saved != true || title.trim().isEmpty || parsed == null || !parsed.isPositive) {
      return;
    }

    final day = int.tryParse(nextDate.split('-').last);
    await ref.read(budgetRepositoryProvider)?.saveRecurringRule(
          transactionType: type,
          categoryId: categoryId,
          amountMinor: parsed.minorUnits,
          currencyCode: currency.code,
          title: title,
          frequency: frequency,
          dayOfMonth: frequency == 'monthly' ? day : null,
          nextRunDate: nextDate,
          autoCreate: autoCreate,
        );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rules = ref.watch(recurringRulesProvider).asData?.value ?? const [];

    return Scaffold(
      appBar: AppBar(title: const Text('Recurring Rules')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _addRule(context, ref),
        icon: const Icon(Icons.add),
        label: const Text('Recurring Rule'),
      ),
      body: rules.isEmpty
          ? const Center(
              child: Text('No recurring bills or income rules yet.'),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: rules.length,
              separatorBuilder: (_, _) => const SizedBox(height: 8),
              itemBuilder: (ctx, i) {
                final rule = rules[i];
                final money = Money(
                  rule.amountMinor,
                  currencyCode: rule.currencyCode,
                  minorUnitDigits:
                      Money.defaultMinorUnitDigits(rule.currencyCode),
                );
                return Card(
                  child: ListTile(
                    title: Text(rule.title),
                    subtitle: Text(
                      '${rule.frequency} · Next: ${rule.nextRunDate} · '
                      '${rule.autoCreate ? 'Auto' : 'Manual confirm'}',
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(money.format()),
                        IconButton(
                          tooltip: 'Delete rule',
                          icon: const Icon(Icons.delete_outline),
                          onPressed: () => ref
                              .read(budgetRepositoryProvider)
                              ?.softDeleteRecurringRule(rule.id),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
