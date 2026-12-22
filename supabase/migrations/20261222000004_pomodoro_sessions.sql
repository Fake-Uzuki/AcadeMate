-- Migration 04: Pomodoro sessions with duplicate prevention via client_session_id

create table public.pomodoro_sessions (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  client_session_id uuid not null,
  session_type text not null check (session_type in ('focus', 'short_break', 'long_break')),
  status text not null check (status in ('completed', 'skipped', 'cancelled')),
  subject text check (subject is null or char_length(subject) <= 80),
  note_id uuid,
  deck_id uuid,
  planned_duration_sec integer not null check (planned_duration_sec between 60 and 7200),
  actual_duration_sec integer not null check (actual_duration_sec between 0 and 14400),
  started_at timestamptz not null,
  ended_at timestamptz not null check (ended_at >= started_at),
  local_date date not null,
  timezone text not null check (char_length(timezone) between 1 and 64),
  created_at timestamptz not null default now(),
  deleted_at timestamptz,
  unique (user_id, client_session_id),
  foreign key (note_id, user_id) references public.notes(id, user_id) on delete set null (note_id),
  foreign key (deck_id, user_id) references public.decks(id, user_id) on delete set null (deck_id)
);

create index pomodoro_user_date_idx on public.pomodoro_sessions (user_id, local_date desc)
  where deleted_at is null;
create index pomodoro_note_user_idx on public.pomodoro_sessions (note_id, user_id) where note_id is not null;
create index pomodoro_deck_user_idx on public.pomodoro_sessions (deck_id, user_id) where deck_id is not null;
