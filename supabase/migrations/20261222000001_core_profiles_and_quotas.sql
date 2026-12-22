-- Migration 01: Core private schema, shared triggers helper, profiles, and server-managed quotas

create schema if not exists private;

-- Shared trigger function: bumps updated_at and version on every update
create or replace function private.touch_updated_at_and_version()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  new.updated_at := now();
  new.version := old.version + 1;
  return new;
end;
$$;

revoke execute on function private.touch_updated_at_and_version() from public, anon, authenticated;

create table public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  display_name text not null default 'Student'
    check (char_length(trim(display_name)) between 1 and 80),
  avatar_url text,
  timezone text not null default 'UTC'
    check (char_length(timezone) between 1 and 64),
  week_start_day smallint not null default 1
    check (week_start_day in (1, 7)), -- 1=Monday (ISO), 7=Sunday
  currency_code text not null default 'PHP'
    check (currency_code ~ '^[A-Z]{3}$'),
  currency_minor_unit smallint not null default 2
    check (currency_minor_unit between 0 and 3),
  pomodoro_focus_sec integer not null default 1500
    check (pomodoro_focus_sec between 300 and 7200),
  pomodoro_short_break_sec integer not null default 300
    check (pomodoro_short_break_sec between 60 and 1800),
  pomodoro_long_break_sec integer not null default 900
    check (pomodoro_long_break_sec between 300 and 3600),
  pomodoro_sessions_before_long_break smallint not null default 4
    check (pomodoro_sessions_before_long_break between 2 and 8),
  pomodoro_auto_start_breaks boolean not null default false,
  pomodoro_auto_start_focus boolean not null default false,
  version bigint not null default 1,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

-- Server-managed quotas (authenticated users can SELECT own row only; never INSERT/UPDATE/DELETE)
create table public.user_quotas (
  user_id uuid primary key references auth.users(id) on delete cascade,
  ai_daily_request_limit integer not null default 20 check (ai_daily_request_limit > 0),
  ai_daily_token_limit integer not null default 150000 check (ai_daily_token_limit > 0),
  storage_bytes_limit bigint not null default 104857600 check (storage_bytes_limit > 0), -- 100 MB
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
