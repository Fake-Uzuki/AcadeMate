import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../auth/data/auth_repository.dart';
import '../data/flashcards_repository.dart';

final flashcardsRepositoryProvider = Provider<FlashcardsRepository?>((ref) {
  final db = ref.watch(appDatabaseProvider).asData?.value;
  final user = ref.watch(currentUserProvider);
  if (db == null || user == null) return null;
  return FlashcardsRepository(
    db: db,
    userId: user.id,
    syncEngine: ref.watch(syncEngineProvider),
  );
});

final decksProvider = StreamProvider<List<LocalDeck>>((ref) {
  final repo = ref.watch(flashcardsRepositoryProvider);
  if (repo == null) return Stream.value(const []);
  return repo.watchDecks();
});

final allFlashcardsProvider = StreamProvider<List<LocalFlashcard>>((ref) {
  final repo = ref.watch(flashcardsRepositoryProvider);
  if (repo == null) return Stream.value(const []);
  return repo.watchAllCards();
});

final quizzesProvider = StreamProvider<List<LocalQuizze>>((ref) {
  final repo = ref.watch(flashcardsRepositoryProvider);
  if (repo == null) return Stream.value(const []);
  return repo.watchQuizzes();
});

final allQuizAttemptsProvider = StreamProvider<List<LocalQuizAttempt>>((ref) {
  final repo = ref.watch(flashcardsRepositoryProvider);
  if (repo == null) return Stream.value(const []);
  return repo.watchAllAttempts();
});
