import 'package:academate/core/database/app_database.dart';
import 'package:academate/features/auth/data/auth_repository.dart';
import 'package:academate/features/budget/data/budget_repository.dart';
import 'package:academate/features/budget/presentation/budget_providers.dart';
import 'package:academate/features/budget/presentation/budget_screen.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('BudgetScreen validates empty/zero amount and adds expense live', (tester) async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    final repo = BudgetRepository(db: db, userId: 'u-widget');
    await repo.seedLocalDefaultsIfEmpty();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          currentUserProvider.overrideWithValue(
            const AuthUserSummary(
              id: 'u-widget',
              email: 'test@example.com',
              displayName: 'Alex',
            ),
          ),
          appDatabaseProvider.overrideWith((ref) async => db),
          budgetRepositoryProvider.overrideWithValue(repo),
        ],
        child: const MaterialApp(home: BudgetScreen()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Net Spent'), findsOneWidget);
    expect(find.text('Transactions (0)'), findsOneWidget);

    await tester.tap(find.text('Transaction'));
    await tester.pumpAndSettle();

    // Validate 0 / empty amount rejected
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Amount (PHP)'),
      '0',
    );
    await tester.ensureVisible(find.text('Save Transaction'));
    await tester.tap(find.text('Save Transaction'));
    await tester.pump();
    expect(find.text('Enter a valid positive amount.'), findsOneWidget);

    // Enter valid expense
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Amount (PHP)'),
      '125.50',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Title / Merchant'),
      'Coffee',
    );
    await tester.ensureVisible(find.text('Save Transaction'));
    await tester.tap(find.text('Save Transaction'));
    await tester.pumpAndSettle();

    expect(find.text('Coffee'), findsOneWidget);
    expect(find.text('Transactions (1)'), findsOneWidget);
    expect(find.textContaining('₱125.50'), findsWidgets);

    // Unmount widget tree and flush Drift's zero-duration stream cleanup timer.
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 1));
    await tester.runAsync(() => db.close());
  });
}
