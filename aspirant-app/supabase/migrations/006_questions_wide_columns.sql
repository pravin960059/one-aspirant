-- ==============================================================================
-- Aspirant Platform - Migration 006: Wide columns on public.questions
-- The client app (src/types/index.ts) and migrations 003/004/005 use a wide
-- questions row (bilingual stems, options jsonb, explanations, duplicate
-- cluster stats). 001 created a normalized variant, so add the wide columns
-- here idempotently.
-- ==============================================================================

ALTER TABLE public.questions ADD COLUMN IF NOT EXISTS exam_name TEXT;
ALTER TABLE public.questions ADD COLUMN IF NOT EXISTS topic_slug TEXT;
ALTER TABLE public.questions ADD COLUMN IF NOT EXISTS subject_slug TEXT;
ALTER TABLE public.questions ADD COLUMN IF NOT EXISTS question_stem_ta TEXT;
ALTER TABLE public.questions ADD COLUMN IF NOT EXISTS question_stem_en TEXT;
ALTER TABLE public.questions ADD COLUMN IF NOT EXISTS options JSONB DEFAULT '[]'::jsonb;
ALTER TABLE public.questions ADD COLUMN IF NOT EXISTS correct_answer TEXT;
ALTER TABLE public.questions ADD COLUMN IF NOT EXISTS step_by_step_explanation_ta TEXT;
ALTER TABLE public.questions ADD COLUMN IF NOT EXISTS step_by_step_explanation_en TEXT;
ALTER TABLE public.questions ADD COLUMN IF NOT EXISTS is_verified BOOLEAN NOT NULL DEFAULT FALSE;
ALTER TABLE public.questions ADD COLUMN IF NOT EXISTS asked_count INT NOT NULL DEFAULT 1;
ALTER TABLE public.questions ADD COLUMN IF NOT EXISTS repeated_in TEXT[] DEFAULT ARRAY[]::TEXT[];

CREATE INDEX IF NOT EXISTS idx_questions_topic_slug ON public.questions(topic_slug);
CREATE INDEX IF NOT EXISTS idx_questions_subject_slug ON public.questions(subject_slug);
CREATE INDEX IF NOT EXISTS idx_questions_duplicate_cluster ON public.questions(duplicate_cluster_id) WHERE duplicate_cluster_id IS NOT NULL;
