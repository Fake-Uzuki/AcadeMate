import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/widgets/sync_status_chip.dart';
import '../domain/pomodoro_engine.dart';
import 'pomodoro_providers.dart';
import 'pomodoro_settings_sheet.dart';

class PomodoroScreen extends ConsumerStatefulWidget {
  const PomodoroScreen({super.key});

  @override
  ConsumerState<PomodoroScreen> createState() => _PomodoroScreenState();
}

class _PomodoroScreenState extends ConsumerState<PomodoroScreen> {
  final _subjectController = TextEditingController();
  String _selectedType = 'focus';
  int _completedCycles = 0;
  int? _displayRemainingSec;
  Timer? _uiTicker;

  @override
  void initState() {
    super.initState();
    _uiTicker = Timer.periodic(const Duration(seconds: 1), (_) => _refreshDisplay());
    WidgetsBinding.instance.addPostFrameCallback((_) => _refreshDisplay());
  }

  @override
  void dispose() {
    _uiTicker?.cancel();
    _subjectController.dispose();
    super.dispose();
  }

  Future<void> _refreshDisplay() async {
    final repo = ref.read(pomodoroRepositoryProvider);
    final clock = ref.read(monotonicClockProvider);
    final config = ref.read(pomodoroConfigProvider);
    if (repo == null) return;

    final result = await repo.hydrateAndCheckCompletion(config);
    if (!mounted) return;
    if (result.finalized && result.nextType != null) {
      setState(() {
        _selectedType = result.nextType!;
        _completedCycles = result.nextCompletedCycles;
        _displayRemainingSec = config.durationFor(_selectedType);
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Session finished! Up next: ${sessionTypeLabel(result.nextType!)}.',
          ),
        ),
      );
      return;
    }

