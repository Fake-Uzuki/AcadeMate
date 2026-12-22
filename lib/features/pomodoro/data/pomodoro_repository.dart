import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/sync_engine.dart';
import '../../../core/services/monotonic_clock.dart';
import '../../../core/services/notification_service.dart';
import '../../habits/domain/habit_streak_calculator.dart';
import '../domain/pomodoro_engine.dart';

class PomodoroRepository {
  PomodoroRepository({
    required this.db,
    required this.userId,
    required this.clock,
    this.syncEngine,
    this.notifications,
  });

  final AppDatabase db;
  final String userId;
  final MonotonicClock clock;
  final SyncEngine? syncEngine;
  final NotificationService? notifications;
  static const Uuid _uuid = Uuid();

  void _notifySync() => syncEngine?.scheduleSync();

  Stream<ActivePomodoroState?> watchActiveState() {
    return (db.select(db.activePomodoroStates)..where((t) => t.id.equals(1)))
        .watchSingleOrNull();
  }

  Future<ActivePomodoroState?> getActiveState() {
    return (db.select(db.activePomodoroStates)..where((t) => t.id.equals(1)))
        .getSingleOrNull();
  }

  Stream<List<LocalPomodoroSession>> watchRecentSessions({int limit = 25}) {
    return (db.select(db.localPomodoroSessions)
          ..where((t) => t.userId.equals(userId) & t.deletedAt.isNull())
          ..orderBy([(t) => OrderingTerm.desc(t.endedAt)])
          ..limit(limit))
        .watch();
  }

  Stream<({int minutes, int sessions})> watchTodayFocusStats(String localDate) {
    return (db.select(db.localPomodoroSessions)
          ..where(
            (t) =>
                t.userId.equals(userId) &
                t.deletedAt.isNull() &
                t.sessionType.equals('focus') &
                t.localDate.equals(localDate),
          ))
        .watch()
        .map((rows) {
      var totalSec = 0;
      var completedCount = 0;
      for (final r in rows) {
        if (r.status == 'completed' || r.status == 'skipped') {
          totalSec += r.actualDurationSec;
        }
        if (r.status == 'completed') completedCount++;
      }
      return (minutes: totalSec ~/ 60, sessions: completedCount);
    });
  }

  Future<ActivePomodoroState> startSession({
    required String sessionType,
    required int plannedDurationSec,
    int completedFocusCycles = 0,
    String? subject,
    String? noteId,
    String? deckId,
  }) async {
    final nowUtc = clock.nowUtc();
    final nowMono = await clock.elapsedRealtimeMs();
    final clientSessionId = _uuid.v7();

    final state = ActivePomodoroState(
      id: 1,
      clientSessionId: clientSessionId,
      sessionType: sessionType,
      status: 'running',
      plannedDurationSec: plannedDurationSec,
      accumulatedElapsedSec: 0,
      completedFocusCycles: completedFocusCycles,
      sessionStartedUtc: nowUtc.toIso8601String(),
      segmentStartedUtc: nowUtc.toIso8601String(),
      segmentStartedMonotonicMs: nowMono,
      subject: (subject?.trim().isEmpty ?? true) ? null : subject!.trim(),
      noteId: noteId,
      deckId: deckId,
    );

    await db.into(db.activePomodoroStates).insertOnConflictUpdate(
          ActivePomodoroStatesCompanion.insert(
            id: const Value(1),
            clientSessionId: state.clientSessionId,
            sessionType: state.sessionType,
            status: state.status,
            plannedDurationSec: state.plannedDurationSec,
            accumulatedElapsedSec: const Value(0),
            completedFocusCycles: Value(completedFocusCycles),
            sessionStartedUtc: state.sessionStartedUtc,
            segmentStartedUtc: Value(state.segmentStartedUtc),
            segmentStartedMonotonicMs: Value(state.segmentStartedMonotonicMs),
            subject: Value(state.subject),
            noteId: Value(state.noteId),
            deckId: Value(state.deckId),
          ),
        );

    await notifications?.schedulePomodoroCompletion(
      triggerAtUtc: nowUtc.add(Duration(seconds: plannedDurationSec)),
      title: '${sessionTypeLabel(sessionType)} complete!',
      body: sessionType == 'focus'
          ? 'Great focus session. Time for a break.'
          : 'Break finished. Ready to focus again?',
    );
    return state;
  }

  Future<ActivePomodoroState?> pauseSession() async {
    final current = await getActiveState();
    if (current == null || current.status != 'running') return current;

    final nowUtc = clock.nowUtc();
    final nowMono = await clock.elapsedRealtimeMs();
    final elapsed = computeElapsedSec(
      current,
      nowMonotonicMs: nowMono,
      nowUtc: nowUtc,
    ).clamp(0, current.plannedDurationSec);

    await (db.update(db.activePomodoroStates)..where((t) => t.id.equals(1)))
        .write(
      ActivePomodoroStatesCompanion(
        status: const Value('paused'),
        accumulatedElapsedSec: Value(elapsed),
        segmentStartedUtc: const Value(null),
        segmentStartedMonotonicMs: const Value(null),
      ),
    );
    await notifications?.cancelPomodoroCompletion();
    return getActiveState();
  }

