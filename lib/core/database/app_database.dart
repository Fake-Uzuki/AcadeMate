import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

part 'app_database.g.dart';

// -----------------------------------------------------------------------------
// Mirrored Supabase Tables (all 20 tables)
// -----------------------------------------------------------------------------

class LocalProfiles extends Table {
  @override
  String get tableName => 'profiles';

  TextColumn get id => text()();
  TextColumn get displayName => text().withDefault(const Constant('Student'))();
  TextColumn get avatarUrl => text().nullable()();
  TextColumn get timezone => text().withDefault(const Constant('UTC'))();
  IntColumn get weekStartDay => integer().withDefault(const Constant(1))();
  TextColumn get currencyCode => text().withDefault(const Constant('PHP'))();
  IntColumn get currencyMinorUnit => integer().withDefault(const Constant(2))();
  IntColumn get pomodoroFocusSec => integer().withDefault(const Constant(1500))();
  IntColumn get pomodoroShortBreakSec => integer().withDefault(const Constant(300))();
  IntColumn get pomodoroLongBreakSec => integer().withDefault(const Constant(900))();
  IntColumn get pomodoroSessionsBeforeLongBreak =>
      integer().withDefault(const Constant(4))();
  BoolColumn get pomodoroAutoStartBreaks =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get pomodoroAutoStartFocus =>
      boolean().withDefault(const Constant(false))();
  IntColumn get version => integer().withDefault(const Constant(1))();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();

  @override
  Set<Column> get primaryKey => {id};
}

class LocalUserQuotas extends Table {
  @override
  String get tableName => 'user_quotas';

  TextColumn get userId => text()();
  IntColumn get aiDailyRequestLimit => integer().withDefault(const Constant(20))();
  IntColumn get aiDailyTokenLimit => integer().withDefault(const Constant(150000))();
  IntColumn get storageBytesLimit =>
      integer().withDefault(const Constant(104857600))();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();

  @override
  Set<Column> get primaryKey => {userId};
}

class LocalNotes extends Table {
  @override
  String get tableName => 'notes';

