import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/habit_streak_calculator.dart';
import 'habit_form_sheet.dart';
import 'habit_providers.dart';

class HabitDetailScreen extends ConsumerWidget {
  const HabitDetailScreen({super.key, required this.habitId});

  final String habitId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final habits = ref.watch(allHabitsProvider).asData?.value ?? const [];
    final habit = habits.where((h) => h.id == habitId).firstOrNull;
    final logs = ref.watch(allHabitLogsProvider).asData?.value ?? const [];
    final weekStart = ref.watch(weekStartDayProvider);
    final theme = Theme.of(context);

    if (habit == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Habit Details')),
        body: const Center(child: Text('Habit not found.')),
      );
    }

    final todayKey = localDateKey(DateTime.now());
    final stats = computeHabitStats(
      habit: habit,
      habitLogs: logs,
      todayKey: todayKey,
      weekStartDay: weekStart,
    );
    final completedDates = logs
        .where((l) => l.habitId == habit.id && l.deletedAt == null && l.isCompleted)
        .map((l) => l.logDate)
        .toSet();
    final isArchived = habit.archivedAt != null;

    // Build last 35 calendar days (5 weeks heatmap).
    final today = parseLocalDate(todayKey);
    final days = List.generate(
      35,
      (i) => localDateKey(today.subtract(Duration(days: 34 - i))),
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(habit.name),
        actions: [
          IconButton(
            tooltip: 'Edit habit',
            icon: const Icon(Icons.edit_outlined),
            onPressed: () => HabitFormSheet.show(context, existing: habit),
          ),
          PopupMenuButton<String>(
            onSelected: (action) async {
              final repo = ref.read(habitRepositoryProvider);
              if (repo == null) return;
              if (action == 'archive') {
                await repo.setArchived(habit.id, !isArchived);
              } else if (action == 'delete') {
                await repo.softDeleteHabit(habit.id);
                if (context.mounted) Navigator.pop(context);
              }
            },
            itemBuilder: (_) => [
              PopupMenuItem(
                value: 'archive',
                child: Text(isArchived ? 'Unarchive' : 'Archive'),
              ),
              const PopupMenuItem(value: 'delete', child: Text('Delete')),
            ],
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (habit.description != null) ...[
            Text(habit.description!, style: theme.textTheme.bodyMedium),
            const SizedBox(height: 12),
          ],
          Row(
            children: [
              Expanded(
                child: _StatCard(
                  label: 'Current Streak',
                  value: '${stats.currentStreak}',
                  icon: Icons.local_fire_department,
                  color: Colors.deepOrange,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _StatCard(
                  label: 'Best Streak',
                  value: '${stats.bestStreak}',
                  icon: Icons.emoji_events_outlined,
                  color: Colors.amber.shade700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            'Last 35 Days (tap any day to check in / undo)',
            style: theme.textTheme.titleSmall,
          ),
          const SizedBox(height: 10),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 7,
                  mainAxisSpacing: 6,
                  crossAxisSpacing: 6,
                ),
                itemCount: days.length,
                itemBuilder: (ctx, i) {
                  final key = days[i];
                  final done = completedDates.contains(key);
                  final dayNum = key.substring(8);
                  return InkWell(
                    borderRadius: BorderRadius.circular(8),
                    onTap: () {
                      final repo = ref.read(habitRepositoryProvider);
                      if (repo == null) return;
                      if (done) {
                        repo.undoCheckIn(
                          habit: habit,
                          dateKey: key,
                          weekStartDay: weekStart,
                        );
                      } else {
                        repo.checkIn(
                          habit: habit,
                          dateKey: key,
                          weekStartDay: weekStart,
                        );
                      }
                    },
                    child: Container(
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: done
                            ? theme.colorScheme.secondary
                            : theme.colorScheme.surfaceContainerHighest,
                      ),
                      child: Text(
                        dayNum,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: done
                              ? theme.colorScheme.onSecondary
                              : theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color),
            const SizedBox(height: 8),
            Text(
              value,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            Text(label, style: Theme.of(context).textTheme.labelSmall),
          ],
        ),
      ),
    );
  }
}
