# AcadeMate — Post-Implementation Testing Guide

This guide walks you through verifying **every layer** of AcadeMate: automated tests, live Supabase database security & Edge Functions, running on Android Emulator / Chrome Web, offline synchronization, and each of the 5 modules.

---

## 1. Automated Verification (Unit, Widget & Offline Integration)

```powershell
cd c:\Users\Cirunay\Desktop\Projects\Flutter\project_1\academate
flutter analyze
flutter test --timeout 60s
```

Expected:
- `flutter analyze` → `No issues found!`
- `flutter test` → **100% pass** covering:
  - `Money` exact minor-unit parsing/arithmetic (`test/unit/money_test.dart`)
  - Offline `SyncEngine` outbox coalescing, topological order, conflict copy preservation, backoff, permanent error isolation (`test/unit/sync_engine_test.dart`)
  - Budget accounting (`expense`, `refund`, `income`, `transfer`), monthly reset, recurring clamping & dedup, category archive guard (`test/unit/budget_test.dart`)
  - Habit local-date streaks (`daily`, `weekdays`, `weekly_target`), undo check-in, dashboard `due_today` formula (`test/unit/habit_streak_test.dart`)
  - Pomodoro monotonic clock immunity, reboot fallback, duplicate-free logging, skip threshold (`test/unit/pomodoro_test.dart`)
  - SM-2 spaced repetition, deck duplication, card reordering, quiz grading & missed retry (`test/unit/sm2_and_quiz_test.dart`)
  - AI JSON schema strict validation & failure handling (`test/unit/ai_models_test.dart`)
  - Widget tests for Auth, Shell, Budget, Habits, Pomodoro, Dashboard, Flashcards, and AI Preview (`test/widget/`)
  - End-to-end offline lifecycle across all 5 modules (`test/integration/offline_lifecycle_test.dart`)

---

## 2. One-Time Setup for Live AI Features (`GEMINI_API_KEY`)

The live Supabase project (**AcadeMate**, ref: `bernqvstqlacvpwehsxt`) already has:
- All **10 PostgreSQL migrations** applied (20 RLS-protected tables + `note-uploads` private bucket + least-privilege grants + quota RPCs)
- All **3 Edge Functions** deployed and `ACTIVE`:
  - `generate-study-aid`
  - `delete-account`
  - `cleanup-orphaned-uploads`

To enable live Gemini 2.5 Flash summarization, flashcard, and quiz generation:
1. Open the Supabase Edge Function Secrets page:  
   https://supabase.com/dashboard/project/bernqvstqlacvpwehsxt/functions/secrets
2. Add a secret named **`GEMINI_API_KEY`** with your Google AI Studio Gemini API key.
   *(Never put `GEMINI_API_KEY` inside `env.local.json` or Flutter code.)*

---

## 3. Running the App Locally

### Android Emulator (`Medium_Phone_API_37.0`)
```powershell
flutter emulators --launch Medium_Phone_API_37.0
cd c:\Users\Cirunay\Desktop\Projects\Flutter\project_1\academate
flutter run --dart-define-from-file=env.local.json
```

### Web (Chrome / Edge)
```powershell
cd c:\Users\Cirunay\Desktop\Projects\Flutter\project_1\academate
flutter run -d chrome --dart-define-from-file=env.local.json
```

> Make sure `env.local.json` exists locally (it is gitignored; see `env.example.json`).

---

## 4. Live Supabase Database Security Test

1. Open the SQL Editor in Supabase Dashboard:  
   https://supabase.com/dashboard/project/bernqvstqlacvpwehsxt/sql/new
2. Paste and run the contents of `supabase/tests/rls_security_test.sql`.
3. Confirm it finishes without errors (the script wraps everything in `BEGIN; ... ROLLBACK;`, so no test users or data remain).
4. Check **Advisors → Security** — confirm **0 security lints**.

---

## 5. Manual End-to-End Test Checklist

