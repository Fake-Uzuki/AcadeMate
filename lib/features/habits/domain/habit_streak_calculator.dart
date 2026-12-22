import 'dart:convert';
import 'dart:math';

import '../../../core/database/app_database.dart';

/// Pure local calendar date string (`YYYY-MM-DD`) — never converted via UTC.
String localDateKey(DateTime dt) {
  final y = dt.year.toString().padLeft(4, '0');
  final m = dt.month.toString().padLeft(2, '0');
  final d = dt.day.toString().padLeft(2, '0');
  return '$y-$m-$d';
}

/// Parses `YYYY-MM-DD` into a UTC midnight [DateTime] purely for safe calendar
/// arithmetic (immune to 23h/25h DST transitions).
DateTime parseLocalDate(String key) {
  final parts = key.split('-');
  return DateTime.utc(
    int.parse(parts[0]),
    int.parse(parts[1]),
    int.parse(parts[2]),
  );
}

DateTime startOfWeek(DateTime date, int weekStartDay) {
  // date.weekday: 1=Mon .. 7=Sun. weekStartDay: 1=Mon or 7=Sun.
  final diff = (date.weekday - weekStartDay + 7) % 7;
  return date.subtract(Duration(days: diff));
}

List<int> parseScheduledWeekdays(LocalHabit habit) {
  final raw = habit.scheduledWeekdaysJson;
  if (raw == null || raw.isEmpty) return const [];
  try {
    final decoded = jsonDecode(raw);
    if (decoded is List) {
      return decoded.map((e) => (e as num).toInt()).toSet().toList()..sort();
    }
  } catch (_) {}
  return const [];
}

class HabitStats {
  const HabitStats({
    required this.currentStreak,
    required this.bestStreak,
    required this.completedToday,
    required this.completedCountToday,
    required this.weeklyCompletedCount,
    required this.isDueToday,
  });

  final int currentStreak;
  final int bestStreak;
  final bool completedToday;
  final int completedCountToday;
  final int weeklyCompletedCount;
  final bool isDueToday;
}

class DashboardHabitSummary {
  const DashboardHabitSummary({
    required this.completedTodayCount,
    required this.dueTodayCount,
  });

  final int completedTodayCount;
  final int dueTodayCount;

  double get ratio =>
      dueTodayCount <= 0 ? 0.0 : (completedTodayCount / dueTodayCount).clamp(0.0, 1.0);

  int get percentRounded => (ratio * 100).round();
}