  TextColumn get id => text()();
  TextColumn get userId => text()();
  TextColumn get title => text()();
  TextColumn get subject => text().nullable()();
  TextColumn get sourceType => text()(); // text | pdf | image
  TextColumn get rawContent => text().nullable()();
  TextColumn get storagePath => text().nullable()();
  TextColumn get localFilePath => text().nullable()(); // local-only staging path
  TextColumn get uploadStatus =>
      text().withDefault(const Constant('none'))(); // none | pending_upload | uploaded
  TextColumn get mimeType => text().nullable()();
  IntColumn get fileSizeBytes => integer().nullable()();
  TextColumn get extractionStatus =>
      text().withDefault(const Constant('none'))();
  TextColumn get extractionError => text().nullable()();
  TextColumn get languageCode => text().withDefault(const Constant('auto'))();
  IntColumn get version => integer().withDefault(const Constant(1))();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();
  TextColumn get deletedAt => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class LocalNoteSummaries extends Table {
  @override
  String get tableName => 'note_summaries';

  TextColumn get id => text()();
  TextColumn get userId => text()();
  TextColumn get noteId => text()();
  TextColumn get title => text()();
  TextColumn get lengthPreset => text()();
  TextColumn get outputLanguage => text().withDefault(const Constant('auto'))();
  TextColumn get summaryMarkdown => text()();
  TextColumn get keyConceptsJson => text().withDefault(const Constant('[]'))();
  TextColumn get takeawaysJson => text().withDefault(const Constant('[]'))();
  BoolColumn get isEdited => boolean().withDefault(const Constant(false))();
  TextColumn get modelUsed => text().nullable()();
  IntColumn get version => integer().withDefault(const Constant(1))();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();
  TextColumn get deletedAt => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class LocalAiUsageLogs extends Table {
  @override
  String get tableName => 'ai_usage_logs';

  TextColumn get id => text()();
  TextColumn get userId => text()();
  TextColumn get noteId => text().nullable()();
  TextColumn get requestId => text()();
  TextColumn get operation => text()();
  TextColumn get provider => text()();
  TextColumn get model => text()();
  TextColumn get status => text()();
  IntColumn get promptTokens => integer().withDefault(const Constant(0))();
  IntColumn get completionTokens => integer().withDefault(const Constant(0))();
  TextColumn get estimatedCostUsd => text().withDefault(const Constant('0'))();
  IntColumn get latencyMs => integer().nullable()();
  TextColumn get errorCode => text().nullable()();
  TextColumn get createdAt => text()();

  @override
  Set<Column> get primaryKey => {id};
}

class LocalDecks extends Table {
  @override
  String get tableName => 'decks';

  TextColumn get id => text()();
  TextColumn get userId => text()();
  TextColumn get noteId => text().nullable()();
  TextColumn get title => text()();
  TextColumn get description => text().nullable()();
  TextColumn get subject => text().nullable()();
  TextColumn get colorHex => text().withDefault(const Constant('#4F46E5'))();
  IntColumn get version => integer().withDefault(const Constant(1))();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();
  TextColumn get deletedAt => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class LocalFlashcards extends Table {
  @override
  String get tableName => 'flashcards';

  TextColumn get id => text()();
  TextColumn get userId => text()();
  TextColumn get deckId => text()();
  TextColumn get frontText => text()();
  TextColumn get backText => text()();
  TextColumn get hint => text().nullable()();
  IntColumn get position => integer().withDefault(const Constant(0))();
  TextColumn get source => text().withDefault(const Constant('manual'))();
  IntColumn get repetitions => integer().withDefault(const Constant(0))();
  IntColumn get lapses => integer().withDefault(const Constant(0))();
  RealColumn get easeFactor => real().withDefault(const Constant(2.5))();
  IntColumn get intervalDays => integer().withDefault(const Constant(0))();
  TextColumn get learningState => text().withDefault(const Constant('new'))();
  TextColumn get dueAt => text()();
  TextColumn get lastReviewedAt => text().nullable()();
  IntColumn get version => integer().withDefault(const Constant(1))();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();
  TextColumn get deletedAt => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class LocalFlashcardReviews extends Table {
  @override
  String get tableName => 'flashcard_reviews';

  TextColumn get id => text()();
  TextColumn get userId => text()();
  TextColumn get flashcardId => text()();
  TextColumn get deckId => text()();
  TextColumn get rating => text()();
  IntColumn get previousIntervalDays => integer()();
  IntColumn get newIntervalDays => integer()();
  RealColumn get newEaseFactor => real()();
  IntColumn get responseTimeMs => integer().nullable()();
  TextColumn get reviewedAt => text()();

  @override
  Set<Column> get primaryKey => {id};
}

class LocalQuizzes extends Table {
  @override
  String get tableName => 'quizzes';

  TextColumn get id => text()();
  TextColumn get userId => text()();
  TextColumn get noteId => text().nullable()();
  TextColumn get deckId => text().nullable()();
  TextColumn get title => text()();
  TextColumn get source => text().withDefault(const Constant('manual'))();
  IntColumn get version => integer().withDefault(const Constant(1))();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();
  TextColumn get deletedAt => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class LocalQuizQuestions extends Table {
  @override
  String get tableName => 'quiz_questions';

  TextColumn get id => text()();
  TextColumn get userId => text()();
  TextColumn get quizId => text()();
  TextColumn get questionType => text()(); // mcq | true_false | short_answer
  TextColumn get prompt => text()();
  TextColumn get optionsJson => text().nullable()();
  IntColumn get correctOptionIndex => integer().nullable()();
  TextColumn get acceptedAnswersJson => text().nullable()();
  TextColumn get explanation => text().nullable()();
  IntColumn get position => integer().withDefault(const Constant(0))();
  IntColumn get version => integer().withDefault(const Constant(1))();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();
  TextColumn get deletedAt => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class LocalQuizAttempts extends Table {
  @override
  String get tableName => 'quiz_attempts';

  TextColumn get id => text()();
  TextColumn get userId => text()();
  TextColumn get quizId => text()();
  IntColumn get totalQuestions => integer()();
  IntColumn get correctCount => integer()();
  RealColumn get scorePercent => real()();
  IntColumn get durationSec => integer().withDefault(const Constant(0))();
  TextColumn get startedAt => text()();
  TextColumn get completedAt => text()();
  TextColumn get createdAt => text()();

  @override
  Set<Column> get primaryKey => {id};
}

class LocalQuizAttemptAnswers extends Table {
  @override
  String get tableName => 'quiz_attempt_answers';

  TextColumn get id => text()();
  TextColumn get userId => text()();
  TextColumn get attemptId => text()();
  TextColumn get questionId => text()();
  IntColumn get selectedOptionIndex => integer().nullable()();
  TextColumn get answerText => text().nullable()();
  BoolColumn get isCorrect => boolean()();
  TextColumn get createdAt => text()();

  @override
  Set<Column> get primaryKey => {id};
}

class LocalPomodoroSessions extends Table {
  @override
  String get tableName => 'pomodoro_sessions';

  TextColumn get id => text()();
  TextColumn get userId => text()();
  TextColumn get clientSessionId => text()();
  TextColumn get sessionType => text()(); // focus | short_break | long_break
  TextColumn get status => text()(); // completed | skipped | cancelled
  TextColumn get subject => text().nullable()();
  TextColumn get noteId => text().nullable()();
  TextColumn get deckId => text().nullable()();
  IntColumn get plannedDurationSec => integer()();
  IntColumn get actualDurationSec => integer()();
  TextColumn get startedAt => text()();
  TextColumn get endedAt => text()();
  TextColumn get localDate => text()(); // YYYY-MM-DD
  TextColumn get timezone => text()();
  TextColumn get createdAt => text()();
  TextColumn get deletedAt => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Set<Column>> get uniqueKeys => [
        {userId, clientSessionId},
      ];
}

class LocalHabits extends Table {
  @override
  String get tableName => 'habits';

  TextColumn get id => text()();
  TextColumn get userId => text()();
  TextColumn get name => text()();
  TextColumn get description => text().nullable()();
  TextColumn get icon => text().withDefault(const Constant('check_circle'))();
  TextColumn get colorHex => text().withDefault(const Constant('#10B981'))();
  TextColumn get scheduleType => text()(); // daily | weekdays | weekly_target
  TextColumn get scheduledWeekdaysJson => text().nullable()();
  IntColumn get weeklyTargetCount => integer().nullable()();
  IntColumn get dailyTargetCount => integer().withDefault(const Constant(1))();
  TextColumn get reminderTime => text().nullable()(); // HH:mm
  BoolColumn get reminderEnabled => boolean().withDefault(const Constant(false))();
  TextColumn get startDate => text()(); // YYYY-MM-DD
  TextColumn get archivedAt => text().nullable()();
  IntColumn get position => integer().withDefault(const Constant(0))();
  IntColumn get version => integer().withDefault(const Constant(1))();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();
  TextColumn get deletedAt => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class LocalHabitLogs extends Table {
  @override
  String get tableName => 'habit_logs';

  TextColumn get id => text()();
  TextColumn get userId => text()();
  TextColumn get habitId => text()();
  TextColumn get logDate => text()(); // YYYY-MM-DD local date
  IntColumn get completedCount => integer().withDefault(const Constant(1))();
  BoolColumn get isCompleted => boolean().withDefault(const Constant(true))();
  TextColumn get note => text().nullable()();
  TextColumn get loggedAt => text()();
  IntColumn get version => integer().withDefault(const Constant(1))();
  TextColumn get updatedAt => text()();
  TextColumn get deletedAt => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Set<Column>> get uniqueKeys => [
        {habitId, logDate},
      ];
}

class LocalExpenseCategories extends Table {
  @override
  String get tableName => 'expense_categories';

  TextColumn get id => text()();
  TextColumn get userId => text()();
  TextColumn get name => text()();
  TextColumn get kind => text().withDefault(const Constant('expense'))();
  TextColumn get icon => text().withDefault(const Constant('category'))();
  TextColumn get colorHex => text().withDefault(const Constant('#6366F1'))();
  BoolColumn get isSystemDefault => boolean().withDefault(const Constant(false))();
  TextColumn get archivedAt => text().nullable()();
  IntColumn get version => integer().withDefault(const Constant(1))();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();
  TextColumn get deletedAt => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class LocalPaymentMethods extends Table {
  @override
  String get tableName => 'payment_methods';

  TextColumn get id => text()();
  TextColumn get userId => text()();
  TextColumn get name => text()();
  TextColumn get methodType => text()();
  BoolColumn get isDefault => boolean().withDefault(const Constant(false))();
  TextColumn get archivedAt => text().nullable()();
  IntColumn get version => integer().withDefault(const Constant(1))();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();
  TextColumn get deletedAt => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class LocalBudgets extends Table {
  @override
  String get tableName => 'budgets';

  TextColumn get id => text()();
  TextColumn get userId => text()();
  TextColumn get periodMonth => text()(); // YYYY-MM-01
  TextColumn get categoryId => text().nullable()();
  IntColumn get limitAmountMinor => integer()();
  TextColumn get currencyCode => text()();
  IntColumn get alertThresholdPct => integer().withDefault(const Constant(80))();
  IntColumn get version => integer().withDefault(const Constant(1))();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();
  TextColumn get deletedAt => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class LocalRecurringRules extends Table {
  @override
  String get tableName => 'recurring_rules';

  TextColumn get id => text()();
  TextColumn get userId => text()();
  TextColumn get transactionType => text().withDefault(const Constant('expense'))();
  TextColumn get categoryId => text()();
  TextColumn get paymentMethodId => text().nullable()();
  IntColumn get amountMinor => integer()();
  TextColumn get currencyCode => text()();
  TextColumn get title => text()();
  TextColumn get frequency => text()();
  IntColumn get dayOfMonth => integer().nullable()();
  TextColumn get nextRunDate => text()(); // YYYY-MM-DD
  TextColumn get endDate => text().nullable()();
  BoolColumn get autoCreate => boolean().withDefault(const Constant(true))();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  IntColumn get version => integer().withDefault(const Constant(1))();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();
  TextColumn get deletedAt => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class LocalTransactions extends Table {
  @override
  String get tableName => 'transactions';

  TextColumn get id => text()();
  TextColumn get userId => text()();
  TextColumn get transactionType => text()(); // expense | income | refund | transfer
  TextColumn get categoryId => text().nullable()();
  TextColumn get paymentMethodId => text().nullable()();
  TextColumn get destinationPaymentMethodId => text().nullable()();
  TextColumn get refundOfTransactionId => text().nullable()();
  TextColumn get recurringRuleId => text().nullable()();
  TextColumn get recurringOccurrenceDate => text().nullable()();
  IntColumn get amountMinor => integer()();
  TextColumn get currencyCode => text()();
  TextColumn get transactionDate => text()(); // YYYY-MM-DD
  TextColumn get merchantOrTitle => text()();
  TextColumn get note => text().nullable()();
  IntColumn get version => integer().withDefault(const Constant(1))();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();
  TextColumn get deletedAt => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

// -----------------------------------------------------------------------------
// Local-Only Sync & Active Timer Tables
// -----------------------------------------------------------------------------

class SyncOutbox extends Table {
  @override
  String get tableName => 'sync_outbox';

  IntColumn get localSeq => integer().autoIncrement()();
  TextColumn get entityType => text()();
  TextColumn get entityId => text()();
  TextColumn get operation => text()(); // upsert | soft_delete
  TextColumn get payloadJson => text()();
  IntColumn get baseVersion => integer().withDefault(const Constant(0))();
  BoolColumn get createdLocally => boolean().withDefault(const Constant(false))();
  TextColumn get idempotencyKey => text()();
  IntColumn get retryCount => integer().withDefault(const Constant(0))();
  TextColumn get nextRetryAt => text().nullable()();
  TextColumn get status =>
      text().withDefault(const Constant('pending'))(); // pending | in_flight | failed_permanent
  TextColumn get lastError => text().nullable()();
  TextColumn get createdAt => text()();
}

class SyncCheckpoints extends Table {
  @override
  String get tableName => 'sync_checkpoints';

  TextColumn get entityType => text()();
  TextColumn get lastPulledAt => text()();

  @override
  Set<Column> get primaryKey => {entityType};
}

class ActivePomodoroStates extends Table {
  @override
  String get tableName => 'active_pomodoro_states';

  IntColumn get id => integer()(); // singleton = 1
  TextColumn get clientSessionId => text()();
  TextColumn get sessionType => text()(); // focus | short_break | long_break
  TextColumn get status => text()(); // running | paused
  IntColumn get plannedDurationSec => integer()();
  IntColumn get accumulatedElapsedSec => integer().withDefault(const Constant(0))();
  IntColumn get completedFocusCycles => integer().withDefault(const Constant(0))();
  TextColumn get sessionStartedUtc => text()();
  TextColumn get segmentStartedUtc => text().nullable()();
  IntColumn get segmentStartedMonotonicMs => integer().nullable()();
  TextColumn get subject => text().nullable()();
  TextColumn get noteId => text().nullable()();
  TextColumn get deckId => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(
  tables: [
    LocalProfiles,
    LocalUserQuotas,
    LocalNotes,
    LocalNoteSummaries,
    LocalAiUsageLogs,
    LocalDecks,
    LocalFlashcards,
    LocalFlashcardReviews,
    LocalQuizzes,
    LocalQuizQuestions,
    LocalQuizAttempts,
    LocalQuizAttemptAnswers,
    LocalPomodoroSessions,
    LocalHabits,
    LocalHabitLogs,
    LocalExpenseCategories,
    LocalPaymentMethods,
    LocalBudgets,
    LocalRecurringRules,
    LocalTransactions,
    SyncOutbox,
    SyncCheckpoints,
    ActivePomodoroStates,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase._(super.executor, {this.databaseFilePath});

  factory AppDatabase.forTesting(QueryExecutor executor) =>
      AppDatabase._(executor);

  final String? databaseFilePath;

  static final Uuid _uuid = const Uuid();

  static Future<AppDatabase> openForUser(String userId) async {
    final safeUser = userId.replaceAll(RegExp(r'[^a-zA-Z0-9_-]'), '_');
    final dbName = 'academate_$safeUser';
    String? fullPath;

    if (!kIsWeb) {
      final dir = await getApplicationDocumentsDirectory();
      fullPath = p.join(dir.path, '$dbName.sqlite');
    }

    final executor = driftDatabase(
      name: dbName,
      web: DriftWebOptions(
        sqlite3Wasm: Uri.parse('sqlite3.wasm'),
        driftWorker: Uri.parse('drift_worker.js'),
      ),
    );
    return AppDatabase._(executor, databaseFilePath: fullPath);
  }

  @override
  int get schemaVersion => 1;

  /// Enqueues (or coalesces) an offline mutation inside the caller's transaction.
  ///
  /// - Repeated offline upserts for the same `(entityType, entityId)` merge into
  ///   one entry keeping the earliest `baseVersion` and `createdLocally` flag.
  /// - Deleting a record that was created locally and never synced cancels the
  ///   queued entry outright to avoid pointless network traffic.
  Future<void> enqueueMutation({
    required String entityType,
    required String entityId,
    required String operation, // 'upsert' | 'soft_delete'
    required Map<String, dynamic> payload,
    required int baseVersion,
    bool isNewLocalRecord = false,
  }) async {
    final nowIso = DateTime.now().toUtc().toIso8601String();
    final existing = await (select(syncOutbox)
          ..where(
            (t) =>
                t.entityType.equals(entityType) &
                t.entityId.equals(entityId) &
                t.status.equals('pending'),
          )
          ..orderBy([(t) => OrderingTerm.asc(t.localSeq)])
          ..limit(1))
        .getSingleOrNull();

    if (existing != null) {
      if (operation == 'soft_delete' && existing.createdLocally) {
        await (delete(syncOutbox)..where((t) => t.localSeq.equals(existing.localSeq)))
            .go();
        return;
      }

      await (update(syncOutbox)..where((t) => t.localSeq.equals(existing.localSeq)))
          .write(
        SyncOutboxCompanion(
          operation: Value(operation),
          payloadJson: Value(jsonEncode(payload)),
          nextRetryAt: const Value(null),
          lastError: const Value(null),
        ),
      );
      return;
    }

    await into(syncOutbox).insert(
      SyncOutboxCompanion.insert(
        entityType: entityType,
        entityId: entityId,
        operation: operation,
        payloadJson: jsonEncode(payload),
        baseVersion: Value(baseVersion),
        createdLocally: Value(isNewLocalRecord),
        idempotencyKey: _uuid.v7(),
        createdAt: nowIso,
      ),
    );
  }

  /// Watches the number of pending or permanently-failed outbox mutations.
  Stream<int> watchPendingOutboxCount() {
    final countExp = syncOutbox.localSeq.count();
    final query = selectOnly(syncOutbox)
      ..addColumns([countExp])
      ..where(syncOutbox.status.isIn(const ['pending', 'in_flight']));
    return query.map((row) => row.read(countExp) ?? 0).watchSingle();
  }

  Future<int> getFailedOutboxCount() async {
    final countExp = syncOutbox.localSeq.count();
    final query = selectOnly(syncOutbox)
      ..addColumns([countExp])
      ..where(syncOutbox.status.equals('failed_permanent'));
    return (await query.map((row) => row.read(countExp) ?? 0).getSingle());
  }

  Future<int> getPendingOutboxCount() async {
    final countExp = syncOutbox.localSeq.count();
    final query = selectOnly(syncOutbox)
      ..addColumns([countExp])
      ..where(syncOutbox.status.isIn(const ['pending', 'in_flight']));
    return (await query.map((row) => row.read(countExp) ?? 0).getSingle());
  }
}
