import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_provider.dart';
import 'features/auth/data/auth_repository.dart';
import 'features/pomodoro/presentation/pomodoro_providers.dart';

class AcadeMateApp extends ConsumerStatefulWidget {
  const AcadeMateApp({super.key});

  @override
  ConsumerState<AcadeMateApp> createState() => _AcadeMateAppState();
}

class _AcadeMateAppState extends ConsumerState<AcadeMateApp> {
  late final AppLifecycleListener _lifecycleListener;
  StreamSubscription<List<ConnectivityResult>>? _connectivitySub;

  @override
  void initState() {
    super.initState();
    _lifecycleListener = AppLifecycleListener(
      onResume: _onAppResumed,
    );
    try {
      _connectivitySub = Connectivity().onConnectivityChanged.listen((results) {
        final online = results.any((r) => r != ConnectivityResult.none);
        if (online) {
          ref.read(syncEngineProvider)?.syncNow(isOnline: true);
        }
      });
    } catch (_) {
      // Safe fallback in headless widget tests without connectivity channel.
    }
  }

  void _onAppResumed() {
    ref.read(syncEngineProvider)?.syncNow();
    final config = ref.read(pomodoroConfigProvider);
    ref.read(pomodoroRepositoryProvider)?.hydrateAndCheckCompletion(config);
  }

  @override
  void dispose() {
    _lifecycleListener.dispose();
    _connectivitySub?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeMode = ref.watch(themeModeProvider);
    final router = ref.watch(appRouterProvider);

    return MaterialApp.router(
      title: 'AcadeMate',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: themeMode,
      routerConfig: router,
    );
  }
}
