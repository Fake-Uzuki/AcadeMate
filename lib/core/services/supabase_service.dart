import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../config/env.dart';

/// Encrypted Supabase session storage backed by Keychain / Android Keystore.
class SecureSupabaseLocalStorage extends LocalStorage {
  SecureSupabaseLocalStorage({
    FlutterSecureStorage? storage,
    this.storageKey = 'academate_supabase_session',
  }) : _storage = storage ?? const FlutterSecureStorage();

  final FlutterSecureStorage _storage;
  final String storageKey;

  @override
  Future<void> initialize() async {}

  @override
  Future<bool> hasAccessToken() async {
    final value = await _storage.read(key: storageKey);
    return value != null && value.isNotEmpty;
  }

  @override
  Future<String?> accessToken() async {
    return _storage.read(key: storageKey);
  }

  @override
  Future<void> persistSession(String persistSessionString) async {
    await _storage.write(key: storageKey, value: persistSessionString);
  }

  @override
  Future<void> removePersistedSession() async {
    await _storage.delete(key: storageKey);
  }
}

class SupabaseService {
  const SupabaseService._();

  static bool _initialized = false;

  static bool get isInitialized => _initialized;

  static Future<void> initialize() async {
    if (_initialized || !Env.isSupabaseConfigured) return;

    await Supabase.initialize(
      url: Env.supabaseUrl,
      publishableKey: Env.supabasePublishableKey,
      authOptions: FlutterAuthClientOptions(
        localStorage: kIsWeb ? null : SecureSupabaseLocalStorage(),
        autoRefreshToken: true,
      ),
    );
    _initialized = true;
  }

  static SupabaseClient? get clientOrNull =>
      _initialized ? Supabase.instance.client : null;

  static Future<void> clearSecureSession() async {
    if (kIsWeb) return;
    const storage = FlutterSecureStorage();
    await storage.delete(key: 'academate_supabase_session');
  }
}
