import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/data/auth_repository.dart';
import '../../features/auth/presentation/forgot_password_screen.dart';
import '../../features/auth/presentation/login_screen.dart';
import '../../features/auth/presentation/register_screen.dart';
import '../../features/auth/presentation/settings_screen.dart';
import '../../features/budget/presentation/budget_screen.dart';
import '../../features/budget/presentation/manage_categories_screen.dart';
import '../../features/budget/presentation/recurring_rules_screen.dart';
import '../widgets/sync_status_chip.dart';

class AppShellScaffold extends StatelessWidget {
  const AppShellScaffold({
    super.key,
    required this.navigationShell,
  });

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: (index) {
          navigationShell.goBranch(
            index,
            initialLocation: index == navigationShell.currentIndex,
          );
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book_rounded),
            label: 'Study',
          ),
          NavigationDestination(
            icon: Icon(Icons.timer_outlined),
            selectedIcon: Icon(Icons.timer_rounded),
            label: 'Focus',
          ),
          NavigationDestination(
            icon: Icon(Icons.check_circle_outline),
            selectedIcon: Icon(Icons.check_circle_rounded),
            label: 'Habits',
          ),
          NavigationDestination(
            icon: Icon(Icons.account_balance_wallet_outlined),
            selectedIcon: Icon(Icons.account_balance_wallet_rounded),
            label: 'Budget',
          ),
        ],
      ),
    );
  }
}

final appRouterProvider = Provider<GoRouter>((ref) {
  final user = ref.watch(currentUserProvider);

  return GoRouter(
    initialLocation: user == null ? '/login' : '/home',
    redirect: (context, state) {
      final isSignedIn = ref.read(currentUserProvider) != null;
      final path = state.matchedLocation;
      final isAuthRoute = path == '/login' ||
          path == '/register' ||
          path == '/forgot-password';

      if (!isSignedIn && !isAuthRoute) return '/login';
      if (isSignedIn && isAuthRoute) return '/home';
      return null;
    },
    routes: [
      GoRoute(
        path: '/login',
        builder: (_, _) => const LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        builder: (_, _) => const RegisterScreen(),
      ),
      GoRoute(
        path: '/forgot-password',
        builder: (_, _) => const ForgotPasswordScreen(),
      ),
      GoRoute(
        path: '/settings',
        builder: (_, _) => const SettingsScreen(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            AppShellScaffold(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/home',
                builder: (_, _) => const ModulePlaceholderScreen(
                  title: 'Home',
                  subtitle: 'Your unified daily AcadeMate dashboard.',
                  icon: Icons.home_rounded,
                  features: [
                    'Daily Pomodoro focus minutes',
                    'Due flashcards count',
                    'Habit completion ratio (X / Y)',
                    'Remaining monthly budget overview',
                  ],
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/study',
                builder: (_, _) => const ModulePlaceholderScreen(
                  title: 'Study',
                  subtitle: 'AI Notes Summarizer, Flashcards & Quizzes.',
                  icon: Icons.menu_book_rounded,
                  features: [
                    'Text, PDF & image note uploads',
                    'Gemini 2.5 Flash summaries with preview-before-save',
                    'SM-2 spaced repetition flashcard decks',
                    'MCQ, True/False & Short Answer quizzes',
                  ],
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/focus',
                builder: (_, _) => const ModulePlaceholderScreen(
                  title: 'Focus',
                  subtitle: 'Background-safe Pomodoro Study Timer.',
                  icon: Icons.timer_rounded,
                  features: [
                    'Custom focus & break durations',
                    'Monotonic clock accuracy across locks & restarts',
                    'Duplicate-safe session history',
                  ],
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/habits',
                builder: (_, _) => const ModulePlaceholderScreen(
                  title: 'Habits',
                  subtitle: 'Timezone-safe streaks & reminders.',
                  icon: Icons.check_circle_rounded,
                  features: [
                    'Daily, weekday & weekly-target schedules',
                    'Local-date streaks with undo support',
                    'Archive without losing history',
                  ],
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/budget',
                builder: (_, _) => const BudgetScreen(),
                routes: [
                  GoRoute(
                    path: 'categories',
                    builder: (_, _) => const ManageCategoriesScreen(),
                  ),
                  GoRoute(
                    path: 'recurring',
                    builder: (_, _) => const RecurringRulesScreen(),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ],
  );
});
