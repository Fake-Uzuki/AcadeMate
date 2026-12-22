-- Migration 09: Explicitly revoke default privileges before least-privilege grants,
-- and add covering index for transactions_category_id_user_id_fkey.

revoke all on all tables in schema public from anon, authenticated;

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

grant select on public.v_monthly_budget_summary to authenticated;
grant select on public.v_user_storage_usage to authenticated;

-- Full covering index for composite FK (category_id, user_id) on public.transactions
create index if not exists transactions_cat_user_fk_idx
  on public.transactions (category_id, user_id);
