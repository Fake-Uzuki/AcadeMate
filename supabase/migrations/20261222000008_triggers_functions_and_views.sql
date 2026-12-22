-- Migration 08: Signup bootstrap trigger, version/soft-delete triggers, AI quota reservation RPC, and security_invoker views

-- Auto-create profile, default quotas, default categories, and default payment methods on signup
create or replace function private.handle_new_user()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  insert into public.profiles (id, display_name)
  values (
    new.id,
    coalesce(nullif(left(trim(new.raw_user_meta_data ->> 'display_name'), 80), ''), 'Student')
  );

  insert into public.user_quotas (user_id) values (new.id);

  insert into public.expense_categories (user_id, name, kind, icon, color_hex, is_system_default) values
    (new.id, 'Food & Dining',   'expense', 'restaurant',     '#EF4444', true),
    (new.id, 'Transportation',  'expense', 'directions_bus', '#F59E0B', true),
    (new.id, 'School & Books',  'expense', 'menu_book',      '#3B82F6', true),
    (new.id, 'Bills & Load',    'expense', 'receipt_long',   '#8B5CF6', true),
    (new.id, 'Personal & Fun',  'expense', 'sports_esports', '#EC4899', true),
    (new.id, 'Allowance',       'income',  'payments',       '#10B981', true),
    (new.id, 'Other',           'both',    'category',       '#6B7280', true);

  insert into public.payment_methods (user_id, name, method_type, is_default) values
    (new.id, 'Cash',          'cash',          true),
    (new.id, 'E-Wallet',      'ewallet',       false),
    (new.id, 'Debit Card',    'debit',         false),
    (new.id, 'Bank Transfer', 'bank_transfer', false);

  return new;
end;
$$;

revoke execute on function private.handle_new_user() from public, anon, authenticated;

create trigger on_auth_user_created
  after insert on auth.users
  for each row execute function private.handle_new_user();

-- Guard: prevent soft-deleting a category that is still referenced by active transactions
create or replace function private.guard_category_soft_delete()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  if new.deleted_at is not null and old.deleted_at is null then
    if exists (
      select 1 from public.transactions t
      where t.category_id = old.id and t.user_id = old.user_id and t.deleted_at is null
    ) then
      raise exception 'Category has active transactions; archive it instead of deleting.'
        using errcode = '23503';
    end if;
  end if;
  return new;
end;
$$;

revoke execute on function private.guard_category_soft_delete() from public, anon, authenticated;

create trigger trg_guard_category_soft_delete
  before update on public.expense_categories
  for each row execute function private.guard_category_soft_delete();

-- Attach touch_updated_at_and_version() BEFORE UPDATE on all 14 mutable versioned tables
do $$
declare
  tbl text;
  versioned_tables text[] := array[
    'profiles',
    'notes',
    'note_summaries',
    'decks',
    'flashcards',
    'quizzes',
    'quiz_questions',
    'habits',
    'habit_logs',
    'expense_categories',
    'payment_methods',
    'budgets',
    'recurring_rules',
    'transactions'
  ];
begin
  foreach tbl in array versioned_tables loop
    execute format(
      'create trigger %I before update on public.%I for each row execute function private.touch_updated_at_and_version()',
      'trg_' || tbl || '_touch_version', tbl
    );
  end loop;
end $$;

-- Atomic AI quota reservation & burst rate-limiting (called only by Edge Function service_role)
create or replace function private.reserve_ai_quota(
  p_user_id uuid,
  p_request_id uuid,
  p_operation text,
  p_provider text,
  p_model text,
  p_note_id uuid default null
)
returns table (
  allowed boolean,
  reason text,
  remaining_requests integer,
  remaining_tokens integer,
  log_id uuid
)
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_req_limit integer;
  v_tok_limit integer;
  v_existing_status text;
  v_burst_count integer;
  v_daily_reqs integer;
  v_daily_tokens integer;
  v_day_start timestamptz := date_trunc('day', now() at time zone 'utc') at time zone 'utc';
  v_log_id uuid;
