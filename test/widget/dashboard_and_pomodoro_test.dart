import 'package:academate/core/database/app_database.dart';
import 'package:academate/core/services/monotonic_clock.dart';
import 'package:academate/features/auth/data/auth_repository.dart';
import 'package:academate/features/dashboard/presentation/home_dashboard_screen.dart';
import 'package:academate/features/pomodoro/data/pomodoro_repository.dart';
import 'package:academate/features/pomodoro/presentation/pomodoro_providers.dart';
import 'package:academate/features/pomodoro/presentation/pomodoro_screen.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('HomeDashboardScreen shows all 4 daily metric cards', (tester) async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          currentUserProvider.overrideWithValue(
            const AuthUserSummary(
              id: 'u-dash',
              email: 'alex@example.com',
              displayName: 'Alex',
            ),
          ),
          appDatabaseProvider.overrideWith((ref) async => db),
        ],
        child: const MaterialApp(home: HomeDashboardScreen()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.textContaining('Alex'), findsOneWidget);
    expect(find.text("Today's Focus"), findsOneWidget);
    expect(find.text('Due Flashcards'), findsOneWidget);
    expect(find.text('Habits Today'), findsOneWidget);
    expect(find.text('Spent (Month)'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 1));
    await tester.runAsync(() => db.close());
  });

  testWidgets('PomodoroScreen supports Start -> Pause -> Resume -> Cancel', (tester) async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    final clock = FakeMonotonicClock();
    final repo = PomodoroRepository(db: db, userId: 'u-pomo', clock: clock);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          currentUserProvider.overrideWithValue(
            const AuthUserSummary(
              id: 'u-pomo',
              email: 'alex@example.com',
              displayName: 'Alex',
            ),
          ),
          appDatabaseProvider.overrideWith((ref) async => db),
          monotonicClockProvider.overrideWithValue(clock),
          pomodoroRepositoryProvider.overrideWithValue(repo),
        ],
        child: const MaterialApp(home: PomodoroScreen()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('25:00'), findsOneWidget);
    await tester.ensureVisible(find.text('Start Focus'));
    await tester.tap(find.text('Start Focus'));
    await tester.pumpAndSettle();
    expect(find.text('Pause'), findsOneWidget);

    await tester.tap(find.text('Pause'));
    await tester.pumpAndSettle();
    expect(find.text('Resume'), findsOneWidget);

    await tester.tap(find.text('Resume'));
    await tester.pumpAndSettle();
    expect(find.text('Pause'), findsOneWidget);

    await tester.ensureVisible(find.text('Cancel Session'));
    await tester.tap(find.text('Cancel Session'));
    await tester.pumpAndSettle();
    expect(find.text('Start Focus'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 1));
    await tester.runAsync(() => db.close());
  });
}
