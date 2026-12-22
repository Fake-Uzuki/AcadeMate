import 'package:drift/drift.dart' hide Column;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/sync_status_chip.dart';
import '../../auth/data/auth_repository.dart';
import '../../budget/presentation/add_transaction_sheet.dart';
import '../../budget/presentation/budget_providers.dart';
import '../../habits/presentation/habit_providers.dart';
import '../../pomodoro/presentation/pomodoro_providers.dart';

final dueFlashcardsCountProvider = StreamProvider<int>((ref) {
  final db = ref.watch(appDatabaseProvider).asData?.value;
  final user = ref.watch(currentUserProvider);
  if (db == null || user == null) return Stream.value(0);
  final nowIso = DateTime.now().toUtc().toIso8601String();
  return (db.select(db.localFlashcards)
        ..where(
          (t) =>
              t.userId.equals(user.id) &
              t.deletedAt.isNull() &
              t.dueAt.isSmallerOrEqualValue(nowIso),
        ))
      .watch()
      .map((rows) => rows.length);
});

class HomeDashboardScreen extends ConsumerWidget {
  const HomeDashboardScreen({super.key});

  String _greeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning';
    if (hour < 17) return 'Good afternoon';
    return 'Good evening';
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final user = ref.watch(currentUserProvider);
    final profile = ref.watch(userProfileProvider).asData?.value;
    final displayName = profile?.displayName ?? user?.displayName ?? 'Student';

    final focusStats = ref.watch(todayFocusStatsProvider).asData?.value ??
        (minutes: 0, sessions: 0);
    final dueCards = ref.watch(dueFlashcardsCountProvider).asData?.value ?? 0;
    final habitSummary = ref.watch(dashboardHabitSummaryProvider);
    final financeSummary = ref.watch(monthlyFinanceSummaryProvider);
    final budgets = ref.watch(budgetProgressListProvider);
    final overallBudget = budgets.where((b) => b.isOverall).firstOrNull;
    final selectedMonth = ref.watch(selectedBudgetMonthProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('AcadeMate'),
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
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            '${_greeting()}, $displayName',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            "Here's your daily overview across study, focus, habits, and budget.",
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 20),

          GridView.count(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            childAspectRatio: 1.25,
            children: [
              _DashboardCard(
                icon: Icons.timer_rounded,
                iconColor: theme.colorScheme.primary,
                title: "Today's Focus",
                value: '${focusStats.minutes} min',
                subtitle: '${focusStats.sessions} completed',
                onTap: () => context.go('/focus'),
              ),
              _DashboardCard(
                icon: Icons.style_rounded,
                iconColor: Colors.indigo,
                title: 'Due Flashcards',
                value: '$dueCards',
                subtitle: dueCards == 0 ? 'All caught up!' : 'Ready to review',
                onTap: () => context.go('/study'),
              ),
              _DashboardCard(
                icon: Icons.check_circle_rounded,
                iconColor: theme.colorScheme.secondary,
                title: 'Habits Today',
                value:
                    '${habitSummary.completedTodayCount} / ${habitSummary.dueTodayCount}',
                subtitle: '${habitSummary.percentRounded}% complete',
                onTap: () => context.go('/habits'),
              ),
              _DashboardCard(
                icon: Icons.account_balance_wallet_rounded,
                iconColor: (overallBudget?.isExceeded ?? false)
                    ? theme.colorScheme.error
                    : (overallBudget?.isWarning ?? false)
                        ? Colors.orange
                        : Colors.teal,
                title: overallBudget != null ? 'Budget Left' : 'Spent (Month)',
                value: overallBudget != null
                    ? overallBudget.remaining.format()
                    : financeSummary.netSpent.format(),
                subtitle: overallBudget != null
                    ? '${overallBudget.percentRounded}% of ${overallBudget.limit.format()}'
                    : 'No overall cap set',
                onTap: () => context.go('/budget'),
              ),
            ],
          ),

          const SizedBox(height: 20),
          Text('Quick Actions', style: theme.textTheme.titleSmall),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ActionChip(
                avatar: const Icon(Icons.add_card, size: 18),
                label: const Text('Log Expense'),
                onPressed: () => AddTransactionSheet.show(
                  context,
                  defaultMonth: selectedMonth,
                ),
              ),
              ActionChip(
                avatar: const Icon(Icons.play_arrow_rounded, size: 18),
                label: const Text('Start Pomodoro'),
                onPressed: () => context.go('/focus'),
              ),
              ActionChip(
                avatar: const Icon(Icons.check_circle_outline, size: 18),
                label: const Text('Check Habits'),
                onPressed: () => context.go('/habits'),
              ),
              ActionChip(
                avatar: const Icon(Icons.menu_book_outlined, size: 18),
                label: const Text('Study Notes'),
                onPressed: () => context.go('/study'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DashboardCard extends StatelessWidget {
  const _DashboardCard({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.value,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final Color iconColor;
  final String title;
  final String value;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(icon, color: iconColor, size: 22),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      title,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
              Text(
                value,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                subtitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
