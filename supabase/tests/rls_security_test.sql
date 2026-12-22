-- AcadeMate RLS & Tenant Isolation Verification Test Suite
-- Run inside Supabase SQL Editor (wraps everything in BEGIN ... ROLLBACK so no test data persists).

begin;

do $$
declare
  v_user_a uuid := gen_random_uuid();
  v_user_b uuid := gen_random_uuid();
  v_note_a uuid := gen_random_uuid();
  v_deck_a uuid := gen_random_uuid();
  v_card_a uuid := gen_random_uuid();
  v_habit_a uuid := gen_random_uuid();
  v_budget_a uuid := gen_random_uuid();
  v_cat_a uuid;
  v_tx_a uuid := gen_random_uuid();
  v_cnt integer;
  v_updated integer;
  v_blocked boolean;
begin
  -- 1. Create two temporary auth users (triggers private.handle_new_user)
  insert into auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
  values
    (v_user_a, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', 'test_a_' || v_user_a || '@example.com', 'x', now(), '{}'::jsonb, '{"display_name":"Alice"}'::jsonb, now(), now()),
    (v_user_b, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', 'test_b_' || v_user_b || '@example.com', 'x', now(), '{}'::jsonb, '{"display_name":"Bob"}'::jsonb, now(), now());

  -- Verify signup bootstrap seeded profile, quotas, 7 categories, 4 payment methods
  select count(*) into v_cnt from public.profiles where id = v_user_a and display_name = 'Alice';
  if v_cnt <> 1 then raise exception 'FAIL: profile not seeded for User A'; end if;
  select count(*) into v_cnt from public.user_quotas where user_id = v_user_a;
  if v_cnt <> 1 then raise exception 'FAIL: user_quotas not seeded for User A'; end if;
  select count(*) into v_cnt from public.expense_categories where user_id = v_user_a;
  if v_cnt <> 7 then raise exception 'FAIL: expected 7 default categories, got %', v_cnt; end if;
  select count(*) into v_cnt from public.payment_methods where user_id = v_user_a;
  if v_cnt <> 4 then raise exception 'FAIL: expected 4 default payment methods, got %', v_cnt; end if;

  select id into v_cat_a from public.expense_categories where user_id = v_user_a and name = 'Food & Dining';

  -- 2. Act as User A and seed domain records
  perform set_config('request.jwt.claims', json_build_object('sub', v_user_a, 'role', 'authenticated')::text, true);
  set local role authenticated;

  insert into public.notes (id, user_id, title, source_type, raw_content)
  values (v_note_a, v_user_a, 'Alice Lecture 1', 'text', 'Photosynthesis converts light energy into chemical energy.');

  insert into public.decks (id, user_id, note_id, title)
  values (v_deck_a, v_user_a, v_note_a, 'Biology Deck');

  insert into public.flashcards (id, user_id, deck_id, front_text, back_text)
  values (v_card_a, v_user_a, v_deck_a, 'What is ATP?', 'Adenosine triphosphate');

  insert into public.habits (id, user_id, name, schedule_type)
  values (v_habit_a, v_user_a, 'Review Flashcards', 'daily');

  insert into public.budgets (id, user_id, period_month, category_id, limit_amount_minor, currency_code)
  values (v_budget_a, v_user_a, date_trunc('month', current_date)::date, v_cat_a, 500000, 'PHP');

  insert into public.transactions (id, user_id, transaction_type, category_id, amount_minor, currency_code, transaction_date, merchant_or_title)
  values (v_tx_a, v_user_a, 'expense', v_cat_a, 15050, 'PHP', current_date, 'Campus Cafeteria');

  -- Confirm User A sees budget summary with exact minor units
  select count(*) into v_cnt from public.v_monthly_budget_summary where budget_id = v_budget_a and net_spent_minor = 15050;
  if v_cnt <> 1 then raise exception 'FAIL: v_monthly_budget_summary did not compute 15050 for User A'; end if;

  -- Confirm User A cannot reassign user_id via UPDATE WITH CHECK
  v_blocked := false;
  begin
    update public.notes set user_id = v_user_b where id = v_note_a;
  exception when insufficient_privilege or check_violation then
    v_blocked := true;
  end;
  if not v_blocked then raise exception 'FAIL: User A reassigned note user_id'; end if;

  -- Confirm User A cannot UPDATE user_quotas
  v_blocked := false;
  begin
    update public.user_quotas set ai_daily_request_limit = 9999 where user_id = v_user_a;
  exception when insufficient_privilege then
    v_blocked := true;
  end;
  if not v_blocked then raise exception 'FAIL: User A updated user_quotas'; end if;

  -- Confirm category soft-delete guard blocks deleting category with active transaction
  v_blocked := false;
  begin
    update public.expense_categories set deleted_at = now() where id = v_cat_a;
  exception when foreign_key_violation then
    v_blocked := true;
  end;
  if not v_blocked then raise exception 'FAIL: category soft-delete guard did not block active category'; end if;

  -- 3. Switch to User B and verify complete isolation
  perform set_config('request.jwt.claims', json_build_object('sub', v_user_b, 'role', 'authenticated')::text, true);

  select count(*) into v_cnt from public.notes where id = v_note_a;
  if v_cnt <> 0 then raise exception 'FAIL: User B read User A note'; end if;
  select count(*) into v_cnt from public.decks where id = v_deck_a;
  if v_cnt <> 0 then raise exception 'FAIL: User B read User A deck'; end if;
  select count(*) into v_cnt from public.flashcards where id = v_card_a;
  if v_cnt <> 0 then raise exception 'FAIL: User B read User A flashcard'; end if;
  select count(*) into v_cnt from public.habits where id = v_habit_a;
  if v_cnt <> 0 then raise exception 'FAIL: User B read User A habit'; end if;
  select count(*) into v_cnt from public.budgets where id = v_budget_a;
  if v_cnt <> 0 then raise exception 'FAIL: User B read User A budget'; end if;
  select count(*) into v_cnt from public.transactions where id = v_tx_a;
  if v_cnt <> 0 then raise exception 'FAIL: User B read User A transaction'; end if;
  select count(*) into v_cnt from public.v_monthly_budget_summary where budget_id = v_budget_a;
  if v_cnt <> 0 then raise exception 'FAIL: User B read User A budget view'; end if;

  -- Confirm User B UPDATE affects 0 rows on User A note
  update public.notes set title = 'Hacked' where id = v_note_a;
  get diagnostics v_updated = row_count;
  if v_updated <> 0 then raise exception 'FAIL: User B updated User A note'; end if;

  -- Confirm User B cannot insert flashcard referencing User A deck (composite FK)
  v_blocked := false;
  begin
    insert into public.flashcards (user_id, deck_id, front_text, back_text)
    values (v_user_b, v_deck_a, 'Inject', 'Inject');
  exception when foreign_key_violation or insufficient_privilege then
    v_blocked := true;
  end;
  if not v_blocked then raise exception 'FAIL: User B injected flashcard into User A deck'; end if;

  -- 4. Switch to anon and verify zero access
  perform set_config('request.jwt.claims', json_build_object('role', 'anon')::text, true);
  set local role anon;

  v_blocked := false;
  begin
    perform 1 from public.notes limit 1;
  exception when insufficient_privilege then
    v_blocked := true;
  end;
  if not v_blocked then raise exception 'FAIL: anon accessed public.notes'; end if;

  raise notice 'PASS: All AcadeMate RLS, composite FK, quota, guard, and anon isolation checks passed!';
end $$;

rollback;
