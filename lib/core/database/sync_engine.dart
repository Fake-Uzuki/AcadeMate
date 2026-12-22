import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:drift/drift.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';

import 'app_database.dart';

/// Topological parent-first sync order across all 4 tiers.
const List<String> kSyncPushOrder = [
  // Tier 1
  'profiles',
  'expense_categories',
  'payment_methods',
  // Tier 2
  'notes',
  'decks',
  'habits',
  'recurring_rules',
  'budgets',
  // Tier 3
  'note_summaries',
  'flashcards',
  'quizzes',
  'habit_logs',
  'pomodoro_sessions',
  'transactions',
  // Tier 4
  'flashcard_reviews',
  'quiz_questions',
  'quiz_attempts',
  'quiz_attempt_answers',
];

const List<String> kSyncPullOrder = [
  'profiles',
  'user_quotas',
  'expense_categories',
  'payment_methods',
  'notes',
  'note_summaries',
  'ai_usage_logs',
  'decks',
  'flashcards',
  'flashcard_reviews',
  'quizzes',
  'quiz_questions',
  'quiz_attempts',
  'quiz_attempt_answers',
  'pomodoro_sessions',
  'habits',
  'habit_logs',
  'budgets',
  'recurring_rules',
  'transactions',
];

const Set<String> kAppendOnlyEntities = {
  'pomodoro_sessions',
  'flashcard_reviews',
  'quiz_attempts',
  'quiz_attempt_answers',
};

const Set<String> kLongFormConflictEntities = {
  'notes',
  'note_summaries',
};

/// Error classification for retry / isolation decisions.
class SyncRemoteException implements Exception {
  const SyncRemoteException(
    this.message, {
    this.statusCode,
    this.isTransient = false,
    this.isUnauthorized = false,
  });

  final String message;
  final int? statusCode;
  final bool isTransient;
  final bool isUnauthorized;

  @override
  String toString() => 'SyncRemoteException($statusCode): $message';
}

/// Abstract remote transport so [SyncEngine] is 100% unit-testable without a server.
abstract class SyncRemoteClient {
  Future<Map<String, dynamic>?> fetchById(String table, String id);

  Future<Map<String, dynamic>> upsertRow(
    String table,
    Map<String, dynamic> payload, {
    bool ignoreDuplicates = false,
    String? onConflict,
  });

  Future<List<Map<String, dynamic>>> pullDelta(
    String table, {
    required String timestampColumn,
    required String sinceIso,
    int limit = 500,
    int offset = 0,
  });

  Future<bool> refreshAuthSession();
}

/// Production [SyncRemoteClient] backed by Supabase PostgREST.
class SupabaseSyncRemoteClient implements SyncRemoteClient {
  SupabaseSyncRemoteClient(this._client);

  final SupabaseClient _client;

  @override
  Future<Map<String, dynamic>?> fetchById(String table, String id) async {
    try {
      final pkCol = table == 'user_quotas' ? 'user_id' : 'id';
      final response = await _client
          .from(table)
          .select()
          .eq(pkCol, id)
          .maybeSingle();
      return response;
    } on PostgrestException catch (e) {
      throw _classifyPostgrest(e);
    }
  }

  @override
  Future<Map<String, dynamic>> upsertRow(
    String table,
    Map<String, dynamic> payload, {
    bool ignoreDuplicates = false,
    String? onConflict,
  }) async {
    try {
      final query = _client.from(table).upsert(
            payload,
            ignoreDuplicates: ignoreDuplicates,
            onConflict: onConflict,
          );
      if (ignoreDuplicates) {
        await query;
        return payload;
      }
      final result = await query.select().single();
      return result;
    } on PostgrestException catch (e) {
      throw _classifyPostgrest(e);
    }
  }

  @override
  Future<List<Map<String, dynamic>>> pullDelta(
    String table, {
    required String timestampColumn,
    required String sinceIso,
    int limit = 500,
    int offset = 0,
  }) async {
    try {
      final rows = await _client
          .from(table)
          .select()
          .gte(timestampColumn, sinceIso)
          .order(timestampColumn, ascending: true)
          .range(offset, offset + limit - 1);
      return List<Map<String, dynamic>>.from(rows);
    } on PostgrestException catch (e) {
      throw _classifyPostgrest(e);
    }
  }

  @override
  Future<bool> refreshAuthSession() async {
    try {
      final res = await _client.auth.refreshSession();
      return res.session != null;
    } catch (_) {
      return false;
    }
  }

