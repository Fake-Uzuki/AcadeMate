import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/sync_engine.dart';
import '../../../core/services/notification_service.dart';
import '../domain/habit_streak_calculator.dart';

class HabitValidationException implements Exception {
  const HabitValidationException(this.message);
  final String message;

  @override
  String toString() => message;
}

class HabitRepository {
  HabitRepository({
    required this.db,
    required this.userId,
    this.syncEngine,
    this.notifications,
  });

  final AppDatabase db;
  final String userId;
  final SyncEngine? syncEngine;
  final NotificationService? notifications;
  static const Uuid _uuid = Uuid();

  void _notifySync() => syncEngine?.scheduleSync();
  String _nowIso() => DateTime.now().toUtc().toIso8601String();

  Stream<List<LocalHabit>> watchHabits({bool includeArchived = false}) {
    final query = db.select(db.localHabits)
      ..where((t) {
        final base = t.userId.equals(userId) & t.deletedAt.isNull();
        return includeArchived ? base : base & t.archivedAt.isNull();
      })
      ..orderBy([
        (t) => OrderingTerm.asc(t.position),
        (t) => OrderingTerm.asc(t.createdAt),
      ]);
    return query.watch();
  }

  Stream<List<LocalHabitLog>> watchAllLogs() {
    final query = db.select(db.localHabitLogs)
      ..where((t) => t.userId.equals(userId) & t.deletedAt.isNull());
    return query.watch();
  }

  Future<String> saveHabit({
    String? id,
    required String name,
    String? description,
    String icon = 'check_circle',
    String colorHex = '#10B981',
    required String scheduleType, // daily | weekdays | weekly_target
    List<int>? scheduledWeekdays,
    int? weeklyTargetCount,
    int dailyTargetCount = 1,
    String? reminderTime, // HH:mm
    bool reminderEnabled = false,
    String? startDate,
    int weekStartDay = 1,
  }) async {
    final cleanName = name.trim();
    if (cleanName.isEmpty || cleanName.length > 100) {
      throw const HabitValidationException('Habit name must be 1–100 characters.');
    }
    if (scheduleType == 'weekdays') {
      final cleanDays = (scheduledWeekdays ?? const [])
          .where((d) => d >= 1 && d <= 7)
          .toSet()
          .toList()
        ..sort();
      if (cleanDays.isEmpty) {
        throw const HabitValidationException('Select at least one weekday.');
      }
      scheduledWeekdays = cleanDays;
      weeklyTargetCount = null;
    } else if (scheduleType == 'weekly_target') {
      if (weeklyTargetCount == null ||
          weeklyTargetCount < 1 ||
          weeklyTargetCount > 7) {
        throw const HabitValidationException(
          'Weekly target must be between 1 and 7 days.',
        );
      }
      scheduledWeekdays = null;
    } else {
      scheduledWeekdays = null;
      weeklyTargetCount = null;
    }

    final isNew = id == null;
    final habitId = id ?? _uuid.v7();
    final nowIso = _nowIso();
    final cleanDesc =
        (description?.trim().isEmpty ?? true) ? null : description!.trim();

    late LocalHabit saved;
    await db.transaction(() async {
      final existing = isNew
          ? null
          : await (db.select(db.localHabits)..where((t) => t.id.equals(habitId)))
              .getSingleOrNull();
      final baseVersion = existing?.version ?? 0;
      final createdAt = existing?.createdAt ?? nowIso;
      final effectiveStart =
          startDate ?? existing?.startDate ?? localDateKey(DateTime.now());
      final weekdaysJson =
          scheduledWeekdays == null ? null : jsonEncode(scheduledWeekdays);

      await db.into(db.localHabits).insertOnConflictUpdate(
            LocalHabitsCompanion.insert(
              id: habitId,
              userId: userId,
              name: cleanName,
              description: Value(cleanDesc),
              icon: Value(icon),
              colorHex: Value(colorHex),
              scheduleType: scheduleType,
              scheduledWeekdaysJson: Value(weekdaysJson),
              weeklyTargetCount: Value(weeklyTargetCount),
              dailyTargetCount: Value(dailyTargetCount.clamp(1, 99)),
              reminderTime: Value(reminderTime),
              reminderEnabled: Value(reminderEnabled),
              startDate: effectiveStart,
              archivedAt: Value(existing?.archivedAt),
              position: Value(existing?.position ?? 0),
              version: Value(baseVersion + 1),
              createdAt: createdAt,
              updatedAt: nowIso,
              deletedAt: const Value(null),
            ),
          );

      await db.enqueueMutation(
        entityType: 'habits',
        entityId: habitId,
        operation: 'upsert',
        baseVersion: baseVersion,
        isNewLocalRecord: isNew,
        payload: {
          'id': habitId,
          'user_id': userId,
          'name': cleanName,
          'description': cleanDesc,
          'icon': icon,
          'color_hex': colorHex,
          'schedule_type': scheduleType,
          'scheduled_weekdays': scheduledWeekdays,
          'weekly_target_count': weeklyTargetCount,
          'daily_target_count': dailyTargetCount.clamp(1, 99),
          'reminder_time': reminderTime,
          'reminder_enabled': reminderEnabled,
          'start_date': effectiveStart,
          'archived_at': existing?.archivedAt,
          'position': existing?.position ?? 0,
          'created_at': createdAt,
          'updated_at': nowIso,
          'deleted_at': null,
        },
      );

      saved = await (db.select(db.localHabits)..where((t) => t.id.equals(habitId)))
          .getSingle();
    });

    await _rescheduleReminders(saved, weekStartDay: weekStartDay);
    _notifySync();
    return habitId;
  }

