import 'package:academate/core/database/app_database.dart';
import 'package:academate/features/auth/data/auth_repository.dart';
import 'package:academate/features/habits/data/habit_repository.dart';
import 'package:academate/features/habits/presentation/habit_providers.dart';
import 'package:academate/features/habits/presentation/habits_screen.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('HabitsScreen creates habit, checks in, and undoes cleanly', (tester) async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    final repo = HabitRepository(db: db, userId: 'u-habit');

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          currentUserProvider.overrideWithValue(
            const AuthUserSummary(
              id: 'u-habit',
              email: 'test@example.com',
              displayName: 'Alex',
            ),
          ),
          appDatabaseProvider.overrideWith((ref) async => db),
          habitRepositoryProvider.overrideWithValue(repo),
        ],
        child: const MaterialApp(home: HabitsScreen()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('0 / 0 (0%)'), findsOneWidget);

    await tester.tap(find.text('Habit'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Habit Name'),
      'Read Notes',
    );
    await tester.ensureVisible(find.text('Create Habit'));
    await tester.tap(find.text('Create Habit'));
    await tester.pumpAndSettle();

    expect(find.text('Read Notes'), findsOneWidget);
    expect(find.text('0 / 1 (0%)'), findsOneWidget);

    await tester.tap(find.byTooltip('Check in'));
    await tester.pumpAndSettle();
    expect(find.text('1 / 1 (100%)'), findsOneWidget);

    await tester.tap(find.byTooltip('Undo check-in'));
    await tester.pumpAndSettle();
    expect(find.text('0 / 1 (0%)'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 1));
    await tester.runAsync(() => db.close());
  });
}