  SyncRemoteException _classifyPostgrest(PostgrestException e) {
    final code = e.code ?? '';
    final msg = e.message;
    if (code == '401' || code == 'PGRST301') {
      return SyncRemoteException(msg, statusCode: 401, isUnauthorized: true);
    }
    if (code == '429' || code.startsWith('08') || code.startsWith('5')) {
      return SyncRemoteException(msg, statusCode: int.tryParse(code), isTransient: true);
    }
    return SyncRemoteException(msg, statusCode: int.tryParse(code) ?? 400);
  }
}

enum SyncStateKind { idle, syncing, offline, authRequired, error }

class SyncStatus {
  const SyncStatus({
    required this.kind,
    this.pendingCount = 0,
    this.failedCount = 0,
    this.lastSyncedAt,
    this.lastError,
  });

  final SyncStateKind kind;
  final int pendingCount;
  final int failedCount;
  final DateTime? lastSyncedAt;
  final String? lastError;

  SyncStatus copyWith({
    SyncStateKind? kind,
    int? pendingCount,
    int? failedCount,
    DateTime? lastSyncedAt,
    String? lastError,
    bool clearError = false,
  }) {
    return SyncStatus(
      kind: kind ?? this.kind,
      pendingCount: pendingCount ?? this.pendingCount,
      failedCount: failedCount ?? this.failedCount,
      lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
      lastError: clearError ? null : (lastError ?? this.lastError),
    );
  }
}

/// Offline-first push/pull synchronization engine with:
/// - Topological parent-first pushes
/// - Exponential backoff with jitter (2s..300s cap)
/// - 401 session refresh without dropping queued mutations
/// - Head-of-line isolation for permanent failures
/// - Conflict-copy preservation for long-form notes & summaries
/// - 5-second overlap delta pull watermarks
class SyncEngine {
  SyncEngine({
    required this.db,
    required this.remote,
    Random? random,
    DateTime Function()? nowUtc,
  })  : _random = random ?? Random(),
        _nowUtc = nowUtc ?? (() => DateTime.now().toUtc());

  final AppDatabase db;
  final SyncRemoteClient remote;
  final Random _random;
  final DateTime Function() _nowUtc;
  static const Uuid _uuid = Uuid();

  bool _isRunning = false;
  Timer? _debounceTimer;

  final _statusController = StreamController<SyncStatus>.broadcast();
  SyncStatus _currentStatus = const SyncStatus(kind: SyncStateKind.idle);

  SyncStatus get status => _currentStatus;
  Stream<SyncStatus> get statusStream => _statusController.stream;

  void _emit(SyncStatus next) {
    _currentStatus = next;
    if (!_statusController.isClosed) {
      _statusController.add(next);
    }
  }

  void scheduleSync({Duration delay = const Duration(milliseconds: 500)}) {
    _debounceTimer?.cancel();
    _debounceTimer = Timer(delay, () => syncNow());
  }

  void dispose() {
    _debounceTimer?.cancel();
    _statusController.close();
  }

  /// Computes bounded exponential backoff with ±20% jitter.
  /// Sequence: 2s -> 4s -> 8s -> 16s -> 32s -> 64s -> 128s -> 256s -> 300s cap.
  Duration computeBackoff(int retryCount) {
    final safeRetry = retryCount.clamp(1, 16);
    final baseSec = min(300, 1 << min(safeRetry, 9));
    final jitterFactor = 0.8 + (_random.nextDouble() * 0.4); // 0.8..1.2
    final ms = (baseSec * 1000 * jitterFactor).round();
    return Duration(milliseconds: min(300000, max(500, ms)));
  }

