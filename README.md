# AcadeMate

Your all-in-one academic companion for **studying, focus, habits, and student finances**.

## Modules
- **AI Study Notes Summarizer** — Save text, PDF, or image notes; generate summaries, flashcards, and quizzes with preview-before-save (online via Supabase Edge Function + Gemini 2.5 Flash).
- **Flashcards & Quizzes** — Decks, manual & AI creation, duplication, drag reordering, SM-2 spaced repetition, MCQ / True-False / Short Answer quizzes, and accuracy history.
- **Pomodoro Study Timer** — Custom durations, background/lock-screen continuity, monotonic clock timing, restart recovery, and duplicate-safe session logs.
- **Habit Tracker** — Daily, selected-weekday, and weekly-target schedules, timezone-safe local-date streaks, undo check-ins, reminders, and archiving.
- **Expense & Budget Tracker** — Fixed-precision minor-unit accounting (`expense`, `income`, `refund`, `transfer`), custom categories, payment methods, recurring rules, and monthly budgets.

## Architecture
- **Frontend:** Flutter (Material 3, Feature-First, Riverpod, GoRouter)
- **Offline DB & Sync:** Drift (SQLite) per-user database + outbox queue with exponential backoff, coalescing, and conflict preservation
- **Backend:** Supabase (PostgreSQL with RLS & composite tenant FKs, Auth, Private Storage, Edge Functions)

## Setup
1. Copy `env.example.json` to `env.local.json` and fill in your Supabase URL and publishable key (`env.local.json` is gitignored):
   ```powershell
   Copy-Item env.example.json env.local.json
   ```
2. Install dependencies & run code generation:
   ```powershell
   flutter pub get
   dart run build_runner build --delete-conflicting-outputs
   ```
3. Run the app:
   ```powershell
   flutter run --dart-define-from-file=env.local.json
   ```
   Or on web:
   ```powershell
   flutter run -d chrome --dart-define-from-file=env.local.json
   ```
4. Verify:
   ```powershell
   flutter analyze
   flutter test
   ```
5. Full manual & live Supabase testing checklist: see [TESTING_GUIDE.md](TESTING_GUIDE.md).
