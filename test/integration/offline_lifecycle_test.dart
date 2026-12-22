import 'dart:math';

import 'package:academate/core/database/app_database.dart';
import 'package:academate/core/database/sync_engine.dart';
import 'package:academate/core/services/monotonic_clock.dart';
import 'package:academate/features/budget/data/budget_repository.dart';
import 'package:academate/features/flashcards/data/flashcards_repository.dart';
import 'package:academate/features/flashcards/domain/sm2_scheduler.dart';
import 'package:academate/features/habits/data/habit_repository.dart';
import 'package:academate/features/pomodoro/data/pomodoro_repository.dart';
import 'package:academate/features/pomodoro/domain/pomodoro_engine.dart';
import 'package:academate/features/study_notes/data/study_notes_repository.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

class InMemorySupabaseRemote implements SyncRemoteClient {
  final Map<String, Map<String, Map<String, dynamic>>> tables = {};

  @override
  Future<Map<String, dynamic>?> fetchById(String table, String id) async =>
      tables[table]?[id];

  @override
  Future<Map<String, dynamic>> upsertRow(
    String table,
    Map<String, dynamic> payload, {
    bool ignoreDuplicates = false,
    String? onConflict,
  }) async {
    final key = (payload['id'] ?? payload['user_id']) as String;
    tables.putIfAbsent(table, () => {});
    final existing = tables[table]![key];
    if (ignoreDuplicates && existing != null) return existing;
    final stored = Map<String, dynamic>.from(payload);
    if (stored.containsKey('version')) {
      stored['version'] = ((existing?['version'] as num?)?.toInt() ?? 0) + 1;
    }
    tables[table]![key] = stored;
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
    return tables[table]?.values.toList() ?? [];
  }

  @override
  Future<bool> refreshAuthSession() async => false;
}

void main() {
  test('full offline lifecycle across all 5 modules syncs cleanly with zero duplicates', () async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    final remote = InMemorySupabaseRemote();
    final engine = SyncEngine(
      db: db,
      remote: remote,
      random: Random(0),
    );
    final clock = FakeMonotonicClock();

    const userId = 'u-lifecycle';
    final budgetRepo = BudgetRepository(db: db, userId: userId, syncEngine: engine);
    final habitRepo = HabitRepository(db: db, userId: userId, syncEngine: engine);
    final pomoRepo = PomodoroRepository(db: db, userId: userId, clock: clock, syncEngine: engine);
    final fcRepo = FlashcardsRepository(db: db, userId: userId, syncEngine: engine);
    final notesRepo = StudyNotesRepository(db: db, userId: userId, syncEngine: engine);

    // 1. Work across ALL 5 modules while offline
    await budgetRepo.seedLocalDefaultsIfEmpty();
    final cats = await budgetRepo.watchCategories().first;
    final food = cats.firstWhere((c) => c.name == 'Food & Dining');
    await budgetRepo.saveTransaction(
      transactionType: 'expense',
      amountMinor: 12000,
      currencyCode: 'PHP',
      transactionDate: '2026-12-22',
      merchantOrTitle: 'Lunch',
      categoryId: food.id,
    );

    final habitId = await habitRepo.saveHabit(name: 'Study', scheduleType: 'daily');
    final habit = (await habitRepo.watchHabits().first).singleWhere((h) => h.id == habitId);
    await habitRepo.checkIn(habit: habit, dateKey: '2026-12-22');

    await pomoRepo.startSession(sessionType: 'focus', plannedDurationSec: 1500);
    clock.advance(const Duration(minutes: 25));
    await pomoRepo.hydrateAndCheckCompletion(const PomodoroConfig());

    final deckId = await fcRepo.saveDeck(title: 'Midterm Deck');
    await fcRepo.saveCard(deckId: deckId, frontText: 'Q1', backText: 'A1');
    final card = (await fcRepo.watchCardsInDeck(deckId).first).single;
    await fcRepo.reviewCard(card: card, rating: Sm2Rating.good);

    await notesRepo.saveNote(
      title: 'Offline Lecture',
      sourceType: 'text',
      rawContent: 'Written offline in class with no Wi-Fi.',
    );

    // Confirm queued mutations exist while offline
    expect(await db.getPendingOutboxCount(), greaterThan(5));

    // 2. Reconnect and sync twice -> verify 0 pending, 0 failed, 0 duplicates
    final status1 = await engine.syncNow(isOnline: true);
    expect(status1.pendingCount, 0);
    expect(status1.failedCount, 0);

    final status2 = await engine.syncNow(isOnline: true);
    expect(status2.pendingCount, 0);
    expect(status2.failedCount, 0);

    expect(remote.tables['transactions']?.length, 1);
    expect(remote.tables['habits']?.length, 1);
    expect(remote.tables['habit_logs']?.length, 1);
    expect(remote.tables['pomodoro_sessions']?.length, 1);
    expect(remote.tables['decks']?.length, 1);
    expect(remote.tables['flashcards']?.length, 1);
    expect(remote.tables['flashcard_reviews']?.length, 1);
    expect(remote.tables['notes']?.length, 1);

    engine.dispose();
    await db.close();
  });
}
