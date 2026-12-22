-- Migration 05: Habits and timezone-safe local-date habit logs

create table public.habits (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  name text not null check (char_length(trim(name)) between 1 and 100),
  description text check (description is null or char_length(description) <= 300),
  icon text not null default 'check_circle',
  color_hex text not null default '#10B981' check (color_hex ~ '^#[0-9A-Fa-f]{6}$'),
  schedule_type text not null check (schedule_type in ('daily', 'weekdays', 'weekly_target')),
  scheduled_weekdays smallint[], -- ISO 1=Mon..7=Sun
  weekly_target_count smallint check (weekly_target_count is null or weekly_target_count between 1 and 7),
  daily_target_count smallint not null default 1 check (daily_target_count between 1 and 99),
  reminder_time time,
  reminder_enabled boolean not null default false,
  start_date date not null default current_date,
  archived_at timestamptz,
  position integer not null default 0 check (position >= 0),
  version bigint not null default 1,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  deleted_at timestamptz,
  unique (id, user_id),
  check (
    (schedule_type = 'daily' and scheduled_weekdays is null and weekly_target_count is null)
    or
    (schedule_type = 'weekdays' and scheduled_weekdays is not null
      and cardinality(scheduled_weekdays) between 1 and 7
      and scheduled_weekdays <@ array[1,2,3,4,5,6,7]::smallint[]
      and weekly_target_count is null)
    or
    (schedule_type = 'weekly_target' and scheduled_weekdays is null
      and weekly_target_count between 1 and 7)
  )
);

create index habits_user_active_idx on public.habits (user_id, position)
  where deleted_at is null and archived_at is null;
create index habits_user_updated_idx on public.habits (user_id, updated_at desc);

create table public.habit_logs (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  habit_id uuid not null,
  log_date date not null, -- user local calendar date (YYYY-MM-DD)
  completed_count smallint not null default 1 check (completed_count between 0 and 99),
  is_completed boolean not null default true,
  note text check (note is null or char_length(note) <= 300),
  logged_at timestamptz not null default now(),
  version bigint not null default 1,
  updated_at timestamptz not null default now(),
  deleted_at timestamptz,
  unique (habit_id, log_date), -- prevents duplicate check-ins per day; undo soft-deletes this row
  foreign key (habit_id, user_id) references public.habits(id, user_id) on delete cascade
);

create index habit_logs_user_date_idx on public.habit_logs (user_id, log_date desc)
  where deleted_at is null;
create index habit_logs_habit_user_date_idx on public.habit_logs (habit_id, user_id, log_date desc);
create index habit_logs_user_updated_idx on public.habit_logs (user_id, updated_at desc);