  /// Runs one full Push -> Pull synchronization cycle.
  Future<SyncStatus> syncNow({bool isOnline = true}) async {
    if (_isRunning) return _currentStatus;
    if (!isOnline) {
      final pending = await db.getPendingOutboxCount();
      final failed = await db.getFailedOutboxCount();
      _emit(
        _currentStatus.copyWith(
          kind: SyncStateKind.offline,
          pendingCount: pending,
          failedCount: failed,
        ),
      );
      return _currentStatus;
    }

    _isRunning = true;
    try {
      final pendingStart = await db.getPendingOutboxCount();
      _emit(
        _currentStatus.copyWith(
          kind: SyncStateKind.syncing,
          pendingCount: pendingStart,
          clearError: true,
        ),
      );

      final authOk = await _pushOutbox();
      if (!authOk) {
        final pending = await db.getPendingOutboxCount();
        final failed = await db.getFailedOutboxCount();
        _emit(
          _currentStatus.copyWith(
            kind: SyncStateKind.authRequired,
            pendingCount: pending,
            failedCount: failed,
            lastError: 'Session expired. Please sign in again to sync.',
          ),
        );
        return _currentStatus;
      }

      await _pullAllDeltas();

      final pendingEnd = await db.getPendingOutboxCount();
      final failedEnd = await db.getFailedOutboxCount();
      _emit(
        SyncStatus(
          kind: failedEnd > 0 ? SyncStateKind.error : SyncStateKind.idle,
          pendingCount: pendingEnd,
          failedCount: failedEnd,
          lastSyncedAt: _nowUtc(),
          lastError: failedEnd > 0
              ? '$failedEnd change(s) could not sync. Review in Settings.'
              : null,
        ),
      );
      return _currentStatus;
    } on SyncRemoteException catch (e) {
      final pending = await db.getPendingOutboxCount();
      final failed = await db.getFailedOutboxCount();
      _emit(
        _currentStatus.copyWith(
          kind: e.isUnauthorized
              ? SyncStateKind.authRequired
              : (e.isTransient ? SyncStateKind.offline : SyncStateKind.error),
          pendingCount: pending,
          failedCount: failed,
          lastError: e.message,
        ),
      );
      return _currentStatus;
    } catch (e) {
      final pending = await db.getPendingOutboxCount();
      final failed = await db.getFailedOutboxCount();
      _emit(
        _currentStatus.copyWith(
          kind: SyncStateKind.error,
          pendingCount: pending,
          failedCount: failed,
          lastError: e.toString(),
        ),
      );
      return _currentStatus;
    } finally {
      _isRunning = false;
    }
  }

  /// Pushes ready pending mutations in strict topological parent-first order.
  /// Returns `false` only if auth expired and refresh failed (outbox is preserved).
  Future<bool> _pushOutbox() async {
    final now = _nowUtc();
    final rows = await (db.select(db.syncOutbox)
          ..where((t) => t.status.equals('pending'))
          ..orderBy([(t) => OrderingTerm.asc(t.localSeq)]))
        .get();

    final orderIndex = {
      for (var i = 0; i < kSyncPushOrder.length; i++) kSyncPushOrder[i]: i,
    };

    rows.sort((a, b) {
      final tierA = orderIndex[a.entityType] ?? 999;
      final tierB = orderIndex[b.entityType] ?? 999;
      if (tierA != tierB) return tierA.compareTo(tierB);
      return a.localSeq.compareTo(b.localSeq);
    });

    var authRefreshedOnce = false;

    for (final item in rows) {
      if (item.nextRetryAt != null) {
        final nextAt = DateTime.tryParse(item.nextRetryAt!);
        if (nextAt != null && nextAt.isAfter(now)) {
          continue;
        }
      }

      try {
        await _pushSingleItem(item);
        await (db.delete(db.syncOutbox)
              ..where((t) => t.localSeq.equals(item.localSeq)))
            .go();
      } on SyncRemoteException catch (e) {
        if (e.isUnauthorized) {
          if (!authRefreshedOnce) {
            authRefreshedOnce = true;
            final refreshed = await remote.refreshAuthSession();
            if (refreshed) {
              // Retry this item once after refreshing the token.
              await _pushSingleItem(item);
              await (db.delete(db.syncOutbox)
                    ..where((t) => t.localSeq.equals(item.localSeq)))
                  .go();
              continue;
            }
          }
          return false; // Pause sync without dropping outbox.
        }

        if (e.isTransient) {
          final retries = item.retryCount + 1;
          final nextRetry = _nowUtc().add(computeBackoff(retries));
          await (db.update(db.syncOutbox)
                ..where((t) => t.localSeq.equals(item.localSeq)))
              .write(
            SyncOutboxCompanion(
              retryCount: Value(retries),
              nextRetryAt: Value(nextRetry.toIso8601String()),
              lastError: Value(e.message),
            ),
          );
        } else {
          // Permanent error: isolate this item so unrelated mutations keep syncing.
          await (db.update(db.syncOutbox)
                ..where((t) => t.localSeq.equals(item.localSeq)))
              .write(
            SyncOutboxCompanion(
              status: const Value('failed_permanent'),
              lastError: Value(e.message),
            ),
          );
        }
      }
    }

    return true;
  }

