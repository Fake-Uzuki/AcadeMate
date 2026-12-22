import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/money/money.dart';
import '../domain/budget_analytics.dart';
import 'budget_providers.dart';

class AddTransactionSheet extends ConsumerStatefulWidget {
  const AddTransactionSheet({
    super.key,
    this.existing,
    required this.defaultMonth,
  });

  final LocalTransaction? existing;
  final String defaultMonth;

  static Future<void> show(
    BuildContext context, {
    LocalTransaction? existing,
    required String defaultMonth,
  }) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => AddTransactionSheet(
        existing: existing,
        defaultMonth: defaultMonth,
      ),
    );
  }

  @override
  ConsumerState<AddTransactionSheet> createState() =>
      _AddTransactionSheetState();
}

class _AddTransactionSheetState extends ConsumerState<AddTransactionSheet> {
  final _formKey = GlobalKey<FormState>();
  late String _type;
  late final TextEditingController _titleController;
  late final TextEditingController _amountController;
  late final TextEditingController _noteController;
  late String _dateKey;
  String? _categoryId;
  String? _paymentMethodId;
  String? _destPaymentMethodId;
  bool _saving = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    final ex = widget.existing;
    _type = ex?.transactionType ?? 'expense';
    _titleController = TextEditingController(text: ex?.merchantOrTitle ?? '');
    final currency = ref.read(userCurrencyProvider);
    _amountController = TextEditingController(
      text: ex == null
          ? ''
          : Money(
              ex.amountMinor,
              currencyCode: ex.currencyCode,
              minorUnitDigits: Money.defaultMinorUnitDigits(ex.currencyCode),
            ).toPlainString(),
    );
    _noteController = TextEditingController(text: ex?.note ?? '');
    _dateKey = ex?.transactionDate ?? formatDateKey(DateTime.now());
    _categoryId = ex?.categoryId;
    _paymentMethodId = ex?.paymentMethodId;
    _destPaymentMethodId = ex?.destinationPaymentMethodId;
    if (ex == null && !widget.defaultMonth.startsWith(_dateKey.substring(0, 7))) {
      _dateKey = widget.defaultMonth;
    }
    _error = null;
    assert(currency.code.isNotEmpty);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _amountController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final initial = DateTime.tryParse(_dateKey) ?? DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
    );
    if (picked != null) {
      setState(() => _dateKey = formatDateKey(picked));
    }
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final repo = ref.read(budgetRepositoryProvider);
    if (repo == null) return;

    final currency = ref.read(userCurrencyProvider);
    final parsed = Money.tryParse(
      _amountController.text,
      currencyCode: widget.existing?.currencyCode ?? currency.code,
      minorUnitDigits: widget.existing == null
          ? currency.minorDigits
          : Money.defaultMinorUnitDigits(widget.existing!.currencyCode),
    );
    if (parsed == null || !parsed.isPositive) {
      setState(() => _error = 'Enter a valid positive amount.');
      return;
    }

    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await repo.saveTransaction(
        id: widget.existing?.id,
        transactionType: _type,
        amountMinor: parsed.minorUnits,
        currencyCode: parsed.currencyCode,
        transactionDate: _dateKey,
        merchantOrTitle: _titleController.text,
        categoryId: _type == 'transfer' ? null : _categoryId,
        paymentMethodId: _paymentMethodId,
        destinationPaymentMethodId:
            _type == 'transfer' ? _destPaymentMethodId : null,
        note: _noteController.text,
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
        ref.watch(budgetCategoriesProvider).asData?.value ?? const [];
    final methods =
        ref.watch(paymentMethodsProvider).asData?.value ?? const [];
    final currency = ref.watch(userCurrencyProvider);

    final filteredCats = categories.where((c) {
      if (_type == 'income') return c.kind == 'income' || c.kind == 'both';
      return c.kind == 'expense' || c.kind == 'both';
    }).toList();

    if (_type != 'transfer' &&
        (_categoryId == null ||
            !filteredCats.any((c) => c.id == _categoryId)) &&
        filteredCats.isNotEmpty) {
      _categoryId = filteredCats.first.id;
    }
    if (_paymentMethodId == null && methods.isNotEmpty) {
      _paymentMethodId = methods.first.id;
    }
    if (_type == 'transfer' &&
        (_destPaymentMethodId == null ||
            _destPaymentMethodId == _paymentMethodId) &&
        methods.length > 1) {
      _destPaymentMethodId =
          methods.firstWhere((m) => m.id != _paymentMethodId).id;
    }

    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                widget.existing == null
                    ? 'Add Transaction'
                    : 'Edit Transaction',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 12),
              SegmentedButton<String>(
                segments: const [
                  ButtonSegment(value: 'expense', label: Text('Expense')),
                  ButtonSegment(value: 'income', label: Text('Income')),
                  ButtonSegment(value: 'refund', label: Text('Refund')),
                  ButtonSegment(value: 'transfer', label: Text('Transfer')),
                ],
                selected: {_type},
                onSelectionChanged: (sel) => setState(() => _type = sel.first),
              ),
              const SizedBox(height: 14),
              if (_error != null) ...[
                Text(
                  _error!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
                const SizedBox(height: 8),
              ],
              TextFormField(
                controller: _amountController,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(
                  labelText: 'Amount (${currency.code})',
                  prefixText: '${Money.symbolFor(currency.code)} ',
                ),
                validator: (v) {
                  final parsed = Money.tryParse(
                    v ?? '',
                    currencyCode: currency.code,
                    minorUnitDigits: currency.minorDigits,
                  );
                  if (parsed == null || !parsed.isPositive) {
                    return 'Enter a valid positive amount.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _titleController,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(
                  labelText: 'Title / Merchant',
                  hintText: 'e.g., Lunch, Jeepney fare, Allowance',
                ),
                validator: (v) =>
                    (v ?? '').trim().isEmpty ? 'Enter a title.' : null,
              ),
              const SizedBox(height: 12),
              if (_type != 'transfer') ...[
                DropdownButtonFormField<String>(
                  initialValue: filteredCats.any((c) => c.id == _categoryId)
                      ? _categoryId
                      : null,
                  decoration: const InputDecoration(labelText: 'Category'),
                  items: filteredCats
                      .map((c) =>
                          DropdownMenuItem(value: c.id, child: Text(c.name)))
                      .toList(),
                  onChanged: (val) => setState(() => _categoryId = val),
                ),
                const SizedBox(height: 12),
              ],
              DropdownButtonFormField<String>(
                initialValue: methods.any((m) => m.id == _paymentMethodId)
                    ? _paymentMethodId
                    : null,
                decoration: InputDecoration(
                  labelText: _type == 'transfer'
                      ? 'From Payment Method'
                      : 'Payment Method',
                ),
                items: methods
                    .map((m) =>
                        DropdownMenuItem(value: m.id, child: Text(m.name)))
                    .toList(),
                onChanged: (val) => setState(() => _paymentMethodId = val),
              ),
              if (_type == 'transfer') ...[
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: methods.any((m) => m.id == _destPaymentMethodId)
                      ? _destPaymentMethodId
                      : null,
                  decoration: const InputDecoration(
                    labelText: 'To Payment Method',
                  ),
                  items: methods
                      .map((m) =>
                          DropdownMenuItem(value: m.id, child: Text(m.name)))
                      .toList(),
                  onChanged: (val) =>
                      setState(() => _destPaymentMethodId = val),
                ),
              ],
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: _pickDate,
                icon: const Icon(Icons.calendar_today_outlined, size: 18),
                label: Text('Date: $_dateKey'),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _noteController,
                maxLines: 2,
                decoration: const InputDecoration(
                  labelText: 'Note (optional)',
                ),
              ),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: _saving ? null : _submit,
                child: Text(
                  _saving
                      ? 'Saving...'
                      : (widget.existing == null
                          ? 'Save Transaction'
                          : 'Update Transaction'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
