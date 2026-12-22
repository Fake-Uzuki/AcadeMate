import 'dart:math';

import 'package:academate/core/database/app_database.dart';
import 'package:academate/core/database/sync_engine.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

class FakeSyncRemote implements SyncRemoteClient {
  final List<String> pushedOrder = [];
  final Map<String, Map<String, Map<String, dynamic>>> serverData = {};
  final Set<String> failPermanentlyForIds = {};
  int transientFailuresRemaining = 0;

  @override
  Future<Map<String, dynamic>?> fetchById(String table, String id) async =>
      serverData[table]?[id];

  @override
  Future<Map<String, dynamic>> upsertRow(
    String table,
    Map<String, dynamic> payload, {
    bool ignoreDuplicates = false,
    String? onConflict,
  }) async {
    final id = (payload['id'] ?? payload['user_id']) as String;
    if (transientFailuresRemaining > 0) {
      transientFailuresRemaining--;
      throw const SyncRemoteException(
        'Server busy',
        statusCode: 503,
        isTransient: true,
      );
    }
    if (failPermanentlyForIds.contains(id)) {
      throw const SyncRemoteException('Constraint violated', statusCode: 422);
    }
    pushedOrder.add('$table:$id');
    serverData.putIfAbsent(table, () => {});
    final existing = serverData[table]![id];
    if (ignoreDuplicates && existing != null) {
      return existing;
    }
    final nextVersion = ((existing?['version'] as num?)?.toInt() ?? 0) + 1;
    final stored = Map<String, dynamic>.from(payload)
      ..['version'] = payload.containsKey('version') ? nextVersion : null
      ..['updated_at'] = payload['updated_at'] ?? '2026-12-22T10:00:00.000Z';
    if (stored['version'] == null) stored.remove('version');
    serverData[table]![id] = stored;
    return stored;
  }

  @override
  Future<List<Map<String, dynamic>>> pullDelta(
    String table, {
    required String timestampColumn,
    required String sinceIso,
    int limit = 500,
    int offset = 0,
  }) async {
    if (offset > 0) return [];
    final rows = serverData[table]?.values.toList() ?? [];
    return rows;
  }

  @override
  Future<bool> refreshAuthSession() async => false;
}

