-- Migration 06: Categories, payment methods, monthly budgets, recurring rules, and transactions

create table public.expense_categories (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  name text not null check (char_length(trim(name)) between 1 and 50),
  kind text not null default 'expense' check (kind in ('expense', 'income', 'both')),
  icon text not null default 'category',
  color_hex text not null default '#6366F1' check (color_hex ~ '^#[0-9A-Fa-f]{6}$'),
  is_system_default boolean not null default false,
  archived_at timestamptz,
  version bigint not null default 1,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  deleted_at timestamptz,
  unique (id, user_id)
);

create unique index expense_categories_user_name_uidx
  on public.expense_categories (user_id, lower(trim(name)))
  where deleted_at is null;
create index expense_categories_user_updated_idx on public.expense_categories (user_id, updated_at desc);

create table public.payment_methods (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  name text not null check (char_length(trim(name)) between 1 and 50),
  method_type text not null check (method_type in ('cash', 'debit', 'credit', 'ewallet', 'bank_transfer', 'other')),
  is_default boolean not null default false,
  archived_at timestamptz,
  version bigint not null default 1,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  deleted_at timestamptz,
  unique (id, user_id)
);

create unique index payment_methods_user_name_uidx
  on public.payment_methods (user_id, lower(trim(name)))
  where deleted_at is null;
create index payment_methods_user_updated_idx on public.payment_methods (user_id, updated_at desc);

-- Monthly budgets: period_month is normalized to the 1st of the month (e.g. 2026-12-01)
-- category_id NULL = overall monthly budget; non-NULL = category-specific monthly budget
create table public.budgets (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  period_month date not null check (date_trunc('month', period_month)::date = period_month),
  category_id uuid,
  limit_amount_minor bigint not null check (limit_amount_minor > 0),
  currency_code text not null check (currency_code ~ '^[A-Z]{3}$'),
  alert_threshold_pct smallint not null default 80 check (alert_threshold_pct between 50 and 100),
  version bigint not null default 1,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  deleted_at timestamptz,
  foreign key (category_id, user_id) references public.expense_categories(id, user_id) on delete cascade
);

create unique index budgets_overall_month_uidx
  on public.budgets (user_id, period_month)
  where category_id is null and deleted_at is null;
create unique index budgets_category_month_uidx
  on public.budgets (user_id, period_month, category_id)
  where category_id is not null and deleted_at is null;
create index budgets_category_user_idx on public.budgets (category_id, user_id) where category_id is not null;
create index budgets_user_updated_idx on public.budgets (user_id, updated_at desc);

create table public.recurring_rules (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  transaction_type text not null default 'expense' check (transaction_type in ('expense', 'income')),
  category_id uuid not null,
  payment_method_id uuid,
  amount_minor bigint not null check (amount_minor > 0),
  currency_code text not null check (currency_code ~ '^[A-Z]{3}$'),
  title text not null check (char_length(trim(title)) between 1 and 120),
  frequency text not null check (frequency in ('daily', 'weekly', 'biweekly', 'monthly', 'yearly')),
  day_of_month smallint check (day_of_month is null or day_of_month between 1 and 31),
  next_run_date date not null,
  end_date date check (end_date is null or end_date >= next_run_date),
  auto_create boolean not null default true,
  is_active boolean not null default true,
  version bigint not null default 1,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  deleted_at timestamptz,
  unique (id, user_id),
  foreign key (category_id, user_id) references public.expense_categories(id, user_id) on delete cascade,
  foreign key (payment_method_id, user_id) references public.payment_methods(id, user_id) on delete set null (payment_method_id)
);

create index recurring_rules_user_due_idx on public.recurring_rules (user_id, next_run_date)
  where deleted_at is null and is_active = true;
create index recurring_rules_category_user_idx on public.recurring_rules (category_id, user_id);
create index recurring_rules_pm_user_idx on public.recurring_rules (payment_method_id, user_id) where payment_method_id is not null;

create table public.transactions (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  transaction_type text not null check (transaction_type in ('expense', 'income', 'refund', 'transfer')),
  category_id uuid,
  payment_method_id uuid,
  destination_payment_method_id uuid,
  refund_of_transaction_id uuid,
  recurring_rule_id uuid,
  recurring_occurrence_date date,
  amount_minor bigint not null check (amount_minor > 0),
  currency_code text not null check (currency_code ~ '^[A-Z]{3}$'),
  transaction_date date not null,
  merchant_or_title text not null check (char_length(trim(merchant_or_title)) between 1 and 120),
  note text check (note is null or char_length(note) <= 500),
  version bigint not null default 1,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  deleted_at timestamptz,
  unique (id, user_id),
  foreign key (category_id, user_id) references public.expense_categories(id, user_id) on delete cascade,
  foreign key (payment_method_id, user_id) references public.payment_methods(id, user_id) on delete set null (payment_method_id),
  foreign key (destination_payment_method_id, user_id) references public.payment_methods(id, user_id) on delete set null (destination_payment_method_id),
  foreign key (refund_of_transaction_id, user_id) references public.transactions(id, user_id) on delete set null (refund_of_transaction_id),
  foreign key (recurring_rule_id, user_id) references public.recurring_rules(id, user_id) on delete set null (recurring_rule_id),
  check (
    (transaction_type = 'transfer'
      and category_id is null
      and payment_method_id is not null
      and destination_payment_method_id is not null
      and payment_method_id <> destination_payment_method_id
      and refund_of_transaction_id is null)
    or
    (transaction_type in ('expense', 'income', 'refund')
      and category_id is not null
      and destination_payment_method_id is null
      and (transaction_type = 'refund' or refund_of_transaction_id is null))
  )
);

-- Prevent duplicate recurring occurrence generation across multiple devices
create unique index transactions_recurring_occurrence_uidx
  on public.transactions (recurring_rule_id, recurring_occurrence_date)
  where recurring_rule_id is not null;
create index transactions_user_date_idx on public.transactions (user_id, transaction_date desc)
  where deleted_at is null;
create index transactions_user_cat_date_idx on public.transactions (user_id, category_id, transaction_date desc)
  where deleted_at is null;
create index transactions_pm_user_idx on public.transactions (payment_method_id, user_id) where payment_method_id is not null;
create index transactions_dest_pm_user_idx on public.transactions (destination_payment_method_id, user_id) where destination_payment_method_id is not null;
create index transactions_refund_of_user_idx on public.transactions (refund_of_transaction_id, user_id) where refund_of_transaction_id is not null;
create index transactions_recurring_rule_user_idx on public.transactions (recurring_rule_id, user_id) where recurring_rule_id is not null;
create index transactions_user_updated_idx on public.transactions (user_id, updated_at desc);
