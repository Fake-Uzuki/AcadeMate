import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/database/sync_engine.dart';
import '../../features/auth/data/auth_repository.dart';

class SyncStatusChip extends ConsumerWidget {
  const SyncStatusChip({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final status = ref.watch(syncStatusProvider).asData?.value ??
        const SyncStatus(kind: SyncStateKind.idle);
    final colors = Theme.of(context).colorScheme;

    final (icon, label, color) = switch (status.kind) {
      SyncStateKind.syncing => (Icons.sync, 'Syncing', colors.primary),
      SyncStateKind.offline => (
          Icons.cloud_off_outlined,
          status.pendingCount > 0 ? 'Offline (${status.pendingCount})' : 'Offline',
          colors.outline,
        ),
      SyncStateKind.authRequired => (
          Icons.lock_clock_outlined,
          'Sign in',
          colors.error,
        ),
      SyncStateKind.error => (
          Icons.error_outline,
          '${status.failedCount} issue(s)',
          colors.error,
        ),
      SyncStateKind.idle => (
          Icons.cloud_done_outlined,
          status.pendingCount > 0 ? '${status.pendingCount} queued' : 'Synced',
          Colors.green,
        ),
    };

    return Tooltip(
      message: status.lastError ?? label,
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () => ref.read(syncEngineProvider)?.syncNow(),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 16, color: color),
              const SizedBox(width: 4),
              Text(
                label,
                style: TextStyle(fontSize: 12, color: color),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ModulePlaceholderScreen extends StatelessWidget {
  const ModulePlaceholderScreen({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.features,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final List<String> features;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        actions: [
          const SyncStatusChip(),
          IconButton(
            tooltip: 'Settings',
            icon: const Icon(Icons.settings_outlined),
            onPressed: () => context.push('/settings'),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(icon, size: 40, color: theme.colorScheme.primary),
                  const SizedBox(height: 12),
                  Text(
                    title,
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 16),
                  ...features.map(
                    (f) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        children: [
                          Icon(
                            Icons.check_circle_outline,
                            size: 18,
                            color: theme.colorScheme.secondary,
                          ),
                          const SizedBox(width: 8),
                          Expanded(child: Text(f)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