void main() {
  late AppDatabase db;
  late FakeSyncRemote remote;
  late SyncEngine engine;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    remote = FakeSyncRemote();
    engine = SyncEngine(
      db: db,
      remote: remote,
      random: Random(0),
      nowUtc: () => DateTime.utc(2026, 12, 22, 10, 0),
    );
  });

  tearDown(() async {
    engine.dispose();
    await db.close();
  });

  test('outbox coalesces repeated edits and cancels unsynced create+delete', () async {
    await db.enqueueMutation(
      entityType: 'decks',
      entityId: 'd1',
      operation: 'upsert',
      payload: {'id': 'd1', 'title': 'First'},
      baseVersion: 0,
      isNewLocalRecord: true,
    );
    await db.enqueueMutation(
      entityType: 'decks',
      entityId: 'd1',
      operation: 'upsert',
      payload: {'id': 'd1', 'title': 'Second'},
      baseVersion: 1,
    );
    var rows = await db.select(db.syncOutbox).get();
    expect(rows.length, 1);
    expect(rows.single.baseVersion, 0);
    expect(rows.single.payloadJson, contains('Second'));

    await db.enqueueMutation(
      entityType: 'decks',
      entityId: 'd1',
      operation: 'soft_delete',
      payload: {'id': 'd1'},
      baseVersion: 1,
    );
    rows = await db.select(db.syncOutbox).get();
    expect(rows, isEmpty);
  });

  test('pushes parent entities before child entities (topological order)', () async {
    // Enqueue child BEFORE parent.
    await db.enqueueMutation(
      entityType: 'flashcards',
      entityId: 'card-1',
      operation: 'upsert',
      payload: {
        'id': 'card-1',
        'user_id': 'u1',
        'deck_id': 'deck-1',
        'front_text': 'Q',
        'back_text': 'A',
        'due_at': '2026-12-22T10:00:00.000Z',
        'created_at': '2026-12-22T10:00:00.000Z',
        'updated_at': '2026-12-22T10:00:00.000Z',
      },
      baseVersion: 0,
      isNewLocalRecord: true,
    );
    await db.enqueueMutation(
      entityType: 'decks',
      entityId: 'deck-1',
      operation: 'upsert',
      payload: {
        'id': 'deck-1',
        'user_id': 'u1',
        'title': 'Bio',
        'created_at': '2026-12-22T10:00:00.000Z',
        'updated_at': '2026-12-22T10:00:00.000Z',
      },
      baseVersion: 0,
      isNewLocalRecord: true,
    );

    await engine.syncNow();
    expect(remote.pushedOrder, ['decks:deck-1', 'flashcards:card-1']);
  });

  test('preserves conflict copy when server note version is newer', () async {
    remote.serverData['notes'] = {
      'n1': {
        'id': 'n1',
        'user_id': 'u1',
        'title': 'Chem Notes',
        'source_type': 'text',
        'raw_content': 'Server edited text',
        'version': 3,
        'created_at': '2026-12-22T08:00:00.000Z',
        'updated_at': '2026-12-22T09:50:00.000Z',
      },
    };

    await db.enqueueMutation(
      entityType: 'notes',
      entityId: 'n1',
      operation: 'upsert',
      payload: {
        'id': 'n1',
        'user_id': 'u1',
        'title': 'Chem Notes',
        'source_type': 'text',
        'raw_content': 'Offline edited text',
        'version': 1,
        'created_at': '2026-12-22T08:00:00.000Z',
        'updated_at': '2026-12-22T09:40:00.000Z',
      },
      baseVersion: 1,
      isNewLocalRecord: false,
    );

    await engine.syncNow();
    final notes = await db.select(db.localNotes).get();
    expect(notes.length, 2);
    expect(notes.any((n) => n.rawContent == 'Server edited text'), isTrue);
    expect(
      notes.any(
        (n) =>
            n.title == 'Chem Notes (Conflict Copy)' &&
            n.rawContent == 'Offline edited text',
      ),
      isTrue,
    );
  });

  test('isolates permanent failures without blocking other mutations', () async {
    remote.failPermanentlyForIds.add('bad-deck');

    await db.enqueueMutation(
      entityType: 'decks',
      entityId: 'bad-deck',
      operation: 'upsert',
      payload: {
        'id': 'bad-deck',
        'user_id': 'u1',
        'title': 'Bad',
        'created_at': '2026-12-22T10:00:00.000Z',
        'updated_at': '2026-12-22T10:00:00.000Z',
      },
      baseVersion: 0,
      isNewLocalRecord: true,
    );
    await db.enqueueMutation(
      entityType: 'decks',
      entityId: 'good-deck',
      operation: 'upsert',
      payload: {
        'id': 'good-deck',
        'user_id': 'u1',
        'title': 'Good',
        'created_at': '2026-12-22T10:00:00.000Z',
        'updated_at': '2026-12-22T10:00:00.000Z',
      },
      baseVersion: 0,
      isNewLocalRecord: true,
    );

    final status = await engine.syncNow();
    expect(status.failedCount, 1);
    expect(status.pendingCount, 0);
    expect(remote.serverData['decks']?.containsKey('good-deck'), isTrue);
  });

  test('computeBackoff grows exponentially and caps at 300 seconds', () {
    final b1 = engine.computeBackoff(1);
    final b2 = engine.computeBackoff(2);
    final b12 = engine.computeBackoff(12);
    expect(b1.inMilliseconds, inInclusiveRange(1600, 2400));
    expect(b2.inMilliseconds, inInclusiveRange(3200, 4800));
    expect(b12.inMilliseconds, lessThanOrEqualTo(300000));
  });
}
