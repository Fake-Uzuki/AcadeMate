import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/sync_engine.dart';
import '../../../core/money/money.dart';
import '../../../core/theme/theme_provider.dart';
import '../../budget/presentation/budget_providers.dart';
import '../data/auth_repository.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  Future<void> _updateProfile({
    String? displayName,
    String? currencyCode,
    int? weekStartDay,
    String? timezone,
  }) async {
    final db = ref.read(appDatabaseProvider).asData?.value;
    final user = ref.read(currentUserProvider);
    if (db == null || user == null) return;

    final nowIso = DateTime.now().toUtc().toIso8601String();
    await db.transaction(() async {
      final existing = await (db.select(db.localProfiles)
            ..where((t) => t.id.equals(user.id)))
          .getSingleOrNull();
      final nextName = (displayName ?? existing?.displayName ?? user.displayName).trim();
      final nextCurrency = (currencyCode ?? existing?.currencyCode ?? 'PHP').toUpperCase();
      final nextMinor = Money.defaultMinorUnitDigits(nextCurrency);
      final nextWeekStart = weekStartDay ?? existing?.weekStartDay ?? 1;
      final nextTimezone = timezone ?? existing?.timezone ?? 'UTC';
      final baseVersion = existing?.version ?? 0;
      final createdAt = existing?.createdAt ?? nowIso;

      await db.into(db.localProfiles).insertOnConflictUpdate(
            LocalProfilesCompanion.insert(
              id: user.id,
              displayName: Value(nextName.isEmpty ? 'Student' : nextName),
              avatarUrl: Value(existing?.avatarUrl),
              timezone: Value(nextTimezone),
              weekStartDay: Value(nextWeekStart),
              currencyCode: Value(nextCurrency),
              currencyMinorUnit: Value(nextMinor),
              pomodoroFocusSec: Value(existing?.pomodoroFocusSec ?? 1500),
              pomodoroShortBreakSec: Value(existing?.pomodoroShortBreakSec ?? 300),
              pomodoroLongBreakSec: Value(existing?.pomodoroLongBreakSec ?? 900),
              pomodoroSessionsBeforeLongBreak:
                  Value(existing?.pomodoroSessionsBeforeLongBreak ?? 4),
              pomodoroAutoStartBreaks:
                  Value(existing?.pomodoroAutoStartBreaks ?? false),
              pomodoroAutoStartFocus:
                  Value(existing?.pomodoroAutoStartFocus ?? false),
              version: Value(baseVersion + 1),
              createdAt: createdAt,
              updatedAt: nowIso,
            ),
          );

      await db.enqueueMutation(
        entityType: 'profiles',
        entityId: user.id,
        operation: 'upsert',
        baseVersion: baseVersion,
        isNewLocalRecord: existing == null,
        payload: {
          'id': user.id,
          'display_name': nextName.isEmpty ? 'Student' : nextName,
          'timezone': nextTimezone,
          'week_start_day': nextWeekStart,
          'currency_code': nextCurrency,
          'currency_minor_unit': nextMinor,
          'updated_at': nowIso,
        },
      );
    });

    ref.read(syncEngineProvider)?.scheduleSync();
    if (currencyCode != null && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Default currency set to $currencyCode. Existing records keep their original currency.',
          ),
        ),
      );
    }
  }

  Future<void> _editDisplayName(String current) async {
    final controller = TextEditingController(text: current);
    final updated = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Display Name'),
        content: TextField(
          controller: controller,
          autofocus: true,
          maxLength: 80,
          decoration: const InputDecoration(labelText: 'Name'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, controller.text.trim()),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    controller.dispose();
    if (updated != null && updated.isNotEmpty) {
      await _updateProfile(displayName: updated);
    }
  }

  Future<void> _signOut() async {
    final db = ref.read(appDatabaseProvider).asData?.value;
    final pending = db == null ? 0 : await db.getPendingOutboxCount();
    if (!mounted) return;

    if (pending > 0) {
      final confirm = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Unsynced changes'),
          content: Text(
            'You have $pending change(s) not synced to the cloud yet. '
            'Signing out will clear local data for this account.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Sign Out Anyway'),
            ),
          ],
        ),
      );
      if (confirm != true) return;
    }

    await ref.read(authRepositoryProvider).signOut();
    await wipeLocalUserData(db, ref.read(notificationServiceProvider));
    if (mounted) context.go('/login');
  }

  Future<void> _deleteAccount() async {
    final user = ref.read(currentUserProvider);
    if (user == null) return;

    final passwordController = TextEditingController();
    final confirmController = TextEditingController();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Account Permanently'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'This removes your profile, notes, uploaded files, flashcards, '
              'quizzes, Pomodoro logs, habits, and financial records forever.',
            ),
            const SizedBox(height: 12),
            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Confirm Password',
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: confirmController,
              decoration: const InputDecoration(
                labelText: 'Type DELETE to confirm',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(ctx).colorScheme.error,
            ),
            onPressed: () {
              final ok = confirmController.text.trim() == 'DELETE' &&
                  passwordController.text.isNotEmpty;
              Navigator.pop(ctx, ok);
            },
            child: const Text('Delete Forever'),
          ),
        ],
      ),
    );

    final password = passwordController.text;
    passwordController.dispose();
    confirmController.dispose();

    if (confirmed != true || !mounted) return;

    try {
      final repo = ref.read(authRepositoryProvider);
      await repo.reauthenticate(email: user.email, password: password);
      await repo.deleteAccount();
      final db = ref.read(appDatabaseProvider).asData?.value;
      await wipeLocalUserData(db, ref.read(notificationServiceProvider));
      if (mounted) context.go('/login');
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Delete failed: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(currentUserProvider);
    final profile = ref.watch(userProfileProvider).asData?.value;
    final themeMode = ref.watch(themeModeProvider);
    final syncStatus = ref.watch(syncStatusProvider).asData?.value ??
        const SyncStatus(kind: SyncStateKind.idle);
    final theme = Theme.of(context);

    final displayName = profile?.displayName ?? user?.displayName ?? 'Student';
    final currencyCode = profile?.currencyCode ?? 'PHP';
    final weekStartDay = profile?.weekStartDay ?? 1;
    final timezone = profile?.timezone ?? 'UTC';

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: ListTile(
              leading: CircleAvatar(
                child: Text(
                  displayName.isNotEmpty ? displayName[0].toUpperCase() : 'S',
                ),
              ),
              title: Text(displayName),
              subtitle: Text(user?.email ?? 'Not signed in'),
              trailing: IconButton(
                tooltip: 'Edit name',
                icon: const Icon(Icons.edit_outlined),
                onPressed: () => _editDisplayName(displayName),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text('Sync & Offline Data', style: theme.textTheme.titleSmall),
          const SizedBox(height: 8),
          Card(
            child: ListTile(
              leading: Icon(
                syncStatus.kind == SyncStateKind.syncing
                    ? Icons.sync
                    : syncStatus.kind == SyncStateKind.offline
                        ? Icons.cloud_off_outlined
                        : syncStatus.failedCount > 0
                            ? Icons.error_outline
                            : Icons.cloud_done_outlined,
              ),
              title: Text('Status: ${syncStatus.kind.name}'),
              subtitle: Text(
                '${syncStatus.pendingCount} pending · ${syncStatus.failedCount} failed',
              ),
              trailing: TextButton(
                onPressed: () => ref.read(syncEngineProvider)?.syncNow(),
                child: const Text('Sync Now'),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text('Preferences', style: theme.textTheme.titleSmall),
          const SizedBox(height: 8),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.palette_outlined),
                  title: const Text('Appearance'),
                  trailing: DropdownButton<ThemeMode>(
                    value: themeMode,
                    underline: const SizedBox.shrink(),
                    items: const [
                      DropdownMenuItem(
                        value: ThemeMode.system,
                        child: Text('System'),
                      ),
                      DropdownMenuItem(
                        value: ThemeMode.light,
                        child: Text('Light'),
                      ),
                      DropdownMenuItem(
                        value: ThemeMode.dark,
                        child: Text('Dark'),
                      ),
                    ],
                    onChanged: (mode) {
                      if (mode != null) {
                        ref.read(themeModeProvider.notifier).setThemeMode(mode);
                      }
                    },
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.currency_exchange),
                  title: const Text('Default Currency'),
                  subtitle: const Text('Existing transactions keep original code'),
                  trailing: DropdownButton<String>(
                    value: const ['PHP', 'USD', 'EUR', 'GBP', 'JPY']
                            .contains(currencyCode)
                        ? currencyCode
                        : 'PHP',
                    underline: const SizedBox.shrink(),
                    items: const [
                      DropdownMenuItem(value: 'PHP', child: Text('PHP (₱)')),
                      DropdownMenuItem(value: 'USD', child: Text('USD (\$)')),
                      DropdownMenuItem(value: 'EUR', child: Text('EUR (€)')),
                      DropdownMenuItem(value: 'GBP', child: Text('GBP (£)')),
                      DropdownMenuItem(value: 'JPY', child: Text('JPY (¥)')),
                    ],
                    onChanged: (val) {
                      if (val != null) _updateProfile(currencyCode: val);
                    },
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.calendar_today_outlined),
                  title: const Text('Week Starts On'),
                  trailing: DropdownButton<int>(
                    value: weekStartDay,
                    underline: const SizedBox.shrink(),
                    items: const [
                      DropdownMenuItem(value: 1, child: Text('Monday')),
                      DropdownMenuItem(value: 7, child: Text('Sunday')),
                    ],
                    onChanged: (val) {
                      if (val != null) _updateProfile(weekStartDay: val);
                    },
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.public),
                  title: const Text('Time Zone'),
                  trailing: Text(timezone),
                  onTap: () async {
                    final localTz = DateTime.now().timeZoneName;
                    await _updateProfile(timezone: localTz);
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Text('Account Lifecycle', style: theme.textTheme.titleSmall),
          const SizedBox(height: 8),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.logout),
                  title: const Text('Sign Out'),
                  onTap: _signOut,
                ),
                const Divider(height: 1),
                ListTile(
                  leading: Icon(
                    Icons.delete_forever_outlined,
                    color: theme.colorScheme.error,
                  ),
                  title: Text(
                    'Delete Account',
                    style: TextStyle(color: theme.colorScheme.error),
                  ),
                  subtitle: const Text('Requires password & DELETE confirmation'),
                  onTap: _deleteAccount,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