  Future<ActivePomodoroState?> resumeSession() async {
    final current = await getActiveState();
    if (current == null || current.status != 'paused') return current;

    final nowUtc = clock.nowUtc();
    final nowMono = await clock.elapsedRealtimeMs();
    final remaining =
        (current.plannedDurationSec - current.accumulatedElapsedSec)
            .clamp(1, current.plannedDurationSec);

    await (db.update(db.activePomodoroStates)..where((t) => t.id.equals(1)))
        .write(
      ActivePomodoroStatesCompanion(
        status: const Value('running'),
        segmentStartedUtc: Value(nowUtc.toIso8601String()),
        segmentStartedMonotonicMs: Value(nowMono),
      ),
    );
    await notifications?.schedulePomodoroCompletion(
      triggerAtUtc: nowUtc.add(Duration(seconds: remaining)),
      title: '${sessionTypeLabel(current.sessionType)} complete!',
      body: current.sessionType == 'focus'
          ? 'Great focus session. Time for a break.'
          : 'Break finished. Ready to focus again?',
    );
    return getActiveState();
  }

  Future<({String nextType, int nextCompletedCycles})?> skipSession(
    PomodoroConfig config,
  ) async {
    final current = await getActiveState();
    if (current == null) return null;

    final nowUtc = clock.nowUtc();
    final nowMono = await clock.elapsedRealtimeMs();
    final elapsed = computeElapsedSec(
      current,
      nowMonotonicMs: nowMono,
      nowUtc: nowUtc,
    ).clamp(0, current.plannedDurationSec);

    await notifications?.cancelPomodoroCompletion();
    if (current.sessionType == 'focus' && elapsed >= 60) {
      await _finalizeAtomically(
        state: current,
        status: 'skipped',
        actualDurationSec: elapsed,
        endedUtc: nowUtc,
      );
    } else {
      await (db.delete(db.activePomodoroStates)..where((t) => t.id.equals(1))).go();
    }

    return nextSessionAfter(
      currentType: current.sessionType,
      completedFocusCycles: current.completedFocusCycles,
      sessionsBeforeLongBreak: config.sessionsBeforeLongBreak,
      focusCompleted: false,
    );
  }

  Future<void> cancelSession({bool logIfOverMinute = false}) async {
    final current = await getActiveState();
    if (current == null) return;

    final nowUtc = clock.nowUtc();
    final nowMono = await clock.elapsedRealtimeMs();
    final elapsed = computeElapsedSec(
      current,
      nowMonotonicMs: nowMono,
      nowUtc: nowUtc,
    ).clamp(0, current.plannedDurationSec);

    await notifications?.cancelPomodoroCompletion();
    if (logIfOverMinute && current.sessionType == 'focus' && elapsed >= 60) {
      await _finalizeAtomically(
        state: current,
        status: 'cancelled',
        actualDurationSec: elapsed,
        endedUtc: nowUtc,
      );
    } else {
      await (db.delete(db.activePomodoroStates)..where((t) => t.id.equals(1))).go();
    }
  }

  /// Checks active timer on startup, resume, or tick. If complete, logs exactly
  /// once using `UNIQUE(user_id, client_session_id)` and clears active state
  /// in a single transaction.
  Future<({bool finalized, String? nextType, int nextCompletedCycles})>
      hydrateAndCheckCompletion(PomodoroConfig config) async {
    final current = await getActiveState();
    if (current == null || current.status != 'running') {
      return (finalized: false, nextType: null, nextCompletedCycles: 0);
    }

    final nowUtc = clock.nowUtc();
    final nowMono = await clock.elapsedRealtimeMs();
    final elapsed = computeElapsedSec(
      current,
      nowMonotonicMs: nowMono,
      nowUtc: nowUtc,
    );

    if (elapsed < current.plannedDurationSec) {
      return (
        finalized: false,
        nextType: null,
        nextCompletedCycles: current.completedFocusCycles,
      );
    }

    await notifications?.cancelPomodoroCompletion();
    final inserted = await _finalizeAtomically(
      state: current,
      status: 'completed',
      actualDurationSec: current.plannedDurationSec,
      endedUtc: nowUtc,
    );

    final next = nextSessionAfter(
      currentType: current.sessionType,
      completedFocusCycles: current.completedFocusCycles,
      sessionsBeforeLongBreak: config.sessionsBeforeLongBreak,
      focusCompleted: inserted && current.sessionType == 'focus',
    );
    return (
      finalized: inserted,
      nextType: next.nextType,
      nextCompletedCycles: next.nextCompletedCycles,
    );
  }