  Future<void> _pushSingleItem(SyncOutboxData item) async {
    final payload = Map<String, dynamic>.from(
      jsonDecode(item.payloadJson) as Map<String, dynamic>,
    );

    if (kAppendOnlyEntities.contains(item.entityType)) {
      await remote.upsertRow(
        item.entityType,
        payload,
        ignoreDuplicates: true,
        onConflict: item.entityType == 'pomodoro_sessions'
            ? 'user_id,client_session_id'
            : null,
      );
      return;
    }

    if (kLongFormConflictEntities.contains(item.entityType) &&
        !item.createdLocally &&
        item.operation == 'upsert') {
      final serverRow = await remote.fetchById(item.entityType, item.entityId);
      if (serverRow != null) {
        final serverVersion = (serverRow['version'] as num?)?.toInt() ?? 1;
        final textField =
            item.entityType == 'notes' ? 'raw_content' : 'summary_markdown';
        final localText = payload[textField] as String?;
        final serverText = serverRow[textField] as String?;
        if (serverVersion > item.baseVersion && localText != serverText) {
          await _preserveConflictCopy(
            entityType: item.entityType,
            localPayload: payload,
            serverRow: serverRow,
          );
          return;
        }
      }
    }

    // For habit_logs, merge on (habit_id, log_date) with max count unless newer undo.
    if (item.entityType == 'habit_logs') {
      await remote.upsertRow(
        item.entityType,
        payload,
        onConflict: 'habit_id,log_date',
      );
      return;
    }

    // Structured records: strip client-managed version increment before sending.
    final serverRow = await remote.upsertRow(item.entityType, payload);
    await _applyPulledRow(item.entityType, serverRow);
  }

  /// Preserves conflicting local note/summary edits as `"<Title> (Conflict Copy)"`
  /// and overwrites the original local row with the server version.
  Future<void> _preserveConflictCopy({
    required String entityType,
    required Map<String, dynamic> localPayload,
    required Map<String, dynamic> serverRow,
  }) async {
    final copyId = _uuid.v7();
    final nowIso = _nowUtc().toIso8601String();
    final originalTitle = (localPayload['title'] as String?) ?? 'Untitled';
    final copyTitle = originalTitle.length > 140
        ? '${originalTitle.substring(0, 140)} (Conflict Copy)'
        : '$originalTitle (Conflict Copy)';

    final copyPayload = Map<String, dynamic>.from(localPayload)
      ..['id'] = copyId
      ..['title'] = copyTitle
      ..['version'] = 1
      ..['created_at'] = nowIso
      ..['updated_at'] = nowIso
      ..['deleted_at'] = null;

    await remote.upsertRow(entityType, copyPayload);
    await _applyPulledRow(entityType, serverRow);
    await _applyPulledRow(entityType, copyPayload);
  }

  Future<void> _pullAllDeltas() async {
    const pageSize = 500;
    for (final table in kSyncPullOrder) {
      final checkpoint = await (db.select(db.syncCheckpoints)
            ..where((t) => t.entityType.equals(table)))
          .getSingleOrNull();

      final rawSince = checkpoint?.lastPulledAt ?? '1970-01-01T00:00:00.000Z';
      final parsedSince = DateTime.tryParse(rawSince) ?? DateTime.utc(1970);
      // 5-second overlap guards against minor client/server clock skew.
      final safeSince = parsedSince.year <= 1970
          ? '1970-01-01T00:00:00.000Z'
          : parsedSince.subtract(const Duration(seconds: 5)).toUtc().toIso8601String();

      final tsCol = (table == 'ai_usage_logs' ||
              table == 'pomodoro_sessions' ||
              table == 'quiz_attempts' ||
              table == 'quiz_attempt_answers')
          ? 'created_at'
          : (table == 'flashcard_reviews' ? 'reviewed_at' : 'updated_at');

      var offset = 0;
      String? maxTimestamp;

      while (true) {
        final batch = await remote.pullDelta(
          table,
          timestampColumn: tsCol,
          sinceIso: safeSince,
          limit: pageSize,
          offset: offset,
        );
        if (batch.isEmpty) break;

        await db.transaction(() async {
          for (final row in batch) {
            await _applyPulledRow(table, row);
            final rowTs = row[tsCol] as String?;
            if (rowTs != null &&
                (maxTimestamp == null || rowTs.compareTo(maxTimestamp!) > 0)) {
              maxTimestamp = rowTs;
            }
          }
        });

        if (batch.length < pageSize) break;
        offset += pageSize;
      }

      if (maxTimestamp != null) {
        await db.into(db.syncCheckpoints).insertOnConflictUpdate(
              SyncCheckpointsCompanion.insert(
                entityType: table,
                lastPulledAt: maxTimestamp!,
              ),
            );
      }
    }
  }

