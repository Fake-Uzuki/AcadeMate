import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/services/supabase_service.dart';
import '../../auth/data/auth_repository.dart';
import '../data/study_notes_repository.dart';

final studyNotesRepositoryProvider = Provider<StudyNotesRepository?>((ref) {
  final db = ref.watch(appDatabaseProvider).asData?.value;
  final user = ref.watch(currentUserProvider);
  if (db == null || user == null) return null;
  return StudyNotesRepository(
    db: db,
    userId: user.id,
    syncEngine: ref.watch(syncEngineProvider),
    supabaseClient: SupabaseService.clientOrNull,
  );
});

final notesProvider = StreamProvider<List<LocalNote>>((ref) {
  final repo = ref.watch(studyNotesRepositoryProvider);
  if (repo == null) return Stream.value(const []);
  return repo.watchNotes();
});

final aiUsageSummaryProvider = StreamProvider<
    ({
      int requestsToday,
      int dailyLimit,
      int tokensMonth,
      double costMonthUsd,
    })>((ref) {
  final repo = ref.watch(studyNotesRepositoryProvider);
  if (repo == null) {
    return Stream.value(
      (requestsToday: 0, dailyLimit: 20, tokensMonth: 0, costMonthUsd: 0.0),
    );
  }
  return repo.watchAiUsageSummary();
});
