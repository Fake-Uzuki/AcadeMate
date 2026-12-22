import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../auth/data/auth_repository.dart';
import '../../budget/presentation/budget_providers.dart';
import '../data/habit_repository.dart';
import '../domain/habit_streak_calculator.dart';

final habitRepositoryProvider = Provider<HabitRepository?>((ref) {
  final db = ref.watch(appDatabaseProvider).asData?.value;
  final user = ref.watch(currentUserProvider);
  if (db == null || user == null) return null;
  return HabitRepository(
    db: db,
    userId: user.id,
    syncEngine: ref.watch(syncEngineProvider),
    notifications: ref.watch(notificationServiceProvider),
  );
});

final weekStartDayProvider = Provider<int>((ref) {
  return ref.watch(userProfileProvider).asData?.value?.weekStartDay ?? 1;
});

final allHabitsProvider = StreamProvider<List<LocalHabit>>((ref) {
  final repo = ref.watch(habitRepositoryProvider);
  if (repo == null) return Stream.value(const []);
  return repo.watchHabits(includeArchived: true);
});

final allHabitLogsProvider = StreamProvider<List<LocalHabitLog>>((ref) {
  final repo = ref.watch(habitRepositoryProvider);
  if (repo == null) return Stream.value(const []);
  return repo.watchAllLogs();
});

final dashboardHabitSummaryProvider = Provider<DashboardHabitSummary>((ref) {
  final habits = ref.watch(allHabitsProvider).asData?.value ?? const [];
  final logs = ref.watch(allHabitLogsProvider).asData?.value ?? const [];
  final weekStart = ref.watch(weekStartDayProvider);
  return computeDashboardSummary(
    habits: habits,
    logs: logs,
    todayKey: localDateKey(DateTime.now()),
    weekStartDay: weekStart,
  );
});
