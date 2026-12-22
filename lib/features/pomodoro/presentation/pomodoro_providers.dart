import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/services/monotonic_clock.dart';
import '../../auth/data/auth_repository.dart';
import '../../budget/presentation/budget_providers.dart';
import '../../habits/domain/habit_streak_calculator.dart';
import '../data/pomodoro_repository.dart';
import '../domain/pomodoro_engine.dart';

final monotonicClockProvider = Provider<MonotonicClock>(
  (ref) => SystemMonotonicClock(),
);

final pomodoroConfigProvider = Provider<PomodoroConfig>((ref) {
  final profile = ref.watch(userProfileProvider).asData?.value;
  return PomodoroConfig.fromProfile(profile);
});

final pomodoroRepositoryProvider = Provider<PomodoroRepository?>((ref) {
  final db = ref.watch(appDatabaseProvider).asData?.value;
  final user = ref.watch(currentUserProvider);
  if (db == null || user == null) return null;
  return PomodoroRepository(
    db: db,
    userId: user.id,
    clock: ref.watch(monotonicClockProvider),
    syncEngine: ref.watch(syncEngineProvider),
    notifications: ref.watch(notificationServiceProvider),
  );
});

final activePomodoroStateProvider = StreamProvider<ActivePomodoroState?>((ref) {
  final repo = ref.watch(pomodoroRepositoryProvider);
  if (repo == null) return Stream.value(null);
  return repo.watchActiveState();
});

final todayFocusStatsProvider =
    StreamProvider<({int minutes, int sessions})>((ref) {
  final repo = ref.watch(pomodoroRepositoryProvider);
  if (repo == null) return Stream.value((minutes: 0, sessions: 0));
  return repo.watchTodayFocusStats(localDateKey(DateTime.now()));
});

final recentPomodoroSessionsProvider =
    StreamProvider<List<LocalPomodoroSession>>((ref) {
  final repo = ref.watch(pomodoroRepositoryProvider);
  if (repo == null) return Stream.value(const []);
  return repo.watchRecentSessions();
});