  Future<bool> _finalizeAtomically({
    required ActivePomodoroState state,
    required String status,
    required int actualDurationSec,
    required DateTime endedUtc,
  }) async {
    var inserted = false;
    final endedIso = endedUtc.toIso8601String();
    final localNow = endedUtc.toLocal();
    final localDate = localDateKey(localNow);
    final tzName = localNow.timeZoneName;

    await db.transaction(() async {
      // Check unique (user_id, client_session_id) before insert so outbox only
      // receives a single log entry per timer session.
      final dup = await (db.select(db.localPomodoroSessions)
            ..where(
              (t) =>
                  t.userId.equals(userId) &
                  t.clientSessionId.equals(state.clientSessionId),
            ))
          .getSingleOrNull();

      if (dup == null) {
        final sessionId = _uuid.v7();
        final startedAt = state.sessionStartedUtc;
        final safeEnded =
            endedUtc.isBefore(DateTime.parse(startedAt)) ? startedAt : endedIso;

        await db.into(db.localPomodoroSessions).insert(
              LocalPomodoroSessionsCompanion.insert(
                id: sessionId,
                userId: userId,
                clientSessionId: state.clientSessionId,
                sessionType: state.sessionType,
                status: status,
                subject: Value(state.subject),
                noteId: Value(state.noteId),
                deckId: Value(state.deckId),
                plannedDurationSec: state.plannedDurationSec,
                actualDurationSec: actualDurationSec,
                startedAt: startedAt,
                endedAt: safeEnded,
                localDate: localDate,
                timezone: tzName,
                createdAt: safeEnded,
              ),
              mode: InsertMode.insertOrIgnore,
            );

        await db.enqueueMutation(
          entityType: 'pomodoro_sessions',
          entityId: sessionId,
          operation: 'upsert',
          baseVersion: 0,
          isNewLocalRecord: true,
          payload: {
            'id': sessionId,
            'user_id': userId,
            'client_session_id': state.clientSessionId,
            'session_type': state.sessionType,
            'status': status,
            'subject': state.subject,
            'note_id': state.noteId,
            'deck_id': state.deckId,
            'planned_duration_sec': state.plannedDurationSec,
            'actual_duration_sec': actualDurationSec,
            'started_at': startedAt,
            'ended_at': safeEnded,
            'local_date': localDate,
            'timezone': tzName,
            'created_at': safeEnded,
          },
        );
        inserted = true;
      }

      await (db.delete(db.activePomodoroStates)..where((t) => t.id.equals(1)))
          .go();
    });

    if (inserted) _notifySync();
    return inserted;
  }

  Future<void> saveConfigToProfile(PomodoroConfig config) async {
    final nowIso = clock.nowUtc().toIso8601String();
    await db.transaction(() async {
      final existing = await (db.select(db.localProfiles)
            ..where((t) => t.id.equals(userId)))
          .getSingleOrNull();
      final baseVersion = existing?.version ?? 0;
      final createdAt = existing?.createdAt ?? nowIso;

      await db.into(db.localProfiles).insertOnConflictUpdate(
            LocalProfilesCompanion.insert(
              id: userId,
              displayName: Value(existing?.displayName ?? 'Student'),
              avatarUrl: Value(existing?.avatarUrl),
              timezone: Value(existing?.timezone ?? 'UTC'),
              weekStartDay: Value(existing?.weekStartDay ?? 1),
              currencyCode: Value(existing?.currencyCode ?? 'PHP'),
              currencyMinorUnit: Value(existing?.currencyMinorUnit ?? 2),
              pomodoroFocusSec: Value(config.focusSec.clamp(300, 7200)),
              pomodoroShortBreakSec:
                  Value(config.shortBreakSec.clamp(60, 1800)),
              pomodoroLongBreakSec:
                  Value(config.longBreakSec.clamp(300, 3600)),
              pomodoroSessionsBeforeLongBreak:
                  Value(config.sessionsBeforeLongBreak.clamp(2, 8)),
              pomodoroAutoStartBreaks: Value(config.autoStartBreaks),
              pomodoroAutoStartFocus: Value(config.autoStartFocus),
              version: Value(baseVersion + 1),
              createdAt: createdAt,
              updatedAt: nowIso,
            ),
          );

      await db.enqueueMutation(
        entityType: 'profiles',
        entityId: userId,
        operation: 'upsert',
        baseVersion: baseVersion,
        isNewLocalRecord: existing == null,
        payload: {
          'id': userId,
          'pomodoro_focus_sec': config.focusSec.clamp(300, 7200),
          'pomodoro_short_break_sec': config.shortBreakSec.clamp(60, 1800),
          'pomodoro_long_break_sec': config.longBreakSec.clamp(300, 3600),
          'pomodoro_sessions_before_long_break':
              config.sessionsBeforeLongBreak.clamp(2, 8),
          'pomodoro_auto_start_breaks': config.autoStartBreaks,
          'pomodoro_auto_start_focus': config.autoStartFocus,
          'updated_at': nowIso,
        },
      );
    });
    _notifySync();
  }
}
