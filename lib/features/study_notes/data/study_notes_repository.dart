import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/sync_engine.dart';
import '../domain/ai_models.dart';

class StudyNotesRepository {
  StudyNotesRepository({
    required this.db,
    required this.userId,
    this.syncEngine,
    this.supabaseClient,
  });

  final AppDatabase db;
  final String userId;
  final SyncEngine? syncEngine;
  final SupabaseClient? supabaseClient;
  static const Uuid _uuid = Uuid();

  static const int maxFileBytes = 10485760; // 10 MB
  static const Set<String> allowedMimeTypes = {
    'application/pdf',
    'image/jpeg',
    'image/png',
    'image/webp',
  };

  DateTime? _lastGenerateAt;

  void _notifySync() => syncEngine?.scheduleSync();
  String _nowIso() => DateTime.now().toUtc().toIso8601String();

  // ---------------------------------------------------------------------------
  // Streams
  // ---------------------------------------------------------------------------

  Stream<List<LocalNote>> watchNotes() {
    return (db.select(db.localNotes)
          ..where((t) => t.userId.equals(userId) & t.deletedAt.isNull())
          ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)]))
        .watch();
  }

  Stream<List<LocalNoteSummary>> watchSummariesForNote(String noteId) {
    return (db.select(db.localNoteSummaries)
          ..where(
            (t) =>
                t.userId.equals(userId) &
                t.noteId.equals(noteId) &
                t.deletedAt.isNull(),
          )
          ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)]))
        .watch();
  }

  Stream<({int requestsToday, int dailyLimit, int tokensMonth, double costMonthUsd})>
      watchAiUsageSummary() {
    return (db.select(db.localAiUsageLogs)
          ..where((t) => t.userId.equals(userId)))
        .watch()
        .asyncMap((logs) async {
      final quota = await (db.select(db.localUserQuotas)
            ..where((t) => t.userId.equals(userId)))
          .getSingleOrNull();
      final nowUtc = DateTime.now().toUtc();
      final dayPrefix = nowUtc.toIso8601String().substring(0, 10);
      final monthPrefix = nowUtc.toIso8601String().substring(0, 7);

      var requestsToday = 0;
      var tokensMonth = 0;
      var costMonth = 0.0;

      for (final log in logs) {
        if (log.createdAt.startsWith(dayPrefix) &&
            (log.status == 'reserved' || log.status == 'succeeded')) {
          requestsToday++;
        }
        if (log.createdAt.startsWith(monthPrefix)) {
          tokensMonth += log.promptTokens + log.completionTokens;
          costMonth += double.tryParse(log.estimatedCostUsd) ?? 0.0;
        }
      }

      return (
        requestsToday: requestsToday,
        dailyLimit: quota?.aiDailyRequestLimit ?? 20,
        tokensMonth: tokensMonth,
        costMonthUsd: costMonth,
      );
    });
  }

  // ---------------------------------------------------------------------------
  // Notes & Summaries CRUD
  // ---------------------------------------------------------------------------

  Future<String> saveNote({
    String? id,
    required String title,
    String? subject,
    String sourceType = 'text',
    String? rawContent,
    String? storagePath,
    String? localFilePath,
    String uploadStatus = 'none',
    String? mimeType,
    int? fileSizeBytes,
    String extractionStatus = 'none',
    String? extractionError,
    String languageCode = 'auto',
  }) async {
    final cleanTitle = title.trim();
    if (cleanTitle.isEmpty || cleanTitle.length > 160) {
      throw const AiGenerationException('INVALID_TITLE', 'Title must be 1–160 characters.');
    }

    final isNew = id == null;
    final noteId = id ?? _uuid.v7();
    final nowIso = _nowIso();
    final cleanSubject =
        (subject?.trim().isEmpty ?? true) ? null : subject!.trim();

    await db.transaction(() async {
      final existing = isNew
          ? null
          : await (db.select(db.localNotes)..where((t) => t.id.equals(noteId)))
              .getSingleOrNull();
      final baseVersion = existing?.version ?? 0;
      final createdAt = existing?.createdAt ?? nowIso;

      await db.into(db.localNotes).insertOnConflictUpdate(
            LocalNotesCompanion.insert(
              id: noteId,
              userId: userId,
              title: cleanTitle,
              subject: Value(cleanSubject),
              sourceType: existing?.sourceType ?? sourceType,
              rawContent: Value(rawContent ?? existing?.rawContent),
              storagePath: Value(storagePath ?? existing?.storagePath),
              localFilePath: Value(localFilePath ?? existing?.localFilePath),
              uploadStatus: Value(
                uploadStatus == 'none'
                    ? (existing?.uploadStatus ?? 'none')
                    : uploadStatus,
              ),
              mimeType: Value(mimeType ?? existing?.mimeType),
              fileSizeBytes: Value(fileSizeBytes ?? existing?.fileSizeBytes),
              extractionStatus: Value(extractionStatus),
              extractionError: Value(extractionError),
              languageCode: Value(languageCode),
              version: Value(baseVersion + 1),
              createdAt: createdAt,
              updatedAt: nowIso,
              deletedAt: const Value(null),
            ),
          );

      await db.enqueueMutation(
        entityType: 'notes',
        entityId: noteId,
        operation: 'upsert',
        baseVersion: baseVersion,
        isNewLocalRecord: isNew,
        payload: {
          'id': noteId,
          'user_id': userId,
          'title': cleanTitle,
          'subject': cleanSubject,
          'source_type': existing?.sourceType ?? sourceType,
          'raw_content': rawContent ?? existing?.rawContent,
          'storage_path': storagePath ?? existing?.storagePath,
          'mime_type': mimeType ?? existing?.mimeType,
          'file_size_bytes': fileSizeBytes ?? existing?.fileSizeBytes,
          'extraction_status': extractionStatus,
          'extraction_error': extractionError,
          'language_code': languageCode,
          'created_at': createdAt,
          'updated_at': nowIso,
          'deleted_at': null,
        },
      );
    });
    _notifySync();
    return noteId;
  }

  /// Soft-deletes a note and removes any remote Storage file if online.
  Future<void> softDeleteNote(String noteId) async {
    final nowIso = _nowIso();
    String? storagePath;
    await db.transaction(() async {
      final note = await (db.select(db.localNotes)
            ..where((t) => t.id.equals(noteId) & t.userId.equals(userId)))
          .getSingleOrNull();
      if (note == null) return;
      storagePath = note.storagePath;

      await (db.update(db.localNotes)..where((t) => t.id.equals(noteId))).write(
        LocalNotesCompanion(
          deletedAt: Value(nowIso),
          updatedAt: Value(nowIso),
          version: Value(note.version + 1),
        ),
      );

      await db.enqueueMutation(
        entityType: 'notes',
        entityId: noteId,
        operation: 'soft_delete',
        baseVersion: note.version,
        payload: {
          'id': noteId,
          'user_id': userId,
          'title': note.title,
          'source_type': note.sourceType,
          'updated_at': nowIso,
          'deleted_at': nowIso,
        },
      );
    });

    if (storagePath != null && supabaseClient != null) {
      try {
        await supabaseClient!.storage
            .from('note-uploads')
            .remove([storagePath!]);
      } catch (_) {
        // Orphaned file cleanup Edge Function sweeps any missed objects after 24h.
      }
    }
    _notifySync();
  }

  Future<String> saveSummary({
    String? id,
    required String noteId,
    required String title,
    required String lengthPreset,
    required String outputLanguage,
    required String summaryMarkdown,
    required List<AiKeyConcept> keyConcepts,
    required List<String> takeaways,
    bool isEdited = false,
    String? modelUsed,
  }) async {
    final isNew = id == null;
    final summaryId = id ?? _uuid.v7();
    final nowIso = _nowIso();
    final conceptsJson = jsonEncode(keyConcepts.map((c) => c.toJson()).toList());
    final takeawaysJson = jsonEncode(takeaways);

    await db.transaction(() async {
      final existing = isNew
          ? null
          : await (db.select(db.localNoteSummaries)
                ..where((t) => t.id.equals(summaryId)))
              .getSingleOrNull();
      final baseVersion = existing?.version ?? 0;
      final createdAt = existing?.createdAt ?? nowIso;

      await db.into(db.localNoteSummaries).insertOnConflictUpdate(
            LocalNoteSummariesCompanion.insert(
              id: summaryId,
              userId: userId,
              noteId: noteId,
              title: title.trim(),
              lengthPreset: lengthPreset,
              outputLanguage: Value(outputLanguage),
              summaryMarkdown: summaryMarkdown.trim(),
              keyConceptsJson: Value(conceptsJson),
              takeawaysJson: Value(takeawaysJson),
              isEdited: Value(isEdited),
              modelUsed: Value(modelUsed ?? existing?.modelUsed),
              version: Value(baseVersion + 1),
              createdAt: createdAt,
              updatedAt: nowIso,
              deletedAt: const Value(null),
            ),
          );

      await db.enqueueMutation(
        entityType: 'note_summaries',
        entityId: summaryId,
        operation: 'upsert',
        baseVersion: baseVersion,
        isNewLocalRecord: isNew,
        payload: {
          'id': summaryId,
          'user_id': userId,
          'note_id': noteId,
          'title': title.trim(),
          'length_preset': lengthPreset,
          'output_language': outputLanguage,
          'summary_markdown': summaryMarkdown.trim(),
          'key_concepts': keyConcepts.map((c) => c.toJson()).toList(),
          'takeaways': takeaways,
          'is_edited': isEdited,
          'model_used': modelUsed ?? existing?.modelUsed,
          'created_at': createdAt,
          'updated_at': nowIso,
          'deleted_at': null,
        },
      );
    });
    _notifySync();
    return summaryId;
  }

  Future<void> softDeleteSummary(String summaryId) async {
    final nowIso = _nowIso();
    await db.transaction(() async {
      final existing = await (db.select(db.localNoteSummaries)
            ..where((t) => t.id.equals(summaryId) & t.userId.equals(userId)))
          .getSingleOrNull();
      if (existing == null) return;
      await (db.update(db.localNoteSummaries)
            ..where((t) => t.id.equals(summaryId)))
          .write(
        LocalNoteSummariesCompanion(
          deletedAt: Value(nowIso),
          updatedAt: Value(nowIso),
          version: Value(existing.version + 1),
        ),
      );
      await db.enqueueMutation(
        entityType: 'note_summaries',
        entityId: summaryId,
        operation: 'soft_delete',
        baseVersion: existing.version,
        payload: {
          'id': summaryId,
          'user_id': userId,
          'note_id': existing.noteId,
          'title': existing.title,
          'length_preset': existing.lengthPreset,
          'summary_markdown': existing.summaryMarkdown,
          'updated_at': nowIso,
          'deleted_at': nowIso,
        },
      );
    });
    _notifySync();
  }

  // ---------------------------------------------------------------------------
  // Private File Upload (persists BEFORE calling AI Edge Function)
  // ---------------------------------------------------------------------------

  Future<String> createNoteAndUploadFile({
    required String title,
    String? subject,
    required String sourceType, // pdf | image
    required Uint8List bytes,
    required String mimeType,
    required String extension,
    String? localFilePath,
  }) async {
    if (!allowedMimeTypes.contains(mimeType)) {
      throw const AiGenerationException(
        'UNSUPPORTED_FORMAT',
        'Supported formats: PDF, JPEG, PNG, and WebP.',
      );
    }
    if (bytes.isEmpty || bytes.length > maxFileBytes) {
      throw const AiGenerationException(
        'FILE_TOO_LARGE',
        'File size must be under 10 MB.',
      );
    }

    final noteId = _uuid.v7();
    final safeExt = extension.replaceAll(RegExp(r'[^a-zA-Z0-9]'), '').toLowerCase();
    final storagePath = '$userId/$noteId/${_uuid.v7()}.$safeExt';

    final client = supabaseClient;
    if (client == null) {
      return saveNote(
        id: noteId,
        title: title,
        subject: subject,
        sourceType: sourceType,
        localFilePath: localFilePath,
        uploadStatus: 'pending_upload',
        mimeType: mimeType,
        fileSizeBytes: bytes.length,
        extractionStatus: 'pending',
      );
    }

    // Check server storage quota & hourly upload limit before uploading.
    try {
      final quotaRes = await client.rpc(
        'check_my_upload_quota',
        params: {'p_new_file_bytes': bytes.length},
      );
      if (quotaRes is List && quotaRes.isNotEmpty) {
        final row = quotaRes.first as Map<String, dynamic>;
        if (row['allowed'] != true) {
          throw AiGenerationException(
            (row['reason'] as String?) ?? 'STORAGE_QUOTA_EXCEEDED',
            'Upload limit reached (${row['reason']}).',
          );
        }
      }
    } on AiGenerationException {
      rethrow;
    } catch (_) {
      // Proceed to Storage upload; Storage RLS & bucket limit still enforce caps.
    }

    await client.storage.from('note-uploads').uploadBinary(
          storagePath,
          bytes,
          fileOptions: FileOptions(contentType: mimeType, upsert: false),
        );

    return saveNote(
      id: noteId,
      title: title,
      subject: subject,
      sourceType: sourceType,
      storagePath: storagePath,
      localFilePath: localFilePath,
      uploadStatus: 'uploaded',
      mimeType: mimeType,
      fileSizeBytes: bytes.length,
      extractionStatus: 'pending',
    );
  }

  // ---------------------------------------------------------------------------
  // AI Study Aid Pipeline (non-destructive failure handling)
  // ---------------------------------------------------------------------------

  Future<AiStudyAidPreview> generateStudyAid({
    required LocalNote note,
    required List<String> outputs, // summary | flashcards | quiz
    String lengthPreset = 'medium',
    String language = 'auto',
    int flashcardCount = 8,
    int quizCount = 5,
    List<String> questionTypes = const ['mcq', 'true_false'],
  }) async {
    final now = DateTime.now();
    if (_lastGenerateAt != null &&
        now.difference(_lastGenerateAt!).inSeconds < 3) {
      throw const AiGenerationException(
        'COOLDOWN',
        'Please wait a moment before retrying.',
        retryable: true,
      );
    }
    _lastGenerateAt = now;

    final client = supabaseClient;
    if (client == null) {
      throw const AiGenerationException(
        'OFFLINE_OR_UNCONFIGURED',
        'Internet connection and Supabase configuration are required for AI generation.',
        retryable: true,
      );
    }

    // Ensure latest note content is synced before invoking Edge Function.
    await syncEngine?.syncNow();

    final requestId = _uuid.v7();
    try {
      final response = await client.functions.invoke(
        'generate-study-aid',
        body: {
          'request_id': requestId,
          'note_id': note.id,
          'outputs': outputs,
          'length_preset': lengthPreset,
          'language': language,
          'flashcard_count': flashcardCount,
          'quiz_count': quizCount,
          'question_types': questionTypes,
        },
      );

      final data = response.data is Map<String, dynamic>
          ? response.data as Map<String, dynamic>
          : <String, dynamic>{};

      if (response.status < 200 || response.status >= 300) {
        final code = (data['error'] as String?) ?? 'AI_ERROR_${response.status}';
        final msg = (data['message'] as String?) ?? 'AI generation failed ($code).';
        await _recordNoteFailure(note, code);
        throw AiGenerationException(
          code,
          msg,
          retryable: response.status >= 500 || response.status == 429,
        );
      }

      final preview = AiStudyAidPreview.fromValidatedJson(
        data,
        lengthPreset: lengthPreset,
      );

      if (note.sourceType != 'text') {
        await saveNote(
          id: note.id,
          title: note.title,
          subject: note.subject,
          sourceType: note.sourceType,
          rawContent: note.rawContent ?? preview.extractedText,
          storagePath: note.storagePath,
          mimeType: note.mimeType,
          fileSizeBytes: note.fileSizeBytes,
          extractionStatus: 'ready',
          extractionError: null,
          languageCode: language,
        );
      }
      await syncEngine?.syncNow();
      return preview;
    } on AiGenerationException {
      rethrow;
    } catch (e) {
      await _recordNoteFailure(note, 'AI_REQUEST_FAILED');
      throw AiGenerationException(
        'AI_REQUEST_FAILED',
        'Generation failed: $e. Your uploaded note was kept safely so you can retry.',
        retryable: true,
      );
    }
  }

  Future<void> _recordNoteFailure(LocalNote note, String errorCode) async {
    await saveNote(
      id: note.id,
      title: note.title,
      subject: note.subject,
      sourceType: note.sourceType,
      rawContent: note.rawContent,
      storagePath: note.storagePath,
      mimeType: note.mimeType,
      fileSizeBytes: note.fileSizeBytes,
      extractionStatus: note.sourceType == 'text' ? note.extractionStatus : 'failed',
      extractionError: errorCode,
      languageCode: note.languageCode,
    );
  }
}