### A. Auth & Account Lifecycle
- [ ] Sign up with a new email + display name → verify `profiles`, `user_quotas`, 7 default `expense_categories`, and 4 default `payment_methods` appear in Supabase Table Editor.
- [ ] Sign out & sign back in → confirm local SQLite data syncs cleanly.
- [ ] Change Display Name, Default Currency, and Week Start Day in **Settings** → verify persisted after restart.
- [ ] *(Final test only)* **Settings → Delete Account** → enter password + type `DELETE` → confirm Storage folder, DB rows, and active session are wiped.

### B. Expense & Budget Tracker (`/budget`)
- [ ] Add an **Expense** (`₱150.50`), **Refund** (`₱50.25`), **Income** (`₱2,000.00`), and **Transfer** (Cash → E-Wallet).
  - Verify **Net Spent** = `₱100.25`, **Income** = `₱2,000.00`, **Cash Flow** = `+₱1,899.75`, and Transfer does NOT change spending or income.
- [ ] Set an Overall Monthly Budget → trigger 80% warning (orange) and 100% exceeded (red).
- [ ] Switch to previous/next month → confirm unused balance does NOT roll over; tap **Copy Last Month's Budgets**.
- [ ] Edit and delete a transaction → verify chart and totals update immediately.
- [ ] Try deleting a category used by an active transaction → verify blocked with message asking to Archive instead.
- [ ] Add a recurring rule (both Auto and Manual Confirm modes) → verify Manual shows a **Confirm** card and does not create duplicates.

### C. Habit Tracker (`/habits`)
- [ ] Create one `daily`, one `weekdays`, and one `weekly_target` habit.
- [ ] Check in and tap **Undo** → verify streak and dashboard `X / Y` ratio update accurately.
- [ ] Open Habit Detail → tap past days on the 35-day heatmap → verify streak recalculates deterministically.
- [ ] Archive a habit → confirm it disappears from Active/Today while staying visible in Archived with history intact.

### D. Pomodoro Timer (`/focus`) & Unified Dashboard (`/home`)
- [ ] Start a Focus session, minimize/lock the phone for 20 seconds, reopen → verify countdown stayed accurate.
- [ ] Change the phone's system clock forward by 2 hours while running → verify countdown is **unaffected** (monotonic clock).
- [ ] Test Pause, Resume, Skip (after > 60s logs `skipped`), and Cancel.
- [ ] Open **Home** tab → verify Focus minutes, Due Flashcards, Habits `X / Y`, and Budget Remaining update live.

### E. Flashcards & Quizzes (`/study` → Flashcards / Quizzes)
- [ ] Create a Deck manually, add 3 cards, drag to reorder, and **Duplicate** the deck → verify reset SM-2 state on copy.
- [ ] Review due cards using `Again`, `Hard`, `Good`, `Easy` → verify due count drops and review logs persist.
- [ ] Create a Quiz with `mcq`, `true_false`, and `short_answer` questions → take the quiz, intentionally miss 1 question, then tap **Retry Missed Question(s)**.

### F. AI Study Notes Summarizer (`/study` → Notes)
- [ ] Create a Text Note (≥ 50 chars) → tap **Summarize / Generate Cards & Quiz** → edit summary title and uncheck 1 flashcard in **AI Preview** → tap **Save Selected**.
- [ ] Upload a PDF (≤ 10 MB) and a lecture photo (≤ 10 MB).
- [ ] Test failure recovery: turn off internet (or upload a blurry image) → verify the uploaded note/file stays saved with a **Retry AI Generation** banner (no need to re-upload).
- [ ] Verify the **AI Quota** card decrements requests used and tracks estimated cost.

### G. Offline Sync Verification
- [ ] Enable Airplane Mode (or Chrome DevTools → Network → Offline).
- [ ] Log an expense, check in a habit, finish a short test note, and review a flashcard.
- [ ] Force-close and reopen the app while still offline → confirm all changes persist locally and the top sync chip shows `Offline (N)`.
- [ ] Reconnect internet → confirm chip returns to `Synced` and all rows appear in Supabase with zero duplicates.
