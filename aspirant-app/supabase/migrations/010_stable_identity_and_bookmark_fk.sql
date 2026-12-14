-- 010: Stable identity + bookmark/attempt question FKs (P3a)
-- 1. One profile per phone number (email is already UNIQUE).
CREATE UNIQUE INDEX IF NOT EXISTS idx_user_profiles_phone_unique
  ON public.user_profiles (phone) WHERE phone IS NOT NULL;

-- 2. Questions are currently served from the server-side seed/bank, whose
--    IDs mostly do not exist in the `questions` table yet. The FKs on
--    question_id would reject nearly every bookmark/attempt insert.
--    Drop those two FKs (user_id FKs stay) until the DB question bank
--    is the single source of truth, at which point they can be restored.
ALTER TABLE public.user_bookmarks
  DROP CONSTRAINT IF EXISTS user_bookmarks_question_id_fkey;
ALTER TABLE public.user_question_attempts
  DROP CONSTRAINT IF EXISTS user_question_attempts_question_id_fkey;