  /// Checks in (or increments count) for [habit] on pure local calendar date [dateKey].
  Future<void> checkIn({
    required LocalHabit habit,
    required String dateKey,
    bool increment = false,
    String? note,
    int weekStartDay = 1,
  }) async {
    final nowIso = _nowIso();
    await db.transaction(() async {
      final existing = await (db.select(db.localHabitLogs)
            ..where(
              (t) =>
                  t.habitId.equals(habit.id) &
                  t.logDate.equals(dateKey),
            ))
          .getSingleOrNull();

      final isNew = existing == null;
      final logId = existing?.id ?? _uuid.v7();
      final baseVersion = existing?.version ?? 0;

      final nextCount = existing != null && existing.deletedAt == null && increment
          ? (existing.completedCount + 1).clamp(1, 99)
          : habit.dailyTargetCount;
      final isCompleted = nextCount >= habit.dailyTargetCount;

      await db.into(db.localHabitLogs).insertOnConflictUpdate(
            LocalHabitLogsCompanion.insert(
              id: logId,
              userId: userId,
              habitId: habit.id,
              logDate: dateKey,
              completedCount: Value(nextCount),
              isCompleted: Value(isCompleted),
              note: Value(note ?? existing?.note),
              loggedAt: nowIso,
              version: Value(baseVersion + 1),
              updatedAt: nowIso,
              deletedAt: const Value(null),
            ),
          );

      await db.enqueueMutation(
        entityType: 'habit_logs',
        entityId: logId,
        operation: 'upsert',
        baseVersion: baseVersion,
        isNewLocalRecord: isNew,
        payload: {
          'id': logId,
          'user_id': userId,
          'habit_id': habit.id,
          'log_date': dateKey,
          'completed_count': nextCount,
          'is_completed': isCompleted,
          'note': note ?? existing?.note,
          'logged_at': nowIso,
          'updated_at': nowIso,
          'deleted_at': null,
        },
      );
    });

    await _rescheduleReminders(habit, weekStartDay: weekStartDay);
    _notifySync();
  }

  /// Undoes a check-in by soft-deleting the `(habit_id, log_date)` row so streaks
  /// deterministically recompute and sync propagates the undo cleanly.
  Future<void> undoCheckIn({
    required LocalHabit habit,
    required String dateKey,
    int weekStartDay = 1,
  }) async {
    final nowIso = _nowIso();
    await db.transaction(() async {
      final existing = await (db.select(db.localHabitLogs)
            ..where(
              (t) =>
                  t.habitId.equals(habit.id) &
                  t.logDate.equals(dateKey),
            ))
          .getSingleOrNull();
      if (existing == null || existing.deletedAt != null) return;

      await (db.update(db.localHabitLogs)..where((t) => t.id.equals(existing.id)))
          .write(
        LocalHabitLogsCompanion(
          completedCount: const Value(0),
          isCompleted: const Value(false),
          deletedAt: Value(nowIso),
          updatedAt: Value(nowIso),
          version: Value(existing.version + 1),
        ),
      );

      await db.enqueueMutation(
        entityType: 'habit_logs',
        entityId: existing.id,
        operation: 'soft_delete',
        baseVersion: existing.version,
        payload: {
          'id': existing.id,
          'user_id': userId,
          'habit_id': habit.id,
          'log_date': dateKey,
          'completed_count': 0,
          'is_completed': false,
          'logged_at': existing.loggedAt,
          'updated_at': nowIso,
          'deleted_at': nowIso,
        },
      );
    });

    await _rescheduleReminders(habit, weekStartDay: weekStartDay);
    _notifySync();
  }

