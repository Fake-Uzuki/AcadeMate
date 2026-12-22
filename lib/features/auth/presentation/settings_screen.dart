import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/database/sync_engine.dart';
import '../../../core/theme/theme_provider.dart';
import '../data/auth_repository.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  String _selectedCurrency = 'PHP';
  int _weekStartDay = 1; // 1 = Monday, 7 = Sunday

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
    final themeMode = ref.watch(themeModeProvider);
    final syncStatus = ref.watch(syncStatusProvider).asData?.value ??
        const SyncStatus(kind: SyncStateKind.idle);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: ListTile(
              leading: CircleAvatar(
                child: Text(
                  (user?.displayName.isNotEmpty ?? false)
                      ? user!.displayName[0].toUpperCase()
                      : 'S',
                ),
              ),
              title: Text(user?.displayName ?? 'Student'),
              subtitle: Text(user?.email ?? 'Not signed in'),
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
                  trailing: DropdownButton<String>(
                    value: _selectedCurrency,
                    underline: const SizedBox.shrink(),
                    items: const [
                      DropdownMenuItem(value: 'PHP', child: Text('PHP (₱)')),
                      DropdownMenuItem(value: 'USD', child: Text('USD (\$)')),
                      DropdownMenuItem(value: 'EUR', child: Text('EUR (€)')),
                      DropdownMenuItem(value: 'GBP', child: Text('GBP (£)')),
                      DropdownMenuItem(value: 'JPY', child: Text('JPY (¥)')),
                    ],
                    onChanged: (val) {
                      if (val != null) setState(() => _selectedCurrency = val);
                    },
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.calendar_today_outlined),
                  title: const Text('Week Starts On'),
                  trailing: DropdownButton<int>(
                    value: _weekStartDay,
                    underline: const SizedBox.shrink(),
                    items: const [
                      DropdownMenuItem(value: 1, child: Text('Monday')),
                      DropdownMenuItem(value: 7, child: Text('Sunday')),
                    ],
                    onChanged: (val) {
                      if (val != null) setState(() => _weekStartDay = val);
                    },
                  ),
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
