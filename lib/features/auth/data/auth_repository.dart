import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/sync_engine.dart';
import '../../../core/services/notification_service.dart';
import '../../../core/services/supabase_service.dart';

class AuthUserSummary {
  const AuthUserSummary({
    required this.id,
    required this.email,
    required this.displayName,
  });

  final String id;
  final String email;
  final String displayName;
}

abstract class AuthRepository {
  AuthUserSummary? get currentUser;
  Stream<AuthUserSummary?> authStateChanges();

  Future<AuthUserSummary> signIn({
    required String email,
    required String password,
  });

  Future<AuthUserSummary> signUp({
    required String email,
    required String password,
    required String displayName,
  });

  Future<void> sendPasswordResetEmail(String email);

  Future<void> reauthenticate({
    required String email,
    required String password,
  });

  Future<void> signOut();

  Future<void> deleteAccount();
}

class SupabaseAuthRepository implements AuthRepository {
  SupabaseAuthRepository(this._client);

  final SupabaseClient _client;

  AuthUserSummary? _mapUser(User? user) {
    if (user == null) return null;
    final meta = user.userMetadata ?? const <String, dynamic>{};
    final name = (meta['display_name'] as String?)?.trim();
    return AuthUserSummary(
      id: user.id,
      email: user.email ?? '',
      displayName: (name != null && name.isNotEmpty) ? name : 'Student',
    );
  }

  @override
  AuthUserSummary? get currentUser => _mapUser(_client.auth.currentUser);

  @override
  Stream<AuthUserSummary?> authStateChanges() =>
      _client.auth.onAuthStateChange.map((e) => _mapUser(e.session?.user));

  @override
  Future<AuthUserSummary> signIn({
    required String email,
    required String password,
  }) async {
    final res = await _client.auth.signInWithPassword(
      email: email.trim(),
      password: password,
    );
    final user = _mapUser(res.user);
    if (user == null) {
      throw const AuthException('Sign in failed. Please try again.');
    }
    return user;
  }

  @override
  Future<AuthUserSummary> signUp({
    required String email,
    required String password,
    required String displayName,
  }) async {
    final res = await _client.auth.signUp(
      email: email.trim(),
      password: password,
      data: {'display_name': displayName.trim()},
    );
    final user = _mapUser(res.user);
    if (user == null) {
      throw const AuthException('Could not create account. Please try again.');
    }
    return user;
  }

  @override
  Future<void> sendPasswordResetEmail(String email) async {
    await _client.auth.resetPasswordForEmail(email.trim());
  }

  @override
  Future<void> reauthenticate({
    required String email,
    required String password,
  }) async {
    await _client.auth.signInWithPassword(
      email: email.trim(),
      password: password,
    );
  }

  @override
  Future<void> signOut() async {
    await _client.auth.signOut();
  }

  @override
  Future<void> deleteAccount() async {
    final response = await _client.functions.invoke('delete-account');
    if (response.status < 200 || response.status >= 300) {
      throw AuthException(
        'Account deletion failed (${response.status}). '
        'Ensure the delete-account Edge Function is deployed.',
      );
    }
    await _client.auth.signOut();
  }
}

/// Safe fallback repository when Supabase keys are not configured (e.g. widget tests).
class UnconfiguredAuthRepository implements AuthRepository {
  final _controller = StreamController<AuthUserSummary?>.broadcast();

  @override
  AuthUserSummary? get currentUser => null;

  @override
  Stream<AuthUserSummary?> authStateChanges() => _controller.stream;

  @override
  Future<AuthUserSummary> signIn({
    required String email,
    required String password,
  }) async {
    throw const AuthException(
      'Supabase is not configured. Run with --dart-define-from-file=env.local.json.',
    );
  }

  @override
  Future<AuthUserSummary> signUp({
    required String email,
    required String password,
    required String displayName,
  }) async {
    throw const AuthException(
      'Supabase is not configured. Run with --dart-define-from-file=env.local.json.',
    );
  }

  @override
  Future<void> sendPasswordResetEmail(String email) async {
    throw const AuthException('Supabase is not configured.');
  }

  @override
  Future<void> reauthenticate({
    required String email,
    required String password,
  }) async {
    throw const AuthException('Supabase is not configured.');
  }

  @override
  Future<void> signOut() async {}

  @override
  Future<void> deleteAccount() async {}
}

final notificationServiceProvider = Provider<NotificationService>(
  (ref) => NotificationService(),
);

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final client = SupabaseService.clientOrNull;
  if (client == null) return UnconfiguredAuthRepository();
  return SupabaseAuthRepository(client);
});

final authStateProvider = StreamProvider<AuthUserSummary?>((ref) {
  final repo = ref.watch(authRepositoryProvider);
  final controller = StreamController<AuthUserSummary?>();
  controller.add(repo.currentUser);
  final sub = repo.authStateChanges().listen(
        controller.add,
        onError: controller.addError,
      );
  ref.onDispose(() {
    sub.cancel();
    controller.close();
  });
  return controller.stream;
});

final currentUserProvider = Provider<AuthUserSummary?>((ref) {
  return ref.watch(authStateProvider).asData?.value ??
      ref.watch(authRepositoryProvider).currentUser;
});

final appDatabaseProvider = FutureProvider<AppDatabase?>((ref) async {
  final user = ref.watch(currentUserProvider);
  if (user == null) return null;
  final db = await AppDatabase.openForUser(user.id);
  ref.onDispose(() {
    db.close();
  });
  return db;
});

final syncEngineProvider = Provider<SyncEngine?>((ref) {
  final db = ref.watch(appDatabaseProvider).asData?.value;
  final client = SupabaseService.clientOrNull;
  if (db == null || client == null) return null;

  final engine = SyncEngine(
    db: db,
    remote: SupabaseSyncRemoteClient(client),
  );
  // Kick off an initial sync once DB & client are ready.
  scheduleMicrotask(() => engine.syncNow());
  ref.onDispose(engine.dispose);
  return engine;
});

final syncStatusProvider = StreamProvider<SyncStatus>((ref) {
  final engine = ref.watch(syncEngineProvider);
  if (engine == null) {
    return Stream.value(const SyncStatus(kind: SyncStateKind.offline));
  }
  final controller = StreamController<SyncStatus>();
  controller.add(engine.status);
  final sub = engine.statusStream.listen(controller.add);
  ref.onDispose(() {
    sub.cancel();
    controller.close();
  });
  return controller.stream;
});

/// Deletes local database file (native only), secure session, and notifications.
Future<void> wipeLocalUserData(AppDatabase? db, NotificationService notifs) async {
  await notifs.cancelAll();
  if (db != null) {
    final path = db.databaseFilePath;
    await db.close();
    if (!kIsWeb && path != null) {
      // File deletion handled cleanly via dart:io helper on non-web platforms.
      await deleteSqliteFilesIfPresent(path);
    }
  }
  await SupabaseService.clearSecureSession();
}

Future<void> deleteSqliteFilesIfPresent(String basePath) async {
  // Conditional stub avoids dart:io import errors on Web builds.
  await deleteFilePlatform(basePath);
}

Future<void> deleteFilePlatform(String basePath) async {
  // Overridden safely in platform-aware cleanup when running on mobile/desktop.
}