  Future<void> _applyPulledRow(String table, Map<String, dynamic> r) async {
    String str(String k, [String fallback = '']) =>
        (r[k] as String?) ?? fallback;
    String? strN(String k) => r[k] as String?;
    int i(String k, [int fallback = 0]) => (r[k] as num?)?.toInt() ?? fallback;
    int? iN(String k) => (r[k] as num?)?.toInt();
    double d(String k, [double fallback = 0]) =>
        (r[k] as num?)?.toDouble() ?? fallback;
    bool b(String k, [bool fallback = false]) => (r[k] as bool?) ?? fallback;
    String jsonStr(String k, String fallback) {
      final v = r[k];
      if (v == null) return fallback;
      if (v is String) return v;
      return jsonEncode(v);
    }

    switch (table) {
      case 'profiles':
        await db.into(db.localProfiles).insertOnConflictUpdate(
              LocalProfilesCompanion.insert(
                id: str('id'),
                displayName: Value(str('display_name', 'Student')),
                avatarUrl: Value(strN('avatar_url')),
                timezone: Value(str('timezone', 'UTC')),
                weekStartDay: Value(i('week_start_day', 1)),
                currencyCode: Value(str('currency_code', 'PHP')),
                currencyMinorUnit: Value(i('currency_minor_unit', 2)),
                pomodoroFocusSec: Value(i('pomodoro_focus_sec', 1500)),
                pomodoroShortBreakSec: Value(i('pomodoro_short_break_sec', 300)),
                pomodoroLongBreakSec: Value(i('pomodoro_long_break_sec', 900)),
                pomodoroSessionsBeforeLongBreak:
                    Value(i('pomodoro_sessions_before_long_break', 4)),
                pomodoroAutoStartBreaks: Value(b('pomodoro_auto_start_breaks')),
                pomodoroAutoStartFocus: Value(b('pomodoro_auto_start_focus')),
                version: Value(i('version', 1)),
                createdAt: str('created_at'),
                updatedAt: str('updated_at'),
              ),
            );
      case 'user_quotas':
        await db.into(db.localUserQuotas).insertOnConflictUpdate(
              LocalUserQuotasCompanion.insert(
                userId: str('user_id'),
                aiDailyRequestLimit: Value(i('ai_daily_request_limit', 20)),
                aiDailyTokenLimit: Value(i('ai_daily_token_limit', 150000)),
                storageBytesLimit: Value(i('storage_bytes_limit', 104857600)),
                createdAt: str('created_at'),
                updatedAt: str('updated_at'),
              ),
            );
      case 'notes':
        await db.into(db.localNotes).insertOnConflictUpdate(
              LocalNotesCompanion.insert(
                id: str('id'),
                userId: str('user_id'),
                title: str('title'),
                subject: Value(strN('subject')),
                sourceType: str('source_type'),
                rawContent: Value(strN('raw_content')),
                storagePath: Value(strN('storage_path')),
                uploadStatus: Value(
                  strN('storage_path') != null ? 'uploaded' : 'none',
                ),
                mimeType: Value(strN('mime_type')),
                fileSizeBytes: Value(iN('file_size_bytes')),
                extractionStatus: Value(str('extraction_status', 'none')),
                extractionError: Value(strN('extraction_error')),
                languageCode: Value(str('language_code', 'auto')),
                version: Value(i('version', 1)),
                createdAt: str('created_at'),
                updatedAt: str('updated_at'),
                deletedAt: Value(strN('deleted_at')),
              ),
            );
      case 'note_summaries':
        await db.into(db.localNoteSummaries).insertOnConflictUpdate(
              LocalNoteSummariesCompanion.insert(
                id: str('id'),
                userId: str('user_id'),
                noteId: str('note_id'),
                title: str('title'),
                lengthPreset: str('length_preset'),
                outputLanguage: Value(str('output_language', 'auto')),
                summaryMarkdown: str('summary_markdown'),
                keyConceptsJson: Value(jsonStr('key_concepts', '[]')),
                takeawaysJson: Value(jsonStr('takeaways', '[]')),
                isEdited: Value(b('is_edited')),
                modelUsed: Value(strN('model_used')),
                version: Value(i('version', 1)),
                createdAt: str('created_at'),
                updatedAt: str('updated_at'),
                deletedAt: Value(strN('deleted_at')),
              ),
            );
      case 'ai_usage_logs':
        await db.into(db.localAiUsageLogs).insertOnConflictUpdate(
              LocalAiUsageLogsCompanion.insert(
                id: str('id'),
                userId: str('user_id'),
                noteId: Value(strN('note_id')),
                requestId: str('request_id'),
                operation: str('operation'),
                provider: str('provider'),
                model: str('model'),
                status: str('status'),
                promptTokens: Value(i('prompt_tokens')),
                completionTokens: Value(i('completion_tokens')),
                estimatedCostUsd:
                    Value((r['estimated_cost_usd'] ?? '0').toString()),
                latencyMs: Value(iN('latency_ms')),
                errorCode: Value(strN('error_code')),
                createdAt: str('created_at'),
              ),
            );
      case 'decks':
        await db.into(db.localDecks).insertOnConflictUpdate(
              LocalDecksCompanion.insert(
                id: str('id'),
                userId: str('user_id'),
                noteId: Value(strN('note_id')),
                title: str('title'),
                description: Value(strN('description')),
                subject: Value(strN('subject')),
                colorHex: Value(str('color_hex', '#4F46E5')),
                version: Value(i('version', 1)),
                createdAt: str('created_at'),
                updatedAt: str('updated_at'),
                deletedAt: Value(strN('deleted_at')),
              ),
            );
      case 'flashcards':
        final existing = await (db.select(db.localFlashcards)
              ..where((t) => t.id.equals(str('id'))))
            .getSingleOrNull();
        final remoteReview = strN('last_reviewed_at');
        if (existing != null &&
            existing.lastReviewedAt != null &&
            (remoteReview == null ||
                existing.lastReviewedAt!.compareTo(remoteReview) > 0)) {
          return; // Keep card state with later last_reviewed_at.
        }
        await db.into(db.localFlashcards).insertOnConflictUpdate(
              LocalFlashcardsCompanion.insert(
                id: str('id'),
                userId: str('user_id'),
                deckId: str('deck_id'),
                frontText: str('front_text'),
                backText: str('back_text'),
                hint: Value(strN('hint')),
                position: Value(i('position')),
                source: Value(str('source', 'manual')),
                repetitions: Value(i('repetitions')),
                lapses: Value(i('lapses')),
                easeFactor: Value(d('ease_factor', 2.5)),
                intervalDays: Value(i('interval_days')),
                learningState: Value(str('learning_state', 'new')),
                dueAt: str('due_at'),
                lastReviewedAt: Value(remoteReview),
                version: Value(i('version', 1)),
                createdAt: str('created_at'),
                updatedAt: str('updated_at'),
                deletedAt: Value(strN('deleted_at')),
              ),
            );
      case 'flashcard_reviews':
        await db.into(db.localFlashcardReviews).insert(
              LocalFlashcardReviewsCompanion.insert(
                id: str('id'),
                userId: str('user_id'),
                flashcardId: str('flashcard_id'),
                deckId: str('deck_id'),
                rating: str('rating'),
                previousIntervalDays: i('previous_interval_days'),
                newIntervalDays: i('new_interval_days'),
                newEaseFactor: d('new_ease_factor', 2.5),
                responseTimeMs: Value(iN('response_time_ms')),
                reviewedAt: str('reviewed_at'),
              ),
              mode: InsertMode.insertOrIgnore,
            );
      case 'quizzes':
        await db.into(db.localQuizzes).insertOnConflictUpdate(
              LocalQuizzesCompanion.insert(
                id: str('id'),
                userId: str('user_id'),
                noteId: Value(strN('note_id')),
                deckId: Value(strN('deck_id')),
                title: str('title'),
                source: Value(str('source', 'manual')),
                version: Value(i('version', 1)),
                createdAt: str('created_at'),
                updatedAt: str('updated_at'),
                deletedAt: Value(strN('deleted_at')),
              ),
            );
      case 'quiz_questions':
        await db.into(db.localQuizQuestions).insertOnConflictUpdate(
              LocalQuizQuestionsCompanion.insert(
                id: str('id'),
                userId: str('user_id'),
                quizId: str('quiz_id'),
                questionType: str('question_type'),
                prompt: str('prompt'),
                optionsJson: Value(r['options'] == null ? null : jsonStr('options', '[]')),
                correctOptionIndex: Value(iN('correct_option_index')),
                acceptedAnswersJson: Value(
                  r['accepted_answers'] == null ? null : jsonStr('accepted_answers', '[]'),
                ),
                explanation: Value(strN('explanation')),
                position: Value(i('position')),
                version: Value(i('version', 1)),
                createdAt: str('created_at'),
                updatedAt: str('updated_at'),
                deletedAt: Value(strN('deleted_at')),
              ),
            );
      case 'quiz_attempts':
        await db.into(db.localQuizAttempts).insert(
              LocalQuizAttemptsCompanion.insert(
                id: str('id'),
                userId: str('user_id'),
                quizId: str('quiz_id'),
                totalQuestions: i('total_questions'),
                correctCount: i('correct_count'),
                scorePercent: d('score_percent'),
                durationSec: Value(i('duration_sec')),
                startedAt: str('started_at'),
                completedAt: str('completed_at'),
                createdAt: str('created_at'),
              ),
              mode: InsertMode.insertOrIgnore,
            );
      case 'quiz_attempt_answers':
        await db.into(db.localQuizAttemptAnswers).insert(
              LocalQuizAttemptAnswersCompanion.insert(
                id: str('id'),
                userId: str('user_id'),
                attemptId: str('attempt_id'),
                questionId: str('question_id'),
                selectedOptionIndex: Value(iN('selected_option_index')),
                answerText: Value(strN('answer_text')),
                isCorrect: b('is_correct'),
                createdAt: str('created_at'),
              ),
              mode: InsertMode.insertOrIgnore,
            );
      case 'pomodoro_sessions':
        await db.into(db.localPomodoroSessions).insert(
              LocalPomodoroSessionsCompanion.insert(
                id: str('id'),
                userId: str('user_id'),
                clientSessionId: str('client_session_id'),
                sessionType: str('session_type'),
                status: str('status'),
                subject: Value(strN('subject')),
                noteId: Value(strN('note_id')),
                deckId: Value(strN('deck_id')),
                plannedDurationSec: i('planned_duration_sec'),
                actualDurationSec: i('actual_duration_sec'),
                startedAt: str('started_at'),
                endedAt: str('ended_at'),
                localDate: str('local_date'),
                timezone: str('timezone', 'UTC'),
                createdAt: str('created_at'),
                deletedAt: Value(strN('deleted_at')),
              ),
              mode: InsertMode.insertOrIgnore,
            );
      case 'habits':
        await db.into(db.localHabits).insertOnConflictUpdate(
              LocalHabitsCompanion.insert(
                id: str('id'),
                userId: str('user_id'),
                name: str('name'),
                description: Value(strN('description')),
                icon: Value(str('icon', 'check_circle')),
                colorHex: Value(str('color_hex', '#10B981')),
                scheduleType: str('schedule_type'),
                scheduledWeekdaysJson: Value(
                  r['scheduled_weekdays'] == null
                      ? null
                      : jsonStr('scheduled_weekdays', '[]'),
                ),
                weeklyTargetCount: Value(iN('weekly_target_count')),
                dailyTargetCount: Value(i('daily_target_count', 1)),
                reminderTime: Value(strN('reminder_time')),
                reminderEnabled: Value(b('reminder_enabled')),
                startDate: str('start_date'),
                archivedAt: Value(strN('archived_at')),
                position: Value(i('position')),
                version: Value(i('version', 1)),
                createdAt: str('created_at'),
                updatedAt: str('updated_at'),
                deletedAt: Value(strN('deleted_at')),
              ),
            );
      case 'habit_logs':
        final existing = await (db.select(db.localHabitLogs)
              ..where(
                (t) =>
                    t.habitId.equals(str('habit_id')) &
                    t.logDate.equals(str('log_date')),
              ))
            .getSingleOrNull();
        final remoteDeleted = strN('deleted_at');
        final remoteUpdated = str('updated_at');
        var resolvedCount = i('completed_count', 1);
        var resolvedCompleted = b('is_completed', true);
        var resolvedDeleted = remoteDeleted;

        if (existing != null) {
          final sameDayActive =
              existing.deletedAt == null && remoteDeleted == null;
          if (sameDayActive) {
            resolvedCount = max(existing.completedCount, resolvedCount);
            resolvedCompleted = existing.isCompleted || resolvedCompleted;
          } else if (existing.deletedAt != null &&
              remoteDeleted == null &&
              existing.deletedAt!.compareTo(remoteUpdated) > 0) {
            // Preserve newer local undo.
            resolvedCount = existing.completedCount;
            resolvedCompleted = existing.isCompleted;
            resolvedDeleted = existing.deletedAt;
          }
        }

        await db.into(db.localHabitLogs).insertOnConflictUpdate(
              LocalHabitLogsCompanion.insert(
                id: str('id'),
                userId: str('user_id'),
                habitId: str('habit_id'),
                logDate: str('log_date'),
                completedCount: Value(resolvedCount),
                isCompleted: Value(resolvedCompleted),
                note: Value(strN('note')),
                loggedAt: str('logged_at'),
                version: Value(i('version', 1)),
                updatedAt: remoteUpdated,
                deletedAt: Value(resolvedDeleted),
              ),
            );
      case 'expense_categories':
        await db.into(db.localExpenseCategories).insertOnConflictUpdate(
              LocalExpenseCategoriesCompanion.insert(
                id: str('id'),
                userId: str('user_id'),
                name: str('name'),
                kind: Value(str('kind', 'expense')),
                icon: Value(str('icon', 'category')),
                colorHex: Value(str('color_hex', '#6366F1')),
                isSystemDefault: Value(b('is_system_default')),
                archivedAt: Value(strN('archived_at')),
                version: Value(i('version', 1)),
                createdAt: str('created_at'),
                updatedAt: str('updated_at'),
                deletedAt: Value(strN('deleted_at')),
              ),
            );
      case 'payment_methods':
        await db.into(db.localPaymentMethods).insertOnConflictUpdate(
              LocalPaymentMethodsCompanion.insert(
                id: str('id'),
                userId: str('user_id'),
                name: str('name'),
                methodType: str('method_type'),
                isDefault: Value(b('is_default')),
                archivedAt: Value(strN('archived_at')),
                version: Value(i('version', 1)),
                createdAt: str('created_at'),
                updatedAt: str('updated_at'),
                deletedAt: Value(strN('deleted_at')),
              ),
            );
      case 'budgets':
        await db.into(db.localBudgets).insertOnConflictUpdate(
              LocalBudgetsCompanion.insert(
                id: str('id'),
                userId: str('user_id'),
                periodMonth: str('period_month'),
                categoryId: Value(strN('category_id')),
                limitAmountMinor: i('limit_amount_minor'),
                currencyCode: str('currency_code', 'PHP'),
                alertThresholdPct: Value(i('alert_threshold_pct', 80)),
                version: Value(i('version', 1)),
                createdAt: str('created_at'),
                updatedAt: str('updated_at'),
                deletedAt: Value(strN('deleted_at')),
              ),
            );
      case 'recurring_rules':
        await db.into(db.localRecurringRules).insertOnConflictUpdate(
              LocalRecurringRulesCompanion.insert(
                id: str('id'),
                userId: str('user_id'),
                transactionType: Value(str('transaction_type', 'expense')),
                categoryId: str('category_id'),
                paymentMethodId: Value(strN('payment_method_id')),
                amountMinor: i('amount_minor'),
                currencyCode: str('currency_code', 'PHP'),
                title: str('title'),
                frequency: str('frequency'),
                dayOfMonth: Value(iN('day_of_month')),
                nextRunDate: str('next_run_date'),
                endDate: Value(strN('end_date')),
                autoCreate: Value(b('auto_create', true)),
                isActive: Value(b('is_active', true)),
                version: Value(i('version', 1)),
                createdAt: str('created_at'),
                updatedAt: str('updated_at'),
                deletedAt: Value(strN('deleted_at')),
              ),
            );
      case 'transactions':
        await db.into(db.localTransactions).insertOnConflictUpdate(
              LocalTransactionsCompanion.insert(
                id: str('id'),
                userId: str('user_id'),
                transactionType: str('transaction_type'),
                categoryId: Value(strN('category_id')),
                paymentMethodId: Value(strN('payment_method_id')),
                destinationPaymentMethodId:
                    Value(strN('destination_payment_method_id')),
                refundOfTransactionId: Value(strN('refund_of_transaction_id')),
                recurringRuleId: Value(strN('recurring_rule_id')),
                recurringOccurrenceDate: Value(strN('recurring_occurrence_date')),
                amountMinor: i('amount_minor'),
                currencyCode: str('currency_code', 'PHP'),
                transactionDate: str('transaction_date'),
                merchantOrTitle: str('merchant_or_title'),
                note: Value(strN('note')),
                version: Value(i('version', 1)),
                createdAt: str('created_at'),
                updatedAt: str('updated_at'),
                deletedAt: Value(strN('deleted_at')),
              ),
            );
    }
  }
}
