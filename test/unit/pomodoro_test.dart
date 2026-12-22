import 'package:academate/core/database/app_database.dart';
import 'package:academate/core/services/monotonic_clock.dart';
import 'package:academate/features/pomodoro/data/pomodoro_repository.dart';
import 'package:academate/features/pomodoro/domain/pomodoro_engine.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  late FakeMonotonicClock clock;
  late PomodoroRepository repo;
  const config = PomodoroConfig(
    focusSec: 1500, // 25m
    shortBreakSec: 300,
    longBreakSec: 900,
    sessionsBeforeLongBreak: 4,
  );

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    clock = FakeMonotonicClock(
      initialUtc: DateTime.utc(2026, 12, 22, 10, 0),
      initialMonotonicMs: 50000,
    );
    repo = PomodoroRepository(db: db, userId: 'u1', clock: clock);
  });

  tearDown(() async {
    await db.close();
  });

  test('pause and resume accumulate elapsed seconds accurately', () async {
    await repo.startSession(sessionType: 'focus', plannedDurationSec: 1500);
    clock.advance(const Duration(minutes: 10));

    final paused = await repo.pauseSession();
    expect(paused?.status, 'paused');
    expect(paused?.accumulatedElapsedSec, 600);

    // Waiting while paused should not add elapsed time.
    clock.advance(const Duration(minutes: 30));
    final stillPaused = await repo.getActiveState();
    final elapsedPaused = computeElapsedSec(
      stillPaused!,
      nowMonotonicMs: await clock.elapsedRealtimeMs(),
      nowUtc: clock.nowUtc(),
    );
    expect(elapsedPaused, 600);

    await repo.resumeSession();
    clock.advance(const Duration(minutes: 5));
    final resumed = await repo.getActiveState();
    final elapsedResumed = computeElapsedSec(
      resumed!,
      nowMonotonicMs: await clock.elapsedRealtimeMs(),
      nowUtc: clock.nowUtc(),
    );
    expect(elapsedResumed, 900);
  });

  test('manual phone wall-clock shifts do not distort active monotonic countdown', () async {
    await repo.startSession(sessionType: 'focus', plannedDurationSec: 1500);
    clock.advance(const Duration(minutes: 5));
    // User changes system clock ahead by 5 hours and back by 2 hours.
    clock.shiftWallClock(const Duration(hours: 5));
    clock.shiftWallClock(const Duration(hours: -2));

    final active = await repo.getActiveState();
    final remaining = computeRemainingSec(
      active!,
      nowMonotonicMs: await clock.elapsedRealtimeMs(),
      nowUtc: clock.nowUtc(),
    );
    expect(remaining, 1200); // Exactly 20m left, immune to clock change!
  });

  test('device reboot falls back to clamped UTC delta', () async {
    await repo.startSession(sessionType: 'focus', plannedDurationSec: 1500);
    clock.simulateReboot(offlineDuration: const Duration(minutes: 12));

    final active = await repo.getActiveState();
    final elapsed = computeElapsedSec(
      active!,
      nowMonotonicMs: await clock.elapsedRealtimeMs(),
      nowUtc: clock.nowUtc(),
    );
    expect(elapsed, 720); // 12m
  });

  test('hydrateAndCheckCompletion logs session exactly once (no duplicates)', () async {
    await repo.startSession(
      sessionType: 'focus',
      plannedDurationSec: 1500,
      subject: 'Calculus',
    );
    clock.advance(const Duration(minutes: 26));

    final first = await repo.hydrateAndCheckCompletion(config);
    final second = await repo.hydrateAndCheckCompletion(config);
    expect(first.finalized, isTrue);
    expect(first.nextType, 'short_break');
    expect(second.finalized, isFalse);

    final sessions = await db.select(db.localPomodoroSessions).get();
    expect(sessions.length, 1);
    expect(sessions.single.subject, 'Calculus');
    expect(sessions.single.status, 'completed');
  });

  test('skip logs focus session only when elapsed >= 60s', () async {
    await repo.startSession(sessionType: 'focus', plannedDurationSec: 1500);
    clock.advance(const Duration(seconds: 20));
    await repo.skipSession(config);
    expect(await db.select(db.localPomodoroSessions).get(), isEmpty);

    await repo.startSession(sessionType: 'focus', plannedDurationSec: 1500);
    clock.advance(const Duration(seconds: 90));
    await repo.skipSession(config);
    final rows = await db.select(db.localPomodoroSessions).get();
    expect(rows.length, 1);
    expect(rows.single.status, 'skipped');
    expect(rows.single.actualDurationSec, 90);
  });
}
