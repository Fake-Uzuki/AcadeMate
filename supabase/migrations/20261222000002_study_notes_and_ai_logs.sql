-- Migration 02: Study notes, generated/edited summaries, and AI usage ledger

create table public.notes (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  title text not null check (char_length(trim(title)) between 1 and 160),
  subject text check (subject is null or char_length(subject) <= 80),
  source_type text not null check (source_type in ('text', 'pdf', 'image')),
  raw_content text check (raw_content is null or char_length(raw_content) <= 120000),
  storage_path text check (storage_path is null or char_length(storage_path) <= 512),
  mime_type text check (
    mime_type is null or mime_type in ('application/pdf', 'image/jpeg', 'image/png', 'image/webp')
  ),
  file_size_bytes bigint check (
    file_size_bytes is null or (file_size_bytes > 0 and file_size_bytes <= 10485760)
  ),
  extraction_status text not null default 'none'
    check (extraction_status in ('none', 'pending', 'ready', 'ocr_required', 'failed')),
  extraction_error text check (extraction_error is null or char_length(extraction_error) <= 300),
  language_code text not null default 'auto' check (char_length(language_code) between 2 and 12),
  version bigint not null default 1,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  deleted_at timestamptz,
  unique (id, user_id)
);

create index notes_user_updated_idx on public.notes (user_id, updated_at desc);
create index notes_user_active_idx on public.notes (user_id, created_at desc) where deleted_at is null;

create table public.note_summaries (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  note_id uuid not null,
  title text not null check (char_length(trim(title)) between 1 and 160),
  length_preset text not null check (length_preset in ('short', 'medium', 'detailed')),
  output_language text not null default 'auto' check (char_length(output_language) between 2 and 12),
  summary_markdown text not null check (char_length(trim(summary_markdown)) between 1 and 40000),
  key_concepts jsonb not null default '[]'::jsonb check (jsonb_typeof(key_concepts) = 'array'),
  takeaways jsonb not null default '[]'::jsonb check (jsonb_typeof(takeaways) = 'array'),
  is_edited boolean not null default false,
  model_used text,
  version bigint not null default 1,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  deleted_at timestamptz,
  foreign key (note_id, user_id) references public.notes(id, user_id) on delete cascade
);

create index note_summaries_note_user_idx on public.note_summaries (note_id, user_id);
create index note_summaries_user_updated_idx on public.note_summaries (user_id, updated_at desc);

-- Server-written telemetry & quota ledger (SELECT-only for authenticated users)
create table public.ai_usage_logs (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  note_id uuid references public.notes(id) on delete set null,
  request_id uuid not null unique,
  operation text not null
    check (operation in ('summarize', 'generate_flashcards', 'generate_quiz', 'bundle', 'ocr_extract')),
  provider text not null check (provider in ('gemini', 'openai')),
  model text not null,
  status text not null
    check (status in ('reserved', 'succeeded', 'failed', 'rejected_invalid_json', 'rate_limited')),
  prompt_tokens integer not null default 0 check (prompt_tokens >= 0),
  completion_tokens integer not null default 0 check (completion_tokens >= 0),
  estimated_cost_usd numeric(10,6) not null default 0 check (estimated_cost_usd >= 0),
  latency_ms integer check (latency_ms is null or latency_ms >= 0),
  error_code text,
  created_at timestamptz not null default now()
);

create index ai_usage_logs_user_created_idx on public.ai_usage_logs (user_id, created_at desc);
create index ai_usage_logs_note_idx on public.ai_usage_logs (note_id) where note_id is not null;