  Future<void> setArchived(String habitId, bool archived) async {
    final nowIso = _nowIso();
    LocalHabit? updated;
    await db.transaction(() async {
      final existing = await (db.select(db.localHabits)
            ..where((t) => t.id.equals(habitId) & t.userId.equals(userId)))
          .getSingleOrNull();
      if (existing == null) return;
      final archivedAt = archived ? nowIso : null;
      await (db.update(db.localHabits)..where((t) => t.id.equals(habitId)))
          .write(
        LocalHabitsCompanion(
          archivedAt: Value(archivedAt),
          updatedAt: Value(nowIso),
          version: Value(existing.version + 1),
        ),
      );
      await db.enqueueMutation(
        entityType: 'habits',
        entityId: habitId,
        operation: 'upsert',
        baseVersion: existing.version,
        payload: {
          'id': habitId,
          'user_id': userId,
          'name': existing.name,
          'schedule_type': existing.scheduleType,
          'scheduled_weekdays': existing.scheduledWeekdaysJson == null
              ? null
              : jsonDecode(existing.scheduledWeekdaysJson!),
          'weekly_target_count': existing.weeklyTargetCount,
          'daily_target_count': existing.dailyTargetCount,
          'archived_at': archivedAt,
          'updated_at': nowIso,
          'deleted_at': existing.deletedAt,
        },
      );
      updated = await (db.select(db.localHabits)
            ..where((t) => t.id.equals(habitId)))
          .getSingleOrNull();
    });

    if (updated != null) {
      if (archived) {
        await _cancelHabitReminders(habitId);
      } else {
        await _rescheduleReminders(updated!);
      }
    }
    _notifySync();
  }

  Future<void> softDeleteHabit(String habitId) async {
    final nowIso = _nowIso();
    await db.transaction(() async {
      final existing = await (db.select(db.localHabits)
            ..where((t) => t.id.equals(habitId) & t.userId.equals(userId)))
          .getSingleOrNull();
      if (existing == null) return;
      await (db.update(db.localHabits)..where((t) => t.id.equals(habitId)))
          .write(
        LocalHabitsCompanion(
          deletedAt: Value(nowIso),
          updatedAt: Value(nowIso),
          version: Value(existing.version + 1),
        ),
      );
      await db.enqueueMutation(
        entityType: 'habits',
        entityId: habitId,
        operation: 'soft_delete',
        baseVersion: existing.version,
        payload: {
          'id': habitId,
          'user_id': userId,
          'name': existing.name,
          'schedule_type': existing.scheduleType,
          'updated_at': nowIso,
          'deleted_at': nowIso,
        },
      );
    });
    await _cancelHabitReminders(habitId);
    _notifySync();
  }

  int _reminderNotificationId(String habitId, int dayOffset) {
    final base = (habitId.hashCode & 0x00FFFFFF) % 50000;
    return 100000 + base * 10 + dayOffset;
  }

  Future<void> _cancelHabitReminders(String habitId) async {
    final notifs = notifications;
    if (notifs == null) return;
    for (var i = 0; i < 7; i++) {
      await notifs.cancel(_reminderNotificationId(habitId, i));
    }
  }

  /// Schedules next 7 days of local reminders, suppressing remaining days of the
  /// current week once a `weekly_target` habit hits its target.
  Future<void> _rescheduleReminders(
    LocalHabit habit, {
    int weekStartDay = 1,
  }) async {
    final notifs = notifications;
    if (notifs == null) return;
    await _cancelHabitReminders(habit.id);
    if (!habit.reminderEnabled ||
        habit.reminderTime == null ||
        habit.archivedAt != null ||
        habit.deletedAt != null) {
      return;
    }

    final parts = habit.reminderTime!.split(':');
    if (parts.length < 2) return;
    final hour = int.tryParse(parts[0]) ?? 9;
    final minute = int.tryParse(parts[1]) ?? 0;

    final now = DateTime.now();
    final todayKey = localDateKey(now);
    final logs = await (db.select(db.localHabitLogs)
          ..where((t) => t.habitId.equals(habit.id) & t.deletedAt.isNull()))
        .get();
    final stats = computeHabitStats(
      habit: habit,
      habitLogs: logs,
      todayKey: todayKey,
      weekStartDay: weekStartDay,
    );
    final thisWeekStart = startOfWeek(parseLocalDate(todayKey), weekStartDay);
    final weekdays = parseScheduledWeekdays(habit);

    for (var offset = 0; offset < 7; offset++) {
      final candidate = DateTime(now.year, now.month, now.day + offset, hour, minute);
      if (!candidate.isAfter(now)) continue;

      if (habit.scheduleType == 'weekdays' &&
          !weekdays.contains(candidate.weekday)) {
        continue;
      }
      if (habit.scheduleType == 'weekly_target') {
        final candWeek = startOfWeek(parseLocalDate(localDateKey(candidate)), weekStartDay);
        if (candWeek.isAtSameMomentAs(thisWeekStart) &&
            stats.weeklyCompletedCount >= (habit.weeklyTargetCount ?? 1)) {
          continue; // Target met for this week — don't nag.
        }
      }

      await notifs.scheduleHabitReminder(
        notificationId: _reminderNotificationId(habit.id, offset),
        triggerAtUtc: candidate.toUtc(),
        habitName: habit.name,
      );
    }
  }
}
