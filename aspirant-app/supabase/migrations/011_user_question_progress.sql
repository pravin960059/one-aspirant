-- 011: Per-user spaced-repetition state (P3b)
-- Replaces the old behaviour where SM-2 values were computed per request
-- and thrown away. question_id is TEXT without FK (seed-served IDs),
-- matching user_bookmarks (see 010).
CREATE TABLE IF NOT EXISTS public.user_question_progress (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES public.user_profiles(id) ON DELETE CASCADE,
  question_id TEXT NOT NULL,
  easiness NUMERIC(4,2) NOT NULL DEFAULT 2.50,
  interval_days INT NOT NULL DEFAULT 0,
  repetitions INT NOT NULL DEFAULT 0,
  lapses INT NOT NULL DEFAULT 0,
  next_review_date DATE,
  mastered BOOLEAN NOT NULL DEFAULT FALSE,
  last_attempted_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  UNIQUE (user_id, question_id)
);

ALTER TABLE public.user_question_progress ENABLE ROW LEVEL SECURITY;

-- App server reads/writes via service_role only.
GRANT ALL ON public.user_question_progress TO service_role;
-- Authenticated users may read/update their own rows through PostgREST.
GRANT SELECT, INSERT, UPDATE ON public.user_question_progress TO authenticated;

DROP POLICY IF EXISTS "own progress" ON public.user_question_progress;
CREATE POLICY "own progress" ON public.user_question_progress
  FOR ALL TO authenticated
  USING (auth.uid() = user_id) WITH CHECK (auth.uid() = user_id);

CREATE INDEX IF NOT EXISTS idx_uqp_user_due
  ON public.user_question_progress (user_id, next_review_date)
  WHERE mastered = FALSE;