/// Computes deterministic local-date streaks and today's completion state for [habit].
HabitStats computeHabitStats({
  required LocalHabit habit,
  required Iterable<LocalHabitLog> habitLogs,
  required String todayKey,
  required int weekStartDay,
}) {
  final today = parseLocalDate(todayKey);
  final start = parseLocalDate(habit.startDate);
  final weekdays = parseScheduledWeekdays(habit);

  final activeLogsByDate = <String, LocalHabitLog>{};
  final completedDates = <String>{};

  for (final log in habitLogs) {
    if (log.habitId != habit.id || log.deletedAt != null) continue;
    activeLogsByDate[log.logDate] = log;
    if (log.isCompleted) {
      completedDates.add(log.logDate);
    }
  }

  final todayLog = activeLogsByDate[todayKey];
  final completedCountToday = todayLog?.completedCount ?? 0;
  final completedToday = todayLog?.isCompleted ?? false;

  // Weekly completions for current week (honoring weekStartDay = 1 Mon or 7 Sun).
  final thisWeekStart = startOfWeek(today, weekStartDay);
  final thisWeekEnd = thisWeekStart.add(const Duration(days: 6));
  var weeklyCompletedCount = 0;
  for (final dateStr in completedDates) {
    final dt = parseLocalDate(dateStr);
    if (!dt.isBefore(thisWeekStart) && !dt.isAfter(thisWeekEnd)) {
      weeklyCompletedCount++;
    }
  }

  // Due-today determination (for active started habits).
  final started = !start.isAfter(today);
  final isDueToday = started &&
      habit.deletedAt == null &&
      habit.archivedAt == null &&
      switch (habit.scheduleType) {
        'daily' => true,
        'weekdays' => weekdays.contains(today.weekday),
        'weekly_target' =>
          weeklyCompletedCount < (habit.weeklyTargetCount ?? 1) || completedToday,
        _ => true,
      };

  int currentStreak = 0;
  int bestStreak = 0;

  if (habit.scheduleType == 'daily') {
    // Current streak: today does NOT break an ongoing streak before midnight.
    var cursor = completedToday ? today : today.subtract(const Duration(days: 1));
    while (!cursor.isBefore(start) && completedDates.contains(localDateKey(cursor))) {
      currentStreak++;
      cursor = cursor.subtract(const Duration(days: 1));
    }

    // Best streak across full history.
    final sorted = completedDates.toList()..sort();
    var run = 0;
    DateTime? prev;
    for (final d in sorted) {
      final dt = parseLocalDate(d);
      if (prev != null && dt.difference(prev).inDays == 1) {
        run++;
      } else {
        run = 1;
      }
      bestStreak = max(bestStreak, run);
      prev = dt;
    }
  } else if (habit.scheduleType == 'weekdays') {
    final daySet = weekdays.toSet();
    if (daySet.isNotEmpty) {
      // Current streak walks back across scheduled weekdays only.
      var cursor = today;
      if (daySet.contains(cursor.weekday) && !completedToday) {
        cursor = cursor.subtract(const Duration(days: 1));
      }
      var guard = 0;
      while (!cursor.isBefore(start) && guard < 1500) {
        guard++;
        if (daySet.contains(cursor.weekday)) {
          if (completedDates.contains(localDateKey(cursor))) {
            currentStreak++;
          } else {
            break;
          }
        }
        cursor = cursor.subtract(const Duration(days: 1));
      }

      // Best streak across scheduled weekdays from startDate..today.
      var walk = start;
      var run = 0;
      while (!walk.isAfter(today)) {
        if (daySet.contains(walk.weekday)) {
          if (completedDates.contains(localDateKey(walk))) {
            run++;
            bestStreak = max(bestStreak, run);
          } else if (!walk.isAtSameMomentAs(today)) {
            run = 0;
          }
        }
        walk = walk.add(const Duration(days: 1));
      }
    }
  } else if (habit.scheduleType == 'weekly_target') {
    final target = habit.weeklyTargetCount ?? 1;
    final countsByWeek = <String, int>{};
    for (final d in completedDates) {
      final ws = localDateKey(startOfWeek(parseLocalDate(d), weekStartDay));
      countsByWeek[ws] = (countsByWeek[ws] ?? 0) + 1;
    }

    // Current streak: consecutive completed weeks. Current week adds +1 once met,
    // and never breaks prior consecutive weeks until it closes short.
    var wk = thisWeekStart;
    final startWeek = startOfWeek(start, weekStartDay);
    if ((countsByWeek[localDateKey(wk)] ?? 0) >= target) {
      currentStreak++;
    }
    wk = wk.subtract(const Duration(days: 7));
    while (!wk.isBefore(startWeek)) {
      if ((countsByWeek[localDateKey(wk)] ?? 0) >= target) {
        currentStreak++;
        wk = wk.subtract(const Duration(days: 7));
      } else {
        break;
      }
    }

    // Best streak across weeks.
    var walkWk = startWeek;
    var run = 0;
    while (!walkWk.isAfter(thisWeekStart)) {
      final hit = (countsByWeek[localDateKey(walkWk)] ?? 0) >= target;
      if (hit) {
        run++;
        bestStreak = max(bestStreak, run);
      } else if (!walkWk.isAtSameMomentAs(thisWeekStart)) {
        run = 0;
      }
      walkWk = walkWk.add(const Duration(days: 7));
    }
  }

  bestStreak = max(bestStreak, currentStreak);

  return HabitStats(
    currentStreak: currentStreak,
    bestStreak: bestStreak,
    completedToday: completedToday,
    completedCountToday: completedCountToday,
    weeklyCompletedCount: weeklyCompletedCount,
    isDueToday: isDueToday,
  );
}

/// Exact dashboard completion formula:
/// `due_today` = active habits (`deletedAt == null && archivedAt == null && startDate <= today`)
/// matching `daily`, `weekdays` containing today, or `weekly_target` with target remaining (or completed today).
DashboardHabitSummary computeDashboardSummary({
  required Iterable<LocalHabit> habits,
  required Iterable<LocalHabitLog> logs,
  required String todayKey,
  required int weekStartDay,
}) {
  var due = 0;
  var done = 0;
  for (final habit in habits) {
    if (habit.deletedAt != null || habit.archivedAt != null) continue;
    final stats = computeHabitStats(
      habit: habit,
      habitLogs: logs,
      todayKey: todayKey,
      weekStartDay: weekStartDay,
    );
    if (stats.isDueToday) {
      due++;
      if (stats.completedToday) done++;
    }
  }
  return DashboardHabitSummary(completedTodayCount: done, dueTodayCount: due);
}
