import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/sync_engine.dart';
import '../domain/sm2_scheduler.dart';

class FlashcardsValidationException implements Exception {
  const FlashcardsValidationException(this.message);
  final String message;

  @override
  String toString() => message;
}

class QuizAnswerSubmission {
  const QuizAnswerSubmission({
    required this.questionId,
    this.selectedOptionIndex,
    this.answerText,
    required this.isCorrect,
  });

  final String questionId;
  final int? selectedOptionIndex;
  final String? answerText;
  final bool isCorrect;
}

class FlashcardsRepository {
  FlashcardsRepository({
    required this.db,
    required this.userId,
    this.syncEngine,
  });

  final AppDatabase db;
  final String userId;
  final SyncEngine? syncEngine;
  static const Uuid _uuid = Uuid();

  void _notifySync() => syncEngine?.scheduleSync();
  String _nowIso() => DateTime.now().toUtc().toIso8601String();

  // ---------------------------------------------------------------------------
  // Decks
  // ---------------------------------------------------------------------------

  Stream<List<LocalDeck>> watchDecks() {
    return (db.select(db.localDecks)
          ..where((t) => t.userId.equals(userId) & t.deletedAt.isNull())
          ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)]))
        .watch();
  }

  Stream<List<LocalFlashcard>> watchAllCards() {
    return (db.select(db.localFlashcards)
          ..where((t) => t.userId.equals(userId) & t.deletedAt.isNull())
          ..orderBy([(t) => OrderingTerm.asc(t.position)]))
        .watch();
  }

  Stream<List<LocalFlashcard>> watchCardsInDeck(String deckId) {
    return (db.select(db.localFlashcards)
          ..where(
            (t) =>
                t.userId.equals(userId) &
                t.deckId.equals(deckId) &
                t.deletedAt.isNull(),
          )
          ..orderBy([
            (t) => OrderingTerm.asc(t.position),
            (t) => OrderingTerm.asc(t.createdAt),
          ]))
        .watch();
  }

  Stream<List<LocalFlashcard>> watchDueCardsInDeck(
    String deckId, {
    DateTime? asOfUtc,
  }) {
    final nowIso = (asOfUtc ?? DateTime.now().toUtc()).toIso8601String();
    return (db.select(db.localFlashcards)
          ..where(
            (t) =>
                t.userId.equals(userId) &
                t.deckId.equals(deckId) &
                t.deletedAt.isNull() &
                t.dueAt.isSmallerOrEqualValue(nowIso),
          )
          ..orderBy([(t) => OrderingTerm.asc(t.dueAt)]))
        .watch();
  }

  Future<List<LocalFlashcard>> getDueCardsInDeck(
    String deckId, {
    DateTime? asOfUtc,
  }) {
    final nowIso = (asOfUtc ?? DateTime.now().toUtc()).toIso8601String();
    return (db.select(db.localFlashcards)
          ..where(
            (t) =>
                t.userId.equals(userId) &
                t.deckId.equals(deckId) &
                t.deletedAt.isNull() &
                t.dueAt.isSmallerOrEqualValue(nowIso),
          )
          ..orderBy([(t) => OrderingTerm.asc(t.dueAt)]))
        .get();
  }

  Future<String> saveDeck({
    String? id,
    required String title,
    String? description,
    String? subject,
    String? noteId,
    String colorHex = '#4F46E5',
  }) async {
    final cleanTitle = title.trim();
    if (cleanTitle.isEmpty || cleanTitle.length > 120) {
      throw const FlashcardsValidationException('Deck title must be 1–120 characters.');
    }

    final isNew = id == null;
    final deckId = id ?? _uuid.v7();
    final nowIso = _nowIso();
    final cleanDesc =
        (description?.trim().isEmpty ?? true) ? null : description!.trim();
    final cleanSubject =
        (subject?.trim().isEmpty ?? true) ? null : subject!.trim();

    await db.transaction(() async {
      final existing = isNew
          ? null
          : await (db.select(db.localDecks)..where((t) => t.id.equals(deckId)))
              .getSingleOrNull();
      final baseVersion = existing?.version ?? 0;
      final createdAt = existing?.createdAt ?? nowIso;

      await db.into(db.localDecks).insertOnConflictUpdate(
            LocalDecksCompanion.insert(
              id: deckId,
              userId: userId,
              noteId: Value(noteId ?? existing?.noteId),
              title: cleanTitle,
              description: Value(cleanDesc),
              subject: Value(cleanSubject),
              colorHex: Value(colorHex),
              version: Value(baseVersion + 1),
              createdAt: createdAt,
              updatedAt: nowIso,
              deletedAt: const Value(null),
            ),
          );

      await db.enqueueMutation(
        entityType: 'decks',
        entityId: deckId,
        operation: 'upsert',
        baseVersion: baseVersion,
        isNewLocalRecord: isNew,
        payload: {
          'id': deckId,
          'user_id': userId,
          'note_id': noteId ?? existing?.noteId,
          'title': cleanTitle,
          'description': cleanDesc,
          'subject': cleanSubject,
          'color_hex': colorHex,
          'created_at': createdAt,
          'updated_at': nowIso,
          'deleted_at': null,
        },
      );
    });
    _notifySync();
    return deckId;
  }

  /// Soft-deletes a deck and all of its active flashcards.
  Future<void> softDeleteDeck(String deckId) async {
    final nowIso = _nowIso();
    await db.transaction(() async {
      final deck = await (db.select(db.localDecks)
            ..where((t) => t.id.equals(deckId) & t.userId.equals(userId)))
          .getSingleOrNull();
      if (deck == null) return;

      final cards = await (db.select(db.localFlashcards)
            ..where((t) => t.deckId.equals(deckId) & t.deletedAt.isNull()))
          .get();

      for (final card in cards) {
        await (db.update(db.localFlashcards)..where((t) => t.id.equals(card.id)))
            .write(
          LocalFlashcardsCompanion(
            deletedAt: Value(nowIso),
            updatedAt: Value(nowIso),
            version: Value(card.version + 1),
          ),
        );
        await db.enqueueMutation(
          entityType: 'flashcards',
          entityId: card.id,
          operation: 'soft_delete',
          baseVersion: card.version,
          payload: {
            'id': card.id,
            'user_id': userId,
            'deck_id': deckId,
            'front_text': card.frontText,
            'back_text': card.backText,
            'updated_at': nowIso,
            'deleted_at': nowIso,
          },
        );
      }

      await (db.update(db.localDecks)..where((t) => t.id.equals(deckId))).write(
        LocalDecksCompanion(
          deletedAt: Value(nowIso),
          updatedAt: Value(nowIso),
          version: Value(deck.version + 1),
        ),
      );
      await db.enqueueMutation(
        entityType: 'decks',
        entityId: deckId,
        operation: 'soft_delete',
        baseVersion: deck.version,
        payload: {
          'id': deckId,
          'user_id': userId,
          'title': deck.title,
          'updated_at': nowIso,
          'deleted_at': nowIso,
        },
      );
    });
    _notifySync();
  }

  /// Clones a deck and all non-deleted cards with fresh UUIDv7 IDs and reset SM-2 state.
  Future<String> duplicateDeck(String sourceDeckId) async {
    final sourceDeck = await (db.select(db.localDecks)
          ..where((t) => t.id.equals(sourceDeckId) & t.userId.equals(userId)))
        .getSingleOrNull();
    if (sourceDeck == null) {
      throw const FlashcardsValidationException('Deck not found.');
    }

    final baseTitle = sourceDeck.title;
    final copyTitle = baseTitle.length > 113
        ? '${baseTitle.substring(0, 113)} (Copy)'
        : '$baseTitle (Copy)';
    final newDeckId = await saveDeck(
      title: copyTitle,
      description: sourceDeck.description,
      subject: sourceDeck.subject,
      noteId: sourceDeck.noteId,
      colorHex: sourceDeck.colorHex,
    );

    final cards = await (db.select(db.localFlashcards)
          ..where(
            (t) =>
                t.deckId.equals(sourceDeckId) &
                t.userId.equals(userId) &
                t.deletedAt.isNull(),
          )
          ..orderBy([(t) => OrderingTerm.asc(t.position)]))
        .get();

    for (var i = 0; i < cards.length; i++) {
      final c = cards[i];
      await saveCard(
        deckId: newDeckId,
        frontText: c.frontText,
        backText: c.backText,
        hint: c.hint,
        position: (i + 1) * 1000,
        source: c.source,
      );
    }

    return newDeckId;
  }

  // ---------------------------------------------------------------------------
  // Flashcards & SM-2 Review
  // ---------------------------------------------------------------------------

  Future<String> saveCard({
    String? id,
    required String deckId,
    required String frontText,
    required String backText,
    String? hint,
    int? position,
    String source = 'manual',
  }) async {
    final cleanFront = frontText.trim();
    final cleanBack = backText.trim();
    if (cleanFront.isEmpty || cleanBack.isEmpty) {
      throw const FlashcardsValidationException('Both front and back are required.');
    }

    final isNew = id == null;
    final cardId = id ?? _uuid.v7();
    final nowIso = _nowIso();
    final cleanHint = (hint?.trim().isEmpty ?? true) ? null : hint!.trim();

    await db.transaction(() async {
      final existing = isNew
          ? null
          : await (db.select(db.localFlashcards)
                ..where((t) => t.id.equals(cardId)))
              .getSingleOrNull();
      final baseVersion = existing?.version ?? 0;
      final createdAt = existing?.createdAt ?? nowIso;

      int pos = position ?? existing?.position ?? 0;
      if (isNew && position == null) {
        final maxPosExp = db.localFlashcards.position.max();
        final maxRow = await (db.selectOnly(db.localFlashcards)
              ..addColumns([maxPosExp])
              ..where(
                db.localFlashcards.deckId.equals(deckId) &
                    db.localFlashcards.deletedAt.isNull(),
              ))
            .getSingleOrNull();
        pos = (maxRow?.read(maxPosExp) ?? 0) + 1000;
      }

      final reps = existing?.repetitions ?? 0;
      final lapses = existing?.lapses ?? 0;
      final ease = existing?.easeFactor ?? 2.50;
      final interval = existing?.intervalDays ?? 0;
      final state = existing?.learningState ?? 'new';
      final dueAt = existing?.dueAt ?? nowIso;

      await db.into(db.localFlashcards).insertOnConflictUpdate(
            LocalFlashcardsCompanion.insert(
              id: cardId,
              userId: userId,
              deckId: deckId,
              frontText: cleanFront,
              backText: cleanBack,
              hint: Value(cleanHint),
              position: Value(pos),
              source: Value(existing?.source ?? source),
              repetitions: Value(reps),
              lapses: Value(lapses),
              easeFactor: Value(ease),
              intervalDays: Value(interval),
              learningState: Value(state),
              dueAt: dueAt,
              lastReviewedAt: Value(existing?.lastReviewedAt),
              version: Value(baseVersion + 1),
              createdAt: createdAt,
              updatedAt: nowIso,
              deletedAt: const Value(null),
            ),
          );

      await db.enqueueMutation(
        entityType: 'flashcards',
        entityId: cardId,
        operation: 'upsert',
        baseVersion: baseVersion,
        isNewLocalRecord: isNew,
        payload: {
          'id': cardId,
          'user_id': userId,
          'deck_id': deckId,
          'front_text': cleanFront,
          'back_text': cleanBack,
          'hint': cleanHint,
          'position': pos,
          'source': existing?.source ?? source,
          'repetitions': reps,
          'lapses': lapses,
          'ease_factor': ease,
          'interval_days': interval,
          'learning_state': state,
          'due_at': dueAt,
          'last_reviewed_at': existing?.lastReviewedAt,
          'created_at': createdAt,
          'updated_at': nowIso,
          'deleted_at': null,
        },
      );
    });
    _notifySync();
    return cardId;
  }

  Future<void> softDeleteCard(String cardId) async {
    final nowIso = _nowIso();
    await db.transaction(() async {
      final card = await (db.select(db.localFlashcards)
            ..where((t) => t.id.equals(cardId) & t.userId.equals(userId)))
          .getSingleOrNull();
      if (card == null) return;
      await (db.update(db.localFlashcards)..where((t) => t.id.equals(cardId)))
          .write(
        LocalFlashcardsCompanion(
          deletedAt: Value(nowIso),
          updatedAt: Value(nowIso),
          version: Value(card.version + 1),
        ),
      );
      await db.enqueueMutation(
        entityType: 'flashcards',
        entityId: cardId,
        operation: 'soft_delete',
        baseVersion: card.version,
        payload: {
          'id': cardId,
          'user_id': userId,
          'deck_id': card.deckId,
          'front_text': card.frontText,
          'back_text': card.backText,
          'updated_at': nowIso,
          'deleted_at': nowIso,
        },
      );
    });
    _notifySync();
  }

  /// Reorders cards using gap-spaced positions (1000, 2000, ...).
  Future<void> reorderCards(String deckId, List<String> orderedCardIds) async {
    final nowIso = _nowIso();
    await db.transaction(() async {
      for (var i = 0; i < orderedCardIds.length; i++) {
        final cardId = orderedCardIds[i];
        final newPos = (i + 1) * 1000;
        final existing = await (db.select(db.localFlashcards)
              ..where((t) => t.id.equals(cardId) & t.deckId.equals(deckId)))
            .getSingleOrNull();
        if (existing == null || existing.position == newPos) continue;

        await (db.update(db.localFlashcards)..where((t) => t.id.equals(cardId)))
            .write(
          LocalFlashcardsCompanion(
            position: Value(newPos),
            updatedAt: Value(nowIso),
            version: Value(existing.version + 1),
          ),
        );
        await db.enqueueMutation(
          entityType: 'flashcards',
          entityId: cardId,
          operation: 'upsert',
          baseVersion: existing.version,
          payload: {
            'id': cardId,
            'user_id': userId,
            'deck_id': deckId,
            'front_text': existing.frontText,
            'back_text': existing.backText,
            'hint': existing.hint,
            'position': newPos,
            'updated_at': nowIso,
          },
        );
      }
    });
    _notifySync();
  }

  Future<Sm2State> reviewCard({
    required LocalFlashcard card,
    required Sm2Rating rating,
    int? responseTimeMs,
    DateTime? nowUtc,
  }) async {
    final now = (nowUtc ?? DateTime.now().toUtc()).toUtc();
    final nowIso = now.toIso8601String();
    final prevState = Sm2State.fromCard(card);
    final nextState = Sm2Scheduler.review(prevState, rating, nowUtc: now);
    final reviewId = _uuid.v7();

    await db.transaction(() async {
      await (db.update(db.localFlashcards)..where((t) => t.id.equals(card.id)))
          .write(
        LocalFlashcardsCompanion(
          repetitions: Value(nextState.repetitions),
          lapses: Value(nextState.lapses),
          easeFactor: Value(nextState.easeFactor),
          intervalDays: Value(nextState.intervalDays),
          learningState: Value(nextState.learningState),
          dueAt: Value(nextState.dueAt.toIso8601String()),
          lastReviewedAt: Value(nowIso),
          updatedAt: Value(nowIso),
          version: Value(card.version + 1),
        ),
      );

      await db.enqueueMutation(
        entityType: 'flashcards',
        entityId: card.id,
        operation: 'upsert',
        baseVersion: card.version,
        payload: {
          'id': card.id,
          'user_id': userId,
          'deck_id': card.deckId,
          'front_text': card.frontText,
          'back_text': card.backText,
          'hint': card.hint,
          'position': card.position,
          'source': card.source,
          'repetitions': nextState.repetitions,
          'lapses': nextState.lapses,
          'ease_factor': nextState.easeFactor,
          'interval_days': nextState.intervalDays,
          'learning_state': nextState.learningState,
          'due_at': nextState.dueAt.toIso8601String(),
          'last_reviewed_at': nowIso,
          'updated_at': nowIso,
        },
      );

      await db.into(db.localFlashcardReviews).insert(
            LocalFlashcardReviewsCompanion.insert(
              id: reviewId,
              userId: userId,
              flashcardId: card.id,
              deckId: card.deckId,
              rating: rating.name,
              previousIntervalDays: prevState.intervalDays,
              newIntervalDays: nextState.intervalDays,
              newEaseFactor: nextState.easeFactor,
              responseTimeMs: Value(responseTimeMs),
              reviewedAt: nowIso,
            ),
          );

      await db.enqueueMutation(
        entityType: 'flashcard_reviews',
        entityId: reviewId,
        operation: 'upsert',
        baseVersion: 0,
        isNewLocalRecord: true,
        payload: {
          'id': reviewId,
          'user_id': userId,
          'flashcard_id': card.id,
          'deck_id': card.deckId,
          'rating': rating.name,
          'previous_interval_days': prevState.intervalDays,
          'new_interval_days': nextState.intervalDays,
          'new_ease_factor': nextState.easeFactor,
          'response_time_ms': responseTimeMs,
          'reviewed_at': nowIso,
        },
      );
    });

    _notifySync();
    return nextState;
  }

  // ---------------------------------------------------------------------------
  // Quizzes & Attempts
  // ---------------------------------------------------------------------------

  Stream<List<LocalQuizze>> watchQuizzes() {
    return (db.select(db.localQuizzes)
          ..where((t) => t.userId.equals(userId) & t.deletedAt.isNull())
          ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)]))
        .watch();
  }

  Stream<List<LocalQuizQuestion>> watchQuestions(String quizId) {
    return (db.select(db.localQuizQuestions)
          ..where(
            (t) =>
                t.userId.equals(userId) &
                t.quizId.equals(quizId) &
                t.deletedAt.isNull(),
          )
          ..orderBy([
            (t) => OrderingTerm.asc(t.position),
            (t) => OrderingTerm.asc(t.createdAt),
          ]))
        .watch();
  }

  Stream<List<LocalQuizAttempt>> watchAttempts(String quizId) {
    return (db.select(db.localQuizAttempts)
          ..where((t) => t.userId.equals(userId) & t.quizId.equals(quizId))
          ..orderBy([(t) => OrderingTerm.desc(t.completedAt)]))
        .watch();
  }

  Stream<List<LocalQuizAttempt>> watchAllAttempts() {
    return (db.select(db.localQuizAttempts)
          ..where((t) => t.userId.equals(userId))
          ..orderBy([(t) => OrderingTerm.desc(t.completedAt)]))
        .watch();
  }

  Future<String> saveQuiz({
    String? id,
    required String title,
    String? noteId,
    String? deckId,
    String source = 'manual',
  }) async {
    final cleanTitle = title.trim();
    if (cleanTitle.isEmpty) {
      throw const FlashcardsValidationException('Quiz title is required.');
    }

    final isNew = id == null;
    final quizId = id ?? _uuid.v7();
    final nowIso = _nowIso();

    await db.transaction(() async {
      final existing = isNew
          ? null
          : await (db.select(db.localQuizzes)..where((t) => t.id.equals(quizId)))
              .getSingleOrNull();
      final baseVersion = existing?.version ?? 0;
      final createdAt = existing?.createdAt ?? nowIso;

      await db.into(db.localQuizzes).insertOnConflictUpdate(
            LocalQuizzesCompanion.insert(
              id: quizId,
              userId: userId,
              noteId: Value(noteId ?? existing?.noteId),
              deckId: Value(deckId ?? existing?.deckId),
              title: cleanTitle,
              source: Value(existing?.source ?? source),
              version: Value(baseVersion + 1),
              createdAt: createdAt,
              updatedAt: nowIso,
              deletedAt: const Value(null),
            ),
          );

      await db.enqueueMutation(
        entityType: 'quizzes',
        entityId: quizId,
        operation: 'upsert',
        baseVersion: baseVersion,
        isNewLocalRecord: isNew,
        payload: {
          'id': quizId,
          'user_id': userId,
          'note_id': noteId ?? existing?.noteId,
          'deck_id': deckId ?? existing?.deckId,
          'title': cleanTitle,
          'source': existing?.source ?? source,
          'created_at': createdAt,
          'updated_at': nowIso,
          'deleted_at': null,
        },
      );
    });
    _notifySync();
    return quizId;
  }

  Future<void> softDeleteQuiz(String quizId) async {
    final nowIso = _nowIso();
    await db.transaction(() async {
      final existing = await (db.select(db.localQuizzes)
            ..where((t) => t.id.equals(quizId) & t.userId.equals(userId)))
          .getSingleOrNull();
      if (existing == null) return;
      await (db.update(db.localQuizzes)..where((t) => t.id.equals(quizId)))
          .write(
        LocalQuizzesCompanion(
          deletedAt: Value(nowIso),
          updatedAt: Value(nowIso),
          version: Value(existing.version + 1),
        ),
      );
      await db.enqueueMutation(
        entityType: 'quizzes',
        entityId: quizId,
        operation: 'soft_delete',
        baseVersion: existing.version,
        payload: {
          'id': quizId,
          'user_id': userId,
          'title': existing.title,
          'updated_at': nowIso,
          'deleted_at': nowIso,
        },
      );
    });
    _notifySync();
  }

  Future<String> saveQuestion({
    String? id,
    required String quizId,
    required String questionType, // mcq | true_false | short_answer
    required String prompt,
    List<String>? options,
    int? correctOptionIndex,
    List<String>? acceptedAnswers,
    String? explanation,
    int position = 0,
  }) async {
    final cleanPrompt = prompt.trim();
    if (cleanPrompt.isEmpty) {
      throw const FlashcardsValidationException('Question prompt is required.');
    }
    if (questionType == 'mcq') {
      if (options == null ||
          options.length != 4 ||
          options.any((o) => o.trim().isEmpty)) {
        throw const FlashcardsValidationException(
          'MCQ questions require 4 non-empty options.',
        );
      }
      if (correctOptionIndex == null ||
          correctOptionIndex < 0 ||
          correctOptionIndex > 3) {
        throw const FlashcardsValidationException(
          'Select the correct MCQ option.',
        );
      }
    } else if (questionType == 'true_false') {
      options = const ['True', 'False'];
      if (correctOptionIndex != 0 && correctOptionIndex != 1) {
        throw const FlashcardsValidationException(
          'Select True or False as the correct answer.',
        );
      }
    } else if (questionType == 'short_answer') {
      final clean = (acceptedAnswers ?? const [])
          .map((e) => e.trim())
          .where((e) => e.isNotEmpty)
          .toList();
      if (clean.isEmpty) {
        throw const FlashcardsValidationException(
          'Short answer questions need at least 1 accepted answer.',
        );
      }
      acceptedAnswers = clean;
      options = null;
      correctOptionIndex = null;
    }

    final isNew = id == null;
    final qId = id ?? _uuid.v7();
    final nowIso = _nowIso();
    final cleanExp =
        (explanation?.trim().isEmpty ?? true) ? null : explanation!.trim();

    await db.transaction(() async {
      final existing = isNew
          ? null
          : await (db.select(db.localQuizQuestions)
                ..where((t) => t.id.equals(qId)))
              .getSingleOrNull();
      final baseVersion = existing?.version ?? 0;
      final createdAt = existing?.createdAt ?? nowIso;

      await db.into(db.localQuizQuestions).insertOnConflictUpdate(
            LocalQuizQuestionsCompanion.insert(
              id: qId,
              userId: userId,
              quizId: quizId,
              questionType: questionType,
              prompt: cleanPrompt,
              optionsJson: Value(options == null ? null : jsonEncode(options)),
              correctOptionIndex: Value(correctOptionIndex),
              acceptedAnswersJson: Value(
                acceptedAnswers == null ? null : jsonEncode(acceptedAnswers),
              ),
              explanation: Value(cleanExp),
              position: Value(position),
              version: Value(baseVersion + 1),
              createdAt: createdAt,
              updatedAt: nowIso,
              deletedAt: const Value(null),
            ),
          );

      await db.enqueueMutation(
        entityType: 'quiz_questions',
        entityId: qId,
        operation: 'upsert',
        baseVersion: baseVersion,
        isNewLocalRecord: isNew,
        payload: {
          'id': qId,
          'user_id': userId,
          'quiz_id': quizId,
          'question_type': questionType,
          'prompt': cleanPrompt,
          'options': options,
          'correct_option_index': correctOptionIndex,
          'accepted_answers': acceptedAnswers,
          'explanation': cleanExp,
          'position': position,
          'created_at': createdAt,
          'updated_at': nowIso,
          'deleted_at': null,
        },
      );
    });
    _notifySync();
    return qId;
  }

  Future<String> recordQuizAttempt({
    required String quizId,
    required List<QuizAnswerSubmission> answers,
    required DateTime startedAtUtc,
    DateTime? completedAtUtc,
  }) async {
    if (answers.isEmpty) {
      throw const FlashcardsValidationException('Cannot record an empty attempt.');
    }
    final completed = (completedAtUtc ?? DateTime.now().toUtc()).toUtc();
    final safeStarted =
        startedAtUtc.isAfter(completed) ? completed : startedAtUtc.toUtc();
    final durationSec = completed.difference(safeStarted).inSeconds;
    final total = answers.length;
    final correct = answers.where((a) => a.isCorrect).length;
    final scorePct = ((correct / total) * 10000).round() / 100.0;
    final attemptId = _uuid.v7();
    final completedIso = completed.toIso8601String();
    final startedIso = safeStarted.toIso8601String();

    await db.transaction(() async {
      await db.into(db.localQuizAttempts).insert(
            LocalQuizAttemptsCompanion.insert(
              id: attemptId,
              userId: userId,
              quizId: quizId,
              totalQuestions: total,
              correctCount: correct,
              scorePercent: scorePct,
              durationSec: Value(durationSec),
              startedAt: startedIso,
              completedAt: completedIso,
              createdAt: completedIso,
            ),
          );

      await db.enqueueMutation(
        entityType: 'quiz_attempts',
        entityId: attemptId,
        operation: 'upsert',
        baseVersion: 0,
        isNewLocalRecord: true,
        payload: {
          'id': attemptId,
          'user_id': userId,
          'quiz_id': quizId,
          'total_questions': total,
          'correct_count': correct,
          'duration_sec': durationSec,
          'started_at': startedIso,
          'completed_at': completedIso,
          'created_at': completedIso,
        },
      );

      for (final a in answers) {
        final ansId = _uuid.v7();
        await db.into(db.localQuizAttemptAnswers).insert(
              LocalQuizAttemptAnswersCompanion.insert(
                id: ansId,
                userId: userId,
                attemptId: attemptId,
                questionId: a.questionId,
                selectedOptionIndex: Value(a.selectedOptionIndex),
                answerText: Value(a.answerText),
                isCorrect: a.isCorrect,
                createdAt: completedIso,
              ),
            );
        await db.enqueueMutation(
          entityType: 'quiz_attempt_answers',
          entityId: ansId,
          operation: 'upsert',
          baseVersion: 0,
          isNewLocalRecord: true,
          payload: {
            'id': ansId,
            'user_id': userId,
            'attempt_id': attemptId,
            'question_id': a.questionId,
            'selected_option_index': a.selectedOptionIndex,
            'answer_text': a.answerText,
            'is_correct': a.isCorrect,
            'created_at': completedIso,
          },
        );
      }
    });

    _notifySync();
    return attemptId;
  }

  Future<List<String>> getMissedQuestionIds(String attemptId) async {
    final rows = await (db.select(db.localQuizAttemptAnswers)
          ..where(
            (t) =>
                t.attemptId.equals(attemptId) &
                t.userId.equals(userId) &
                t.isCorrect.equals(false),
          ))
        .get();
    return rows.map((r) => r.questionId).toList();
  }
}
