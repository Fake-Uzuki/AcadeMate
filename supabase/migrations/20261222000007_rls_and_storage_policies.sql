-- Migration 07: Grants, Row Level Security on all 20 tables, and private Storage bucket policies

-- Defense-in-depth: revoke all table privileges from anon
revoke all on all tables in schema public from anon;

-- Explicit per-table grants matching the RLS policy matrix
grant select, update on public.profiles to authenticated;
grant select on public.user_quotas, public.ai_usage_logs to authenticated;
grant select, insert, update on public.expense_categories, public.payment_methods to authenticated;
grant select, insert, update, delete on
  public.notes,
  public.note_summaries,
  public.decks,
  public.flashcards,
  public.flashcard_reviews,
  public.quizzes,
  public.quiz_questions,
  public.quiz_attempts,
  public.quiz_attempt_answers,
  public.pomodoro_sessions,
  public.habits,
  public.habit_logs,
  public.budgets,
  public.recurring_rules,
  public.transactions
to authenticated;

-- Enable RLS on all 20 tables
alter table public.profiles enable row level security;
alter table public.user_quotas enable row level security;
alter table public.notes enable row level security;
alter table public.note_summaries enable row level security;
alter table public.ai_usage_logs enable row level security;
alter table public.decks enable row level security;
alter table public.flashcards enable row level security;
alter table public.flashcard_reviews enable row level security;
alter table public.quizzes enable row level security;
alter table public.quiz_questions enable row level security;
alter table public.quiz_attempts enable row level security;
alter table public.quiz_attempt_answers enable row level security;
alter table public.pomodoro_sessions enable row level security;
alter table public.habits enable row level security;
alter table public.habit_logs enable row level security;
alter table public.expense_categories enable row level security;
alter table public.payment_methods enable row level security;
alter table public.budgets enable row level security;
alter table public.recurring_rules enable row level security;
alter table public.transactions enable row level security;

-- profiles (SELECT & UPDATE own row; INSERT by trigger; DELETE via account cascade)
create policy "profiles_select_own" on public.profiles
  for select to authenticated using ((select auth.uid()) = id);
create policy "profiles_update_own" on public.profiles
  for update to authenticated
  using ((select auth.uid()) = id)
  with check ((select auth.uid()) = id);

-- user_quotas (SELECT only; server-managed)
create policy "user_quotas_select_own" on public.user_quotas
  for select to authenticated using ((select auth.uid()) = user_id);

-- ai_usage_logs (SELECT only; written by Edge Function service_role)
create policy "ai_usage_logs_select_own" on public.ai_usage_logs
  for select to authenticated using ((select auth.uid()) = user_id);

-- expense_categories & payment_methods (SELECT, INSERT, UPDATE; NO DELETE to protect historical records)
create policy "expense_categories_select_own" on public.expense_categories
  for select to authenticated using ((select auth.uid()) = user_id);
create policy "expense_categories_insert_own" on public.expense_categories
  for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "expense_categories_update_own" on public.expense_categories
  for update to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);

create policy "payment_methods_select_own" on public.payment_methods
  for select to authenticated using ((select auth.uid()) = user_id);
create policy "payment_methods_insert_own" on public.payment_methods
  for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "payment_methods_update_own" on public.payment_methods
  for update to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);

-- Standard 4-policy ownership isolation across all remaining 15 user-owned tables
do $$
declare
  tbl text;
  tables text[] := array[
    'notes',
    'note_summaries',
    'decks',
    'flashcards',
    'flashcard_reviews',
    'quizzes',
    'quiz_questions',
    'quiz_attempts',
    'quiz_attempt_answers',
    'pomodoro_sessions',
    'habits',
    'habit_logs',
    'budgets',
    'recurring_rules',
    'transactions'
  ];
begin
  foreach tbl in array tables loop
    execute format(
      'create policy %I on public.%I for select to authenticated using ((select auth.uid()) = user_id)',
      tbl || '_select_own', tbl
    );
    execute format(
      'create policy %I on public.%I for insert to authenticated with check ((select auth.uid()) = user_id)',
      tbl || '_insert_own', tbl
    );
    execute format(
      'create policy %I on public.%I for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id)',
      tbl || '_update_own', tbl
    );
    execute format(
      'create policy %I on public.%I for delete to authenticated using ((select auth.uid()) = user_id)',
      tbl || '_delete_own', tbl
    );
  end loop;
end $$;

-- Private Storage bucket for uploaded PDFs and note images (max 10 MB per file)
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values (
  'note-uploads',
  'note-uploads',
  false,
  10485760,
  array['application/pdf', 'image/jpeg', 'image/png', 'image/webp']
)
on conflict (id) do update set
  public = excluded.public,
  file_size_limit = excluded.file_size_limit,
  allowed_mime_types = excluded.allowed_mime_types;

-- Path-scoped Storage policies: {user_id}/{note_id}/{uuid}.{ext}
-- Includes SELECT + INSERT + UPDATE + DELETE so upsert/replacement and deletion work securely.
create policy "note_uploads_select_own" on storage.objects
  for select to authenticated
  using (
    bucket_id = 'note-uploads'
    and (storage.foldername(name))[1] = (select auth.uid())::text
  );

create policy "note_uploads_insert_own" on storage.objects
  for insert to authenticated
  with check (
    bucket_id = 'note-uploads'
    and (storage.foldername(name))[1] = (select auth.uid())::text
  );

create policy "note_uploads_update_own" on storage.objects
  for update to authenticated
  using (
    bucket_id = 'note-uploads'
    and (storage.foldername(name))[1] = (select auth.uid())::text
  )
  with check (
    bucket_id = 'note-uploads'
    and (storage.foldername(name))[1] = (select auth.uid())::text
  );

create policy "note_uploads_delete_own" on storage.objects
  for delete to authenticated
  using (
    bucket_id = 'note-uploads'
    and (storage.foldername(name))[1] = (select auth.uid())::text
  );
