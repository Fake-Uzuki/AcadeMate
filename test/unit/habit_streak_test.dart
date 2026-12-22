import 'dart:convert';

import 'package:academate/core/database/app_database.dart';
import 'package:academate/features/habits/domain/habit_streak_calculator.dart';
import 'package:flutter_test/flutter_test.dart';

LocalHabit _habit({
  required String id,
  required String scheduleType,
  String startDate = '2026-12-01',
  List<int>? weekdays,
  int? weeklyTarget,
  String? archivedAt,
}) {
  return LocalHabit(
    id: id,
    userId: 'u1',
    name: 'Habit $id',
    icon: 'check_circle',
    colorHex: '#10B981',
    scheduleType: scheduleType,
    scheduledWeekdaysJson: weekdays == null ? null : jsonEncode(weekdays),
    weeklyTargetCount: weeklyTarget,
    dailyTargetCount: 1,
    reminderEnabled: false,
    startDate: startDate,
    archivedAt: archivedAt,
    position: 0,
    version: 1,
    createdAt: '2026-12-01T00:00:00.000Z',
    updatedAt: '2026-12-01T00:00:00.000Z',
  );
}

LocalHabitLog _log(String habitId, String dateKey, {String? deletedAt}) {
  return LocalHabitLog(
    id: '$habitId-$dateKey',
    userId: 'u1',
    habitId: habitId,
    logDate: dateKey,
    completedCount: deletedAt == null ? 1 : 0,
    isCompleted: deletedAt == null,
    loggedAt: '${dateKey}T12:00:00.000Z',
    version: 1,
    updatedAt: '${dateKey}T12:00:00.000Z',
    deletedAt: deletedAt,
  );
}

void main() {
  test('daily streak stays alive before today check-in and resets on missed day', () {
    final habit = _habit(id: 'h1', scheduleType: 'daily');
    final logs = [
      _log('h1', '2026-12-20'),
      _log('h1', '2026-12-21'),
    ];
    // Today (2026-12-22) not yet checked in -> streak still 2!
    var stats = computeHabitStats(
      habit: habit,
      habitLogs: logs,
      todayKey: '2026-12-22',
      weekStartDay: 1,
    );
    expect(stats.currentStreak, 2);
    expect(stats.completedToday, isFalse);

    // Check in today -> 3
    stats = computeHabitStats(
      habit: habit,
      habitLogs: [...logs, _log('h1', '2026-12-22')],
      todayKey: '2026-12-22',
      weekStartDay: 1,
    );
    expect(stats.currentStreak, 3);
    expect(stats.bestStreak, 3);

    // Undo yesterday (soft-deleted) -> streak drops to 1
    stats = computeHabitStats(
      habit: habit,
      habitLogs: [
        _log('h1', '2026-12-20'),
        _log('h1', '2026-12-21', deletedAt: '2026-12-22T01:00:00.000Z'),
        _log('h1', '2026-12-22'),
      ],
      todayKey: '2026-12-22',
      weekStartDay: 1,
    );
    expect(stats.currentStreak, 1);
  });

  test('weekdays habit ignores unscheduled days and breaks on missed scheduled day', () {
    // 2026-12-21 Mon, 2026-12-22 Tue, 2026-12-23 Wed
    final habit = _habit(
      id: 'hw',
      scheduleType: 'weekdays',
      startDate: '2026-12-14', // Mon
      weekdays: [1, 3, 5], // Mon, Wed, Fri
    );
    final logs = [
      _log('hw', '2026-12-14'), // Mon
      _log('hw', '2026-12-16'), // Wed
      _log('hw', '2026-12-18'), // Fri
      _log('hw', '2026-12-21'), // Mon
    ];
    final stats = computeHabitStats(
      habit: habit,
      habitLogs: logs,
      todayKey: '2026-12-22', // Tuesday (unscheduled)
      weekStartDay: 1,
    );
    expect(stats.currentStreak, 4);
    expect(stats.isDueToday, isFalse);

    // Skipping Wed 23rd breaks streak when checked on Thu 24th
    final broken = computeHabitStats(
      habit: habit,
      habitLogs: logs,
      todayKey: '2026-12-24',
      weekStartDay: 1,
    );
    expect(broken.currentStreak, 0);
    expect(broken.bestStreak, 4);
  });

  test('weekly_target respects weekStartDay and counts consecutive completed weeks', () {
    final habit = _habit(
      id: 'wt',
      scheduleType: 'weekly_target',
      startDate: '2026-12-07', // Mon
      weeklyTarget: 2,
    );
    final logs = [
      // Week of Dec 7 (Mon): 2 done
      _log('wt', '2026-12-08'),
      _log('wt', '2026-12-10'),
      // Week of Dec 14 (Mon): 2 done
      _log('wt', '2026-12-15'),
      _log('wt', '2026-12-19'),
      // Week of Dec 21 (Mon): 1 done so far (in progress)
      _log('wt', '2026-12-21'),
    ];
    final inProgress = computeHabitStats(
      habit: habit,
      habitLogs: logs,
      todayKey: '2026-12-22', // Tue
      weekStartDay: 1,
    );
    expect(inProgress.currentStreak, 2); // Prior 2 weeks intact
    expect(inProgress.weeklyCompletedCount, 1);

    final hit = computeHabitStats(
      habit: habit,
      habitLogs: [...logs, _log('wt', '2026-12-22')],
      todayKey: '2026-12-22',
      weekStartDay: 1,
    );
    expect(hit.currentStreak, 3);
  });

  test('computeDashboardSummary implements exact due_today formula', () {
    final habits = [
      _habit(id: 'daily', scheduleType: 'daily'), // due, done
      _habit(id: 'offday', scheduleType: 'weekdays', weekdays: [1, 3, 5]), // Tue -> not due
      _habit(id: 'wt_met', scheduleType: 'weekly_target', weeklyTarget: 1), // met yesterday, not done today -> NOT due
      _habit(id: 'future', scheduleType: 'daily', startDate: '2026-12-25'), // future -> not due
      _habit(id: 'archived', scheduleType: 'daily', archivedAt: '2026-12-10T00:00:00Z'), // archived -> not due
      _habit(id: 'daily_open', scheduleType: 'daily'), // due, not done
    ];
    final logs = [
      _log('daily', '2026-12-22'),
      _log('wt_met', '2026-12-21'), // Mon (same week as Tue Dec 22)
    ];

    final summary = computeDashboardSummary(
      habits: habits,
      logs: logs,
      todayKey: '2026-12-22', // Tuesday
      weekStartDay: 1,
    );
    expect(summary.dueTodayCount, 2);
    expect(summary.completedTodayCount, 1);
    expect(summary.percentRounded, 50);
  });
}
