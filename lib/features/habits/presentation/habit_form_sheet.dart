import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../domain/habit_streak_calculator.dart';
import 'habit_providers.dart';

class HabitFormSheet extends ConsumerStatefulWidget {
  const HabitFormSheet({super.key, this.existing});

  final LocalHabit? existing;

  static Future<void> show(BuildContext context, {LocalHabit? existing}) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => HabitFormSheet(existing: existing),
    );
  }

  @override
  ConsumerState<HabitFormSheet> createState() => _HabitFormSheetState();
}

class _HabitFormSheetState extends ConsumerState<HabitFormSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _descController;
  late String _scheduleType;
  late Set<int> _selectedWeekdays;
  late int _weeklyTarget;
  late int _dailyTarget;
  late bool _reminderEnabled;
  TimeOfDay _reminderTime = const TimeOfDay(hour: 19, minute: 0);
  String? _error;
  bool _saving = false;

  static const _dayLabels = [
    (1, 'M'),
    (2, 'T'),
    (3, 'W'),
    (4, 'T'),
    (5, 'F'),
    (6, 'S'),
    (7, 'S'),
  ];

  @override
  void initState() {
    super.initState();
    final ex = widget.existing;
    _nameController = TextEditingController(text: ex?.name ?? '');
    _descController = TextEditingController(text: ex?.description ?? '');
    _scheduleType = ex?.scheduleType ?? 'daily';
    _selectedWeekdays = ex == null
        ? {1, 3, 5}
        : parseScheduledWeekdays(ex).toSet();
    _weeklyTarget = ex?.weeklyTargetCount ?? 3;
    _dailyTarget = ex?.dailyTargetCount ?? 1;
    _reminderEnabled = ex?.reminderEnabled ?? false;
    if (ex?.reminderTime != null) {
      final parts = ex!.reminderTime!.split(':');
      if (parts.length >= 2) {
        _reminderTime = TimeOfDay(
          hour: int.tryParse(parts[0]) ?? 19,
          minute: int.tryParse(parts[1]) ?? 0,
        );
      }
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final repo = ref.read(habitRepositoryProvider);
    if (repo == null) return;

    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      final timeStr =
          '${_reminderTime.hour.toString().padLeft(2, '0')}:'
          '${_reminderTime.minute.toString().padLeft(2, '0')}';
      await repo.saveHabit(
        id: widget.existing?.id,
        name: _nameController.text,
        description: _descController.text,
        scheduleType: _scheduleType,
        scheduledWeekdays:
            _scheduleType == 'weekdays' ? _selectedWeekdays.toList() : null,
        weeklyTargetCount:
            _scheduleType == 'weekly_target' ? _weeklyTarget : null,
        dailyTargetCount: _dailyTarget,
        reminderEnabled: _reminderEnabled,
        reminderTime: _reminderEnabled ? timeStr : null,
        weekStartDay: ref.read(weekStartDayProvider),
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
                widget.existing == null ? 'New Habit' : 'Edit Habit',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 12),
              if (_error != null) ...[
                Text(
                  _error!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
                const SizedBox(height: 8),
              ],
              TextFormField(
                controller: _nameController,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(
                  labelText: 'Habit Name',
                  hintText: 'e.g., Review Flashcards, Read 20 pages',
                ),
                validator: (v) =>
                    (v ?? '').trim().isEmpty ? 'Enter a habit name.' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _descController,
                decoration: const InputDecoration(
                  labelText: 'Description (optional)',
                ),
              ),
              const SizedBox(height: 14),
              SegmentedButton<String>(
                segments: const [
                  ButtonSegment(value: 'daily', label: Text('Daily')),
                  ButtonSegment(value: 'weekdays', label: Text('Weekdays')),
                  ButtonSegment(value: 'weekly_target', label: Text('Weekly')),
                ],
                selected: {_scheduleType},
                onSelectionChanged: (s) =>
                    setState(() => _scheduleType = s.first),
              ),
              if (_scheduleType == 'weekdays') ...[
                const SizedBox(height: 12),
                Wrap(
                  spacing: 6,
                  children: _dayLabels.map((pair) {
                    final selected = _selectedWeekdays.contains(pair.$1);
                    return FilterChip(
                      label: Text(pair.$2),
                      selected: selected,
                      onSelected: (val) => setState(() {
                        if (val) {
                          _selectedWeekdays.add(pair.$1);
                        } else {
                          _selectedWeekdays.remove(pair.$1);
                        }
                      }),
                    );
                  }).toList(),
                ),
              ],
              if (_scheduleType == 'weekly_target') ...[
                const SizedBox(height: 12),
                Row(
                  children: [
                    Text('$_weeklyTarget day(s) per week'),
                    Expanded(
                      child: Slider(
                        value: _weeklyTarget.toDouble(),
                        min: 1,
                        max: 7,
                        divisions: 6,
                        onChanged: (v) =>
                            setState(() => _weeklyTarget = v.round()),
                      ),
                    ),
                  ],
                ),
              ],
              const SizedBox(height: 8),
              Row(
                children: [
                  Text('Daily target: $_dailyTarget'),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.remove_circle_outline),
                    onPressed: _dailyTarget > 1
                        ? () => setState(() => _dailyTarget--)
                        : null,
                  ),
                  IconButton(
                    icon: const Icon(Icons.add_circle_outline),
                    onPressed: _dailyTarget < 20
                        ? () => setState(() => _dailyTarget++)
                        : null,
                  ),
                ],
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Daily Reminder'),
                subtitle: _reminderEnabled
                    ? Text('At ${_reminderTime.format(context)}')
                    : null,
                value: _reminderEnabled,
                onChanged: (v) => setState(() => _reminderEnabled = v),
              ),
              if (_reminderEnabled)
                OutlinedButton.icon(
                  onPressed: () async {
                    final picked = await showTimePicker(
                      context: context,
                      initialTime: _reminderTime,
                    );
                    if (picked != null) {
                      setState(() => _reminderTime = picked);
                    }
                  },
                  icon: const Icon(Icons.access_time),
                  label: Text('Pick time (${_reminderTime.format(context)})'),
                ),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: _saving ? null : _submit,
                child: Text(
                  _saving
                      ? 'Saving...'
                      : (widget.existing == null ? 'Create Habit' : 'Save Changes'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
