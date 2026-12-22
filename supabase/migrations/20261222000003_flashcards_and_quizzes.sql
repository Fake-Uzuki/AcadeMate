-- Migration 03: Flashcards (SM-2) and Quizzes (MCQ, True/False, Short Answer)

create table public.decks (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  note_id uuid,
  title text not null check (char_length(trim(title)) between 1 and 120),
  description text check (description is null or char_length(description) <= 500),
  subject text check (subject is null or char_length(subject) <= 80),
  color_hex text not null default '#4F46E5' check (color_hex ~ '^#[0-9A-Fa-f]{6}$'),
  version bigint not null default 1,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  deleted_at timestamptz,
  unique (id, user_id),
  foreign key (note_id, user_id) references public.notes(id, user_id) on delete set null (note_id)
);

create index decks_user_updated_idx on public.decks (user_id, updated_at desc);
create index decks_note_user_idx on public.decks (note_id, user_id) where note_id is not null;

create table public.flashcards (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  deck_id uuid not null,
  front_text text not null check (char_length(trim(front_text)) between 1 and 2000),
  back_text text not null check (char_length(trim(back_text)) between 1 and 4000),
  hint text check (hint is null or char_length(hint) <= 500),
  position integer not null default 0 check (position >= 0),
  source text not null default 'manual' check (source in ('manual', 'ai')),
  -- SM-2 Spaced Repetition state
  repetitions integer not null default 0 check (repetitions >= 0),
  lapses integer not null default 0 check (lapses >= 0),
  ease_factor numeric(4,2) not null default 2.50 check (ease_factor between 1.30 and 4.00),
  interval_days integer not null default 0 check (interval_days >= 0),
  learning_state text not null default 'new'
    check (learning_state in ('new', 'learning', 'review', 'relearning')),
  due_at timestamptz not null default now(),
  last_reviewed_at timestamptz,
  version bigint not null default 1,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  deleted_at timestamptz,
  unique (id, user_id),
  foreign key (deck_id, user_id) references public.decks(id, user_id) on delete cascade
);

create index flashcards_deck_user_idx on public.flashcards (deck_id, user_id);
create index flashcards_deck_pos_idx on public.flashcards (deck_id, position) where deleted_at is null;
create index flashcards_user_due_idx on public.flashcards (user_id, due_at) where deleted_at is null;
create index flashcards_user_updated_idx on public.flashcards (user_id, updated_at desc);

create table public.flashcard_reviews (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  flashcard_id uuid not null,
  deck_id uuid not null,
  rating text not null check (rating in ('again', 'hard', 'good', 'easy')),
  previous_interval_days integer not null check (previous_interval_days >= 0),
  new_interval_days integer not null check (new_interval_days >= 0),
  new_ease_factor numeric(4,2) not null check (new_ease_factor between 1.30 and 4.00),
  response_time_ms integer check (response_time_ms is null or response_time_ms >= 0),
  reviewed_at timestamptz not null default now(),
  foreign key (flashcard_id, user_id) references public.flashcards(id, user_id) on delete cascade,
  foreign key (deck_id, user_id) references public.decks(id, user_id) on delete cascade
);

create index flashcard_reviews_card_user_idx on public.flashcard_reviews (flashcard_id, user_id, reviewed_at desc);
create index flashcard_reviews_user_idx on public.flashcard_reviews (user_id, reviewed_at desc);
create index flashcard_reviews_deck_user_idx on public.flashcard_reviews (deck_id, user_id);

create table public.quizzes (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  note_id uuid,
  deck_id uuid,
  title text not null check (char_length(trim(title)) between 1 and 160),
  source text not null default 'manual' check (source in ('manual', 'ai')),
  version bigint not null default 1,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  deleted_at timestamptz,
  unique (id, user_id),
  foreign key (note_id, user_id) references public.notes(id, user_id) on delete set null (note_id),
  foreign key (deck_id, user_id) references public.decks(id, user_id) on delete set null (deck_id)
);

create index quizzes_user_updated_idx on public.quizzes (user_id, updated_at desc);
create index quizzes_note_user_idx on public.quizzes (note_id, user_id) where note_id is not null;
create index quizzes_deck_user_idx on public.quizzes (deck_id, user_id) where deck_id is not null;

create table public.quiz_questions (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  quiz_id uuid not null,
  question_type text not null check (question_type in ('mcq', 'true_false', 'short_answer')),
  prompt text not null check (char_length(trim(prompt)) between 1 and 2000),
  options jsonb,
  correct_option_index smallint,
  accepted_answers jsonb,
  explanation text check (explanation is null or char_length(explanation) <= 2000),
  position integer not null default 0 check (position >= 0),
  version bigint not null default 1,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  deleted_at timestamptz,
  unique (id, user_id),
  foreign key (quiz_id, user_id) references public.quizzes(id, user_id) on delete cascade,
  check (
    (question_type = 'mcq' and jsonb_typeof(options) = 'array' and jsonb_array_length(options) = 4
      and correct_option_index between 0 and 3 and accepted_answers is null)
    or
    (question_type = 'true_false' and jsonb_typeof(options) = 'array' and jsonb_array_length(options) = 2
      and correct_option_index in (0, 1) and accepted_answers is null)
    or
    (question_type = 'short_answer' and options is null and correct_option_index is null
      and jsonb_typeof(accepted_answers) = 'array' and jsonb_array_length(accepted_answers) >= 1)
  )
);

create index quiz_questions_quiz_user_idx on public.quiz_questions (quiz_id, user_id);
create index quiz_questions_quiz_pos_idx on public.quiz_questions (quiz_id, position) where deleted_at is null;
create index quiz_questions_user_updated_idx on public.quiz_questions (user_id, updated_at desc);

create table public.quiz_attempts (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  quiz_id uuid not null,
  total_questions integer not null check (total_questions > 0),
  correct_count integer not null check (correct_count >= 0 and correct_count <= total_questions),
  score_percent numeric(5,2) generated always as (
    round((correct_count::numeric / total_questions::numeric) * 100, 2)
  ) stored,
  duration_sec integer not null default 0 check (duration_sec >= 0),
  started_at timestamptz not null,
  completed_at timestamptz not null check (completed_at >= started_at),
  created_at timestamptz not null default now(),
  unique (id, user_id),
  foreign key (quiz_id, user_id) references public.quizzes(id, user_id) on delete cascade
);

create index quiz_attempts_quiz_user_idx on public.quiz_attempts (quiz_id, user_id, completed_at desc);
create index quiz_attempts_user_idx on public.quiz_attempts (user_id, completed_at desc);

create table public.quiz_attempt_answers (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  attempt_id uuid not null,
  question_id uuid not null,
  selected_option_index smallint,
  answer_text text check (answer_text is null or char_length(answer_text) <= 500),
  is_correct boolean not null,
  created_at timestamptz not null default now(),
  unique (attempt_id, question_id),
  foreign key (attempt_id, user_id) references public.quiz_attempts(id, user_id) on delete cascade,
  foreign key (question_id, user_id) references public.quiz_questions(id, user_id) on delete cascade
);

create index quiz_attempt_answers_attempt_user_idx on public.quiz_attempt_answers (attempt_id, user_id);
create index quiz_attempt_answers_question_user_idx on public.quiz_attempt_answers (question_id, user_id);
create index quiz_attempt_answers_user_idx on public.quiz_attempt_answers (user_id);