    final active = await repo.getActiveState();
    if (!mounted) return;
    if (active == null) {
      setState(() => _displayRemainingSec = null);
      return;
    }
    final mono = await clock.elapsedRealtimeMs();
    final rem = computeRemainingSec(
      active,
      nowMonotonicMs: mono,
      nowUtc: clock.nowUtc(),
    );
    if (mounted) {
      setState(() {
        _selectedType = active.sessionType;
        _completedCycles = active.completedFocusCycles;
        _displayRemainingSec = rem;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final config = ref.watch(pomodoroConfigProvider);
    final active = ref.watch(activePomodoroStateProvider).asData?.value;
    final todayStats = ref.watch(todayFocusStatsProvider).asData?.value ??
        (minutes: 0, sessions: 0);
    final sessions =
        ref.watch(recentPomodoroSessionsProvider).asData?.value ?? const [];

    final planned = active?.plannedDurationSec ?? config.durationFor(_selectedType);
    final remaining = _displayRemainingSec ??
        (active == null
            ? planned
            : (active.plannedDurationSec - active.accumulatedElapsedSec)
                .clamp(0, active.plannedDurationSec));
    final progress = planned <= 0 ? 0.0 : (1.0 - (remaining / planned)).clamp(0.0, 1.0);

    final filledDots = _completedCycles % config.sessionsBeforeLongBreak;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Focus'),
        actions: [
          const SyncStatusChip(),
          IconButton(
            tooltip: 'Timer Settings',
            icon: const Icon(Icons.tune),
            onPressed: () => PomodoroSettingsSheet.show(context),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          SegmentedButton<String>(
            segments: const [
              ButtonSegment(value: 'focus', label: Text('Focus')),
              ButtonSegment(value: 'short_break', label: Text('Short')),
              ButtonSegment(value: 'long_break', label: Text('Long')),
            ],
            selected: {active?.sessionType ?? _selectedType},
            onSelectionChanged: active != null
                ? null
                : (s) => setState(() => _selectedType = s.first),
          ),
          const SizedBox(height: 24),

          // Circular timer ring
          Center(
            child: SizedBox(
              width: 230,
              height: 230,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox.expand(
                    child: CircularProgressIndicator(
                      value: progress,
                      strokeWidth: 12,
                      strokeCap: StrokeCap.round,
                      backgroundColor: theme.colorScheme.surfaceContainerHighest,
                    ),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        formatCountdown(remaining),
                        style: theme.textTheme.displayMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        active == null
                            ? sessionTypeLabel(_selectedType)
                            : '${sessionTypeLabel(active.sessionType)} · ${active.status}',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Cycle indicator dots
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              config.sessionsBeforeLongBreak,
              (i) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: Icon(
                  i < filledDots ? Icons.circle : Icons.circle_outlined,
                  size: 12,
                  color: theme.colorScheme.primary,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),

          if (active == null) ...[
            TextField(
              controller: _subjectController,
              decoration: const InputDecoration(
                labelText: 'Subject / Task (optional)',
                prefixIcon: Icon(Icons.label_outline),
              ),
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: () async {
                final repo = ref.read(pomodoroRepositoryProvider);
                if (repo == null) return;
                await repo.startSession(
                  sessionType: _selectedType,
                  plannedDurationSec: config.durationFor(_selectedType),
                  completedFocusCycles: _completedCycles,
                  subject: _subjectController.text,
                );
                await _refreshDisplay();
              },
              icon: const Icon(Icons.play_arrow_rounded),
              label: Text('Start ${sessionTypeLabel(_selectedType)}'),
            ),
          ] else ...[
            Row(
              children: [
                Expanded(
                  child: FilledButton.icon(
                    onPressed: () async {
                      final repo = ref.read(pomodoroRepositoryProvider);
                      if (repo == null) return;
                      if (active.status == 'running') {
                        await repo.pauseSession();
                      } else {
                        await repo.resumeSession();
                      }
                      await _refreshDisplay();
                    },
                    icon: Icon(
                      active.status == 'running'
                          ? Icons.pause_rounded
                          : Icons.play_arrow_rounded,
                    ),
                    label: Text(active.status == 'running' ? 'Pause' : 'Resume'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () async {
                      final next = await ref
                          .read(pomodoroRepositoryProvider)
                          ?.skipSession(config);
                      if (next != null && mounted) {
                        setState(() {
                          _selectedType = next.nextType;
                          _completedCycles = next.nextCompletedCycles;
                          _displayRemainingSec = null;
                        });
                      }
                    },
                    icon: const Icon(Icons.skip_next_rounded),
                    label: const Text('Skip'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            TextButton.icon(
              onPressed: () async {
                await ref.read(pomodoroRepositoryProvider)?.cancelSession();
                if (mounted) {
                  setState(() => _displayRemainingSec = null);
                }
              },
              icon: const Icon(Icons.close),
              label: const Text('Cancel Session'),
            ),
          ],

          const SizedBox(height: 20),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Column(
                    children: [
                      Text(
                        '${todayStats.minutes} min',
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Text('Focus Today'),
                    ],
                  ),
                  Column(
                    children: [
                      Text(
                        '${todayStats.sessions}',
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Text('Completed'),
                    ],
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),
          Text('Recent Sessions', style: theme.textTheme.titleSmall),
          const SizedBox(height: 8),
          if (sessions.isEmpty)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Text(
                  'No Pomodoro sessions logged yet.',
                  textAlign: TextAlign.center,
                ),
              ),
            )
          else
            ...sessions.map((LocalPomodoroSession s) {
              return Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: Icon(
                    s.status == 'completed'
                        ? Icons.check_circle_outline
                        : Icons.skip_next_outlined,
                    color: s.status == 'completed'
                        ? theme.colorScheme.secondary
                        : theme.colorScheme.outline,
                  ),
                  title: Text(
                    s.subject ?? sessionTypeLabel(s.sessionType),
                  ),
                  subtitle: Text('${s.localDate} · ${s.status}'),
                  trailing: Text('${(s.actualDurationSec / 60).ceil()}m'),
                ),
              );
            }),
        ],
      ),
    );
  }
}
