import 'package:academate/core/database/app_database.dart';
import 'package:academate/features/auth/data/auth_repository.dart';
import 'package:academate/features/flashcards/data/flashcards_repository.dart';
import 'package:academate/features/flashcards/presentation/flashcards_providers.dart';
import 'package:academate/features/study_notes/data/study_notes_repository.dart';
import 'package:academate/features/study_notes/domain/ai_models.dart';
import 'package:academate/features/study_notes/presentation/ai_preview_screen.dart';
import 'package:academate/features/study_notes/presentation/study_notes_providers.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('AiPreviewScreen lets user edit summary and uncheck cards before saving', (tester) async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    final notesRepo = StudyNotesRepository(db: db, userId: 'u-ai');
    final fcRepo = FlashcardsRepository(db: db, userId: 'u-ai');
    final noteId = await notesRepo.saveNote(
      title: 'Raw Lecture',
      sourceType: 'text',
      rawContent: 'Photosynthesis converts sunlight into chemical energy in plants.',
    );

    final preview = AiStudyAidPreview(
      modelUsed: 'gemini-2.5-flash',
      promptTokens: 200,
      completionTokens: 150,
      estimatedCostUsd: 0.00012,
      remainingRequests: 19,
      summary: AiSummaryDraft(
        title: 'Original AI Title',
        detectedLanguage: 'en',
        summaryMarkdown: 'Plants convert sunlight into chemical energy via photosynthesis.',
        keyConcepts: const [
          AiKeyConcept(term: 'Chlorophyll', definition: 'Light-absorbing pigment.'),
        ],
        takeaways: const ['Sunlight drives glucose synthesis.'],
        lengthPreset: 'short',
      ),
      suggestedDeckTitle: 'Bio AI Deck',
      flashcards: [
        AiFlashcardDraft(front: 'Keep Card', back: 'Yes'),
        AiFlashcardDraft(front: 'Drop Card', back: 'No'),
      ],
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          currentUserProvider.overrideWithValue(
            const AuthUserSummary(
              id: 'u-ai',
              email: 'test@example.com',
              displayName: 'Alex',
            ),
          ),
          appDatabaseProvider.overrideWith((ref) async => db),
          studyNotesRepositoryProvider.overrideWithValue(notesRepo),
          flashcardsRepositoryProvider.overrideWithValue(fcRepo),
        ],
        child: MaterialApp(
          home: AiPreviewScreen(
            noteId: noteId,
            preview: preview,
            outputLanguage: 'en',
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    // Edit summary title
    await tester.enterText(
      find.widgetWithText(TextField, 'Summary Title'),
      'Edited Summary Title',
    );

    // Switch to Cards tab and uncheck the second card
    await tester.tap(find.text('Cards (2)'));
    await tester.pumpAndSettle();
    expect(find.text('Keep Card'), findsOneWidget);
    expect(find.text('Drop Card'), findsOneWidget);
    await tester.tap(find.text('Drop Card'));
    await tester.pumpAndSettle();
    expect(find.text('Cards (1)'), findsOneWidget);

    // Save selected items
    await tester.tap(find.text('Save Selected'));
    await tester.pump();
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 200)));

    final summaries = await tester.runAsync(
      () => notesRepo.watchSummariesForNote(noteId).first,
    );
    expect(summaries!.length, 1);
    expect(summaries.single.title, 'Edited Summary Title');
    expect(summaries.single.isEdited, isTrue);

    final cards = await tester.runAsync(() => fcRepo.watchAllCards().first);
    expect(cards!.length, 1);
    expect(cards.single.frontText, 'Keep Card');

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 1));
    await tester.runAsync(() => db.close());
  });
}
