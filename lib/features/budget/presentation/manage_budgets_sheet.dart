import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/money/money.dart';
import 'budget_providers.dart';

class ManageBudgetsSheet extends ConsumerStatefulWidget {
  const ManageBudgetsSheet({super.key, required this.periodMonth});

  final String periodMonth;

  static Future<void> show(BuildContext context, {required String periodMonth}) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => ManageBudgetsSheet(periodMonth: periodMonth),
    );
  }

  @override
  ConsumerState<ManageBudgetsSheet> createState() => _ManageBudgetsSheetState();
}

class _ManageBudgetsSheetState extends ConsumerState<ManageBudgetsSheet> {
  final _amountController = TextEditingController();
  String? _selectedCategoryId; // null = Overall monthly budget
  double _alertThreshold = 80;
  String? _error;
  bool _saving = false;

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final repo = ref.read(budgetRepositoryProvider);
    if (repo == null) return;
    final currency = ref.read(userCurrencyProvider);
    final parsed = Money.tryParse(
      _amountController.text,
      currencyCode: currency.code,
      minorUnitDigits: currency.minorDigits,
    );
    if (parsed == null || !parsed.isPositive) {
      setState(() => _error = 'Enter a valid positive budget limit.');
      return;
    }

    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await repo.saveBudget(
        periodMonth: widget.periodMonth,
        categoryId: _selectedCategoryId,
        limitAmountMinor: parsed.minorUnits,
        currencyCode: currency.code,
        alertThresholdPct: _alertThreshold.round(),
      );
      if (mounted) Navigator.pop(context);
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final categories =
        (ref.watch(budgetCategoriesProvider).asData?.value ?? const [])
            .where((c) => c.kind == 'expense' || c.kind == 'both')
            .toList();
    final currency = ref.watch(userCurrencyProvider);

    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Set Monthly Budget (${widget.periodMonth.substring(0, 7)})',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 4),
          Text(
            'Resets on the 1st of each month. Unused balances do not roll over.',
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 14),
          if (_error != null) ...[
            Text(
              _error!,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
            const SizedBox(height: 8),
          ],
          DropdownButtonFormField<String?>(
            initialValue: _selectedCategoryId,
            decoration: const InputDecoration(labelText: 'Budget Scope'),
            items: [
              const DropdownMenuItem<String?>(
                value: null,
                child: Text('Overall Monthly Budget'),
              ),
              ...categories.map(
                (c) => DropdownMenuItem<String?>(
                  value: c.id,
                  child: Text(c.name),
                ),
              ),
            ],
            onChanged: (val) => setState(() => _selectedCategoryId = val),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _amountController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(
              labelText: 'Monthly Limit (${currency.code})',
              prefixText: '${Money.symbolFor(currency.code)} ',
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Text('Alert at ${_alertThreshold.round()}%'),
              Expanded(
                child: Slider(
                  value: _alertThreshold,
                  min: 50,
                  max: 100,
                  divisions: 10,
                  onChanged: (v) => setState(() => _alertThreshold = v),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: _saving ? null : _save,
            child: Text(_saving ? 'Saving...' : 'Save Budget'),
          ),
        ],
      ),
    );
  }
}
