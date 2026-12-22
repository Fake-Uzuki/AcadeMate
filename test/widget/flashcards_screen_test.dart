import 'package:academate/core/database/app_database.dart';
import 'package:academate/features/auth/data/auth_repository.dart';
import 'package:academate/features/flashcards/data/flashcards_repository.dart';
import 'package:academate/features/flashcards/presentation/decks_tab.dart';
import 'package:academate/features/flashcards/presentation/flashcards_providers.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('DecksTab creates deck + card, reviews card Good, drops due count to 0', (tester) async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    final repo = FlashcardsRepository(db: db, userId: 'u-fc');
    final deckId = await repo.saveDeck(title: 'History Deck');
    await repo.saveCard(
      deckId: deckId,
      frontText: 'First President?',
      backText: 'Emilio Aguinaldo',
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          currentUserProvider.overrideWithValue(
            const AuthUserSummary(
              id: 'u-fc',
              email: 'test@example.com',
              displayName: 'Alex',
            ),
          ),
          appDatabaseProvider.overrideWith((ref) async => db),
          flashcardsRepositoryProvider.overrideWithValue(repo),
        ],
        child: const MaterialApp(home: Scaffold(body: DecksTab())),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('History Deck'), findsOneWidget);
    expect(find.text('1 cards · 1 due'), findsOneWidget);

    await tester.tap(find.text('Study'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();

    expect(find.text('First President?'), findsOneWidget);
    await tester.tap(find.text('Show Answer'));
    await tester.pumpAndSettle();

    expect(find.text('Emilio Aguinaldo'), findsOneWidget);
    await tester.tap(find.text('Good'));
    await tester.pumpAndSettle();

    expect(find.text('Session complete!'), findsOneWidget);
    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();

    expect(find.text('1 cards · 0 due'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 1));
    await tester.runAsync(() => db.close());
  });
}
