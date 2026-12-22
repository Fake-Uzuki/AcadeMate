import 'dart:convert';

import 'package:academate/core/database/app_database.dart';
import 'package:academate/features/flashcards/data/flashcards_repository.dart';
import 'package:academate/features/flashcards/domain/quiz_grader.dart';
import 'package:academate/features/flashcards/domain/sm2_scheduler.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('SM-2 Scheduler', () {
    final now = DateTime.utc(2026, 12, 22, 12, 0);

    test('new card transitions match Again, Hard, Good, Easy spec', () {
      final initial = Sm2State.initial(nowUtc: now);

      final again = Sm2Scheduler.review(initial, Sm2Rating.again, nowUtc: now);
      expect(again.repetitions, 0);
      expect(again.lapses, 1);
      expect(again.easeFactor, 2.30);
      expect(again.learningState, 'relearning');
      expect(again.dueAt, now.add(const Duration(minutes: 10)));

      final hard = Sm2Scheduler.review(initial, Sm2Rating.hard, nowUtc: now);
      expect(hard.repetitions, 1);
      expect(hard.intervalDays, 1);
      expect(hard.easeFactor, 2.35);
      expect(hard.dueAt, now.add(const Duration(hours: 12)));

      final good = Sm2Scheduler.review(initial, Sm2Rating.good, nowUtc: now);
      expect(good.repetitions, 1);
      expect(good.intervalDays, 1);
      expect(good.easeFactor, 2.50);
      expect(good.dueAt, now.add(const Duration(days: 1)));

      final good2 = Sm2Scheduler.review(good, Sm2Rating.good, nowUtc: now);
      expect(good2.repetitions, 2);
      expect(good2.intervalDays, 6);

      final easy = Sm2Scheduler.review(initial, Sm2Rating.easy, nowUtc: now);
      expect(easy.repetitions, 1);
      expect(easy.intervalDays, 4);
      expect(easy.easeFactor, 2.65);
    });

    test('clamps ease factor between 1.30 and 4.00', () {
      var low = Sm2State.initial(nowUtc: now);
      for (var i = 0; i < 15; i++) {
        low = Sm2Scheduler.review(low, Sm2Rating.again, nowUtc: now);
      }
      expect(low.easeFactor, 1.30);

      var high = Sm2State.initial(nowUtc: now);
      for (var i = 0; i < 20; i++) {
        high = Sm2Scheduler.review(high, Sm2Rating.easy, nowUtc: now);
      }
      expect(high.easeFactor, 4.00);
    });
  });

  group('Flashcards & Quiz Repository', () {
    late AppDatabase db;
    late FlashcardsRepository repo;

    setUp(() {
      db = AppDatabase.forTesting(NativeDatabase.memory());
      repo = FlashcardsRepository(db: db, userId: 'u1');
    });

    tearDown(() async {
      await db.close();
    });

    test('duplicateDeck clones cards with fresh IDs and reset SM-2 state', () async {
      final deckId = await repo.saveDeck(title: 'Physics');
      final cardId = await repo.saveCard(
        deckId: deckId,
        frontText: 'F = ?',
        backText: 'm * a',
      );
      final card = (await repo.watchCardsInDeck(deckId).first).single;
      await repo.reviewCard(card: card, rating: Sm2Rating.easy);

      final copyDeckId = await repo.duplicateDeck(deckId);
      final copiedCards = await repo.watchCardsInDeck(copyDeckId).first;
      expect(copiedCards.length, 1);
      expect(copiedCards.single.id, isNot(cardId));
      expect(copiedCards.single.repetitions, 0);
      expect(copiedCards.single.easeFactor, 2.50);
    });

    test('reorderCards updates card order persistently', () async {
      final deckId = await repo.saveDeck(title: 'Math');
      final c1 = await repo.saveCard(deckId: deckId, frontText: '1', backText: 'A');
      final c2 = await repo.saveCard(deckId: deckId, frontText: '2', backText: 'B');

      await repo.reorderCards(deckId, [c2, c1]);
      final ordered = await repo.watchCardsInDeck(deckId).first;
      expect(ordered.map((c) => c.id).toList(), [c2, c1]);
    });

    test('gradeQuestion handles MCQ, True/False, and normalized Short Answer + override', () {
      const qMcq = LocalQuizQuestion(
        id: '1',
        userId: 'u1',
        quizId: 'qz',
        questionType: 'mcq',
        prompt: '2+2?',
        optionsJson: '["1","2","3","4"]',
        correctOptionIndex: 3,
        position: 0,
        version: 1,
        createdAt: '2026-12-22T00:00:00Z',
        updatedAt: '2026-12-22T00:00:00Z',
      );
      expect(gradeQuestion(qMcq, selectedOptionIndex: 3), isTrue);
      expect(gradeQuestion(qMcq, selectedOptionIndex: 1), isFalse);

      final qShort = LocalQuizQuestion(
        id: '2',
        userId: 'u1',
        quizId: 'qz',
        questionType: 'short_answer',
        prompt: 'Powerhouse of the cell?',
        acceptedAnswersJson: jsonEncode(['Mitochondria', 'mitochondrion']),
        position: 1,
        version: 1,
        createdAt: '2026-12-22T00:00:00Z',
        updatedAt: '2026-12-22T00:00:00Z',
      );
      expect(gradeQuestion(qShort, answerText: '  mitochondria! '), isTrue);
      expect(gradeQuestion(qShort, answerText: 'nucleus'), isFalse);
      expect(
        gradeQuestion(qShort, answerText: 'mito', manualOverrideCorrect: true),
        isTrue,
      );
    });

    test('recordQuizAttempt persists attempt and returns missed question IDs', () async {
      final quizId = await repo.saveQuiz(title: 'Bio Quiz');
      final q1 = await repo.saveQuestion(
        quizId: quizId,
        questionType: 'true_false',
        prompt: 'DNA is double stranded',
        correctOptionIndex: 0,
      );
      final q2 = await repo.saveQuestion(
        quizId: quizId,
        questionType: 'true_false',
        prompt: 'RNA uses thymine',
        correctOptionIndex: 1,
      );

      final attemptId = await repo.recordQuizAttempt(
        quizId: quizId,
        startedAtUtc: DateTime.utc(2026, 12, 22, 10, 0),
        completedAtUtc: DateTime.utc(2026, 12, 22, 10, 2),
        answers: [
          QuizAnswerSubmission(questionId: q1, selectedOptionIndex: 0, isCorrect: true),
          QuizAnswerSubmission(questionId: q2, selectedOptionIndex: 0, isCorrect: false),
        ],
      );

      final attempts = await repo.watchAttempts(quizId).first;
      expect(attempts.single.scorePercent, 50.0);
      expect(await repo.getMissedQuestionIds(attemptId), [q2]);
    });
  });
}