begin
  -- Serialize quota checks per user to prevent concurrent burst bypass
  perform pg_advisory_xact_lock(hashtextextended(p_user_id::text, 42));

  select q.ai_daily_request_limit, q.ai_daily_token_limit
    into v_req_limit, v_tok_limit
  from public.user_quotas q
  where q.user_id = p_user_id;

  if v_req_limit is null then
    v_req_limit := 20;
    v_tok_limit := 150000;
  end if;

  -- Idempotency check on request_id
  select l.status into v_existing_status
  from public.ai_usage_logs l
  where l.request_id = p_request_id;

  if v_existing_status is not null then
    return query select false, 'DUPLICATE_REQUEST', 0, 0, null::uuid;
    return;
  end if;

  -- Burst limit: max 3 requests per rolling 60 seconds
  select count(*) into v_burst_count
  from public.ai_usage_logs l
  where l.user_id = p_user_id
    and l.created_at >= now() - interval '60 seconds'
    and l.status in ('reserved', 'succeeded');

  if v_burst_count >= 3 then
    return query select false, 'BURST_RATE_LIMITED', 0, 0, null::uuid;
    return;
  end if;

  -- Daily caps (rejected_invalid_json does not consume request cap, tokens still count for cost)
  select
    count(*) filter (where l.status in ('reserved', 'succeeded')),
    coalesce(sum(l.prompt_tokens + l.completion_tokens), 0)
    into v_daily_reqs, v_daily_tokens
  from public.ai_usage_logs l
  where l.user_id = p_user_id
    and l.created_at >= v_day_start;

  if v_daily_reqs >= v_req_limit then
    return query select false, 'DAILY_REQUEST_LIMIT', 0, greatest(0, v_tok_limit - v_daily_tokens)::integer, null::uuid;
    return;
  end if;

  if v_daily_tokens >= v_tok_limit then
    return query select false, 'DAILY_TOKEN_LIMIT', greatest(0, v_req_limit - v_daily_reqs)::integer, 0, null::uuid;
    return;
  end if;

  insert into public.ai_usage_logs (
    user_id, note_id, request_id, operation, provider, model, status
  ) values (
    p_user_id, p_note_id, p_request_id, p_operation, p_provider, p_model, 'reserved'
  ) returning id into v_log_id;

  return query select
    true,
    'OK',
    greatest(0, v_req_limit - v_daily_reqs - 1)::integer,
    greatest(0, v_tok_limit - v_daily_tokens)::integer,
    v_log_id;
end;
$$;

revoke execute on function private.reserve_ai_quota(uuid, uuid, text, text, text, uuid)
  from public, anon, authenticated;
grant execute on function private.reserve_ai_quota(uuid, uuid, text, text, text, uuid)
  to service_role;

-- Reporting view: monthly budget summary with security_invoker = true
create or replace view public.v_monthly_budget_summary
with (security_invoker = true) as
select
  b.id as budget_id,
  b.user_id,
  b.period_month,
  b.category_id,
  b.limit_amount_minor,
  b.currency_code,
  b.alert_threshold_pct,
  coalesce(sum(
    case
      when t.transaction_type = 'expense' then t.amount_minor
      when t.transaction_type = 'refund'  then -t.amount_minor
      else 0
    end
  ), 0)::bigint as net_spent_minor
from public.budgets b
left join public.transactions t
  on t.user_id = b.user_id
  and t.deleted_at is null
  and date_trunc('month', t.transaction_date)::date = b.period_month
  and (b.category_id is null or t.category_id = b.category_id)
where b.deleted_at is null
group by b.id;

grant select on public.v_monthly_budget_summary to authenticated;

-- Reporting view: per-user storage usage with security_invoker = true
create or replace view public.v_user_storage_usage
with (security_invoker = true) as
select
  n.user_id,
  count(*)::bigint as file_count,
  coalesce(sum(n.file_size_bytes), 0)::bigint as used_bytes
from public.notes n
where n.deleted_at is null
  and n.storage_path is not null
group by n.user_id;

grant select on public.v_user_storage_usage to authenticated;
