import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/sync_status_chip.dart';
import '../domain/habit_streak_calculator.dart';
import 'habit_detail_screen.dart';
import 'habit_form_sheet.dart';
import 'habit_providers.dart';

class HabitsScreen extends ConsumerStatefulWidget {
  const HabitsScreen({super.key});

  @override
  ConsumerState<HabitsScreen> createState() => _HabitsScreenState();
}

class _HabitsScreenState extends ConsumerState<HabitsScreen> {
  bool _showArchived = false;

  @override
  Widget build(BuildContext context) {
    final allHabits = ref.watch(allHabitsProvider).asData?.value ?? const [];
    final allLogs = ref.watch(allHabitLogsProvider).asData?.value ?? const [];
    final weekStart = ref.watch(weekStartDayProvider);
    final summary = ref.watch(dashboardHabitSummaryProvider);
    final theme = Theme.of(context);
    final todayKey = localDateKey(DateTime.now());

    final visibleHabits = allHabits
        .where((h) => _showArchived ? h.archivedAt != null : h.archivedAt == null)
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Habits'),
        actions: [
          const SyncStatusChip(),
          IconButton(
            tooltip: 'Settings',
            icon: const Icon(Icons.settings_outlined),
            onPressed: () => context.push('/settings'),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => HabitFormSheet.show(context),
        icon: const Icon(Icons.add),
        label: const Text('Habit'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Today Progress',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        '${summary.completedTodayCount} / ${summary.dueTodayCount} '
                        '(${summary.percentRounded}%)',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: theme.colorScheme.secondary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: summary.ratio,
                      minHeight: 8,
                      color: theme.colorScheme.secondary,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          SegmentedButton<bool>(
            segments: const [
              ButtonSegment(value: false, label: Text('Active')),
              ButtonSegment(value: true, label: Text('Archived')),
            ],
            selected: {_showArchived},
            onSelectionChanged: (s) => setState(() => _showArchived = s.first),
          ),
          const SizedBox(height: 12),
          if (visibleHabits.isEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  _showArchived
                      ? 'No archived habits.'
                      : 'No habits yet. Tap + Habit to build your daily streak!',
                  textAlign: TextAlign.center,
                ),
              ),
            )
          else
            ...visibleHabits.map((habit) {
              final stats = computeHabitStats(
                habit: habit,
                habitLogs: allLogs,
                todayKey: todayKey,
                weekStartDay: weekStart,
              );
              final scheduleLabel = switch (habit.scheduleType) {
                'weekdays' => 'Weekdays',
                'weekly_target' =>
                  '${stats.weeklyCompletedCount}/${habit.weeklyTargetCount ?? 1} this week',
                _ => 'Daily',
              };

              return Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  leading: IconButton(
                    tooltip: stats.completedToday ? 'Undo check-in' : 'Check in',
                    icon: Icon(
                      stats.completedToday
                          ? Icons.check_circle_rounded
                          : Icons.radio_button_unchecked,
                      color: stats.completedToday
                          ? theme.colorScheme.secondary
                          : theme.colorScheme.outline,
                      size: 28,
                    ),
                    onPressed: _showArchived
                        ? null
                        : () async {
                            final repo = ref.read(habitRepositoryProvider);
                            if (repo == null) return;
                            if (stats.completedToday) {
                              await repo.undoCheckIn(
                                habit: habit,
                                dateKey: todayKey,
                                weekStartDay: weekStart,
                              );
                            } else {
                              await repo.checkIn(
                                habit: habit,
                                dateKey: todayKey,
                                increment: habit.dailyTargetCount > 1,
                                weekStartDay: weekStart,
                              );
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('Checked in: ${habit.name}'),
                                    action: SnackBarAction(
                                      label: 'Undo',
                                      onPressed: () => repo.undoCheckIn(
                                        habit: habit,
                                        dateKey: todayKey,
                                        weekStartDay: weekStart,
                                      ),
                                    ),
                                  ),
                                );
                              }
                            }
                          },
                  ),
                  title: Text(
                    habit.name,
                    style: stats.completedToday
                        ? TextStyle(
                            decoration: TextDecoration.lineThrough,
                            color: theme.colorScheme.onSurfaceVariant,
                          )
                        : null,
                  ),
                  subtitle: Text(
                    '$scheduleLabel'
                    '${habit.dailyTargetCount > 1 ? ' · ${stats.completedCountToday}/${habit.dailyTargetCount} today' : ''}'
                    ' · Best ${stats.bestStreak}',
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.local_fire_department,
                        size: 18,
                        color: Colors.deepOrange,
                      ),
                      const SizedBox(width: 2),
                      Text(
                        '${stats.currentStreak}',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => HabitDetailScreen(habitId: habit.id),
                    ),
                  ),
                ),
              );
            }),
        ],
      ),
    );
  }
}
