import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/pomodoro_engine.dart';
import 'pomodoro_providers.dart';

class PomodoroSettingsSheet extends ConsumerStatefulWidget {
  const PomodoroSettingsSheet({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => const PomodoroSettingsSheet(),
    );
  }

  @override
  ConsumerState<PomodoroSettingsSheet> createState() =>
      _PomodoroSettingsSheetState();
}

class _PomodoroSettingsSheetState extends ConsumerState<PomodoroSettingsSheet> {
  late int _focusMin;
  late int _shortMin;
  late int _longMin;
  late int _cycles;
  late bool _autoBreaks;
  late bool _autoFocus;

  @override
  void initState() {
    super.initState();
    final cfg = ref.read(pomodoroConfigProvider);
    _focusMin = (cfg.focusSec ~/ 60).clamp(5, 120);
    _shortMin = (cfg.shortBreakSec ~/ 60).clamp(1, 30);
    _longMin = (cfg.longBreakSec ~/ 60).clamp(5, 60);
    _cycles = cfg.sessionsBeforeLongBreak.clamp(2, 8);
    _autoBreaks = cfg.autoStartBreaks;
    _autoFocus = cfg.autoStartFocus;
  }

  Future<void> _save() async {
    await ref.read(pomodoroRepositoryProvider)?.saveConfigToProfile(
          PomodoroConfig(
            focusSec: _focusMin * 60,
            shortBreakSec: _shortMin * 60,
            longBreakSec: _longMin * 60,
            sessionsBeforeLongBreak: _cycles,
            autoStartBreaks: _autoBreaks,
            autoStartFocus: _autoFocus,
          ),
        );
    if (mounted) Navigator.pop(context);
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
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Timer Settings',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 12),
          _SliderRow(
            label: 'Focus Duration',
            valueLabel: '$_focusMin min',
            value: _focusMin.toDouble(),
            min: 5,
            max: 120,
            divisions: 23,
            onChanged: (v) => setState(() => _focusMin = v.round()),
          ),
          _SliderRow(
            label: 'Short Break',
            valueLabel: '$_shortMin min',
            value: _shortMin.toDouble(),
            min: 1,
            max: 30,
            divisions: 29,
            onChanged: (v) => setState(() => _shortMin = v.round()),
          ),
          _SliderRow(
            label: 'Long Break',
            valueLabel: '$_longMin min',
            value: _longMin.toDouble(),
            min: 5,
            max: 60,
            divisions: 11,
            onChanged: (v) => setState(() => _longMin = v.round()),
          ),
          _SliderRow(
            label: 'Focus Cycles Before Long Break',
            valueLabel: '$_cycles',
            value: _cycles.toDouble(),
            min: 2,
            max: 8,
            divisions: 6,
            onChanged: (v) => setState(() => _cycles = v.round()),
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Auto-start breaks'),
            value: _autoBreaks,
            onChanged: (v) => setState(() => _autoBreaks = v),
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Auto-start focus after break'),
            value: _autoFocus,
            onChanged: (v) => setState(() => _autoFocus = v),
          ),
          const SizedBox(height: 12),
          FilledButton(onPressed: _save, child: const Text('Save Settings')),
        ],
      ),
    );
  }
}

class _SliderRow extends StatelessWidget {
  const _SliderRow({
    required this.label,
    required this.valueLabel,
    required this.value,
    required this.min,
    required this.max,
    required this.divisions,
    required this.onChanged,
  });

  final String label;
  final String valueLabel;
  final double value;
  final double min;
  final double max;
  final int divisions;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [Text(label), Text(valueLabel)],
        ),
        Slider(
          value: value,
          min: min,
          max: max,
          divisions: divisions,
          onChanged: onChanged,
        ),
      ],
    );
  }
}
