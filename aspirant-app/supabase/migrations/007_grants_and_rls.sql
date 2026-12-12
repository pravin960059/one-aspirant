-- 007: Grants + Row Level Security so the app (anon/service_role) can read content
GRANT USAGE ON SCHEMA public TO anon, authenticated, service_role;

-- Content tables: public read for anon + authenticated
GRANT SELECT ON public.subjects TO anon, authenticated;
GRANT SELECT ON public.syllabus_topics TO anon, authenticated;
GRANT SELECT ON public.topic_study_pillars TO anon, authenticated;
GRANT SELECT ON public.questions TO anon, authenticated;
GRANT SELECT ON public.question_translations TO anon, authenticated;
GRANT SELECT ON public.question_options TO anon, authenticated;

-- service_role bypasses RLS but still needs explicit grants
GRANT ALL ON ALL TABLES IN SCHEMA public TO service_role;
GRANT ALL ON ALL SEQUENCES IN SCHEMA public TO service_role;
GRANT ALL ON ALL FUNCTIONS IN SCHEMA public TO service_role;

-- RLS: public read policies on content tables
ALTER TABLE public.subjects ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.syllabus_topics ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.topic_study_pillars ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.questions ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.question_translations ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.question_options ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "public read" ON public.subjects;
CREATE POLICY "public read" ON public.subjects FOR SELECT TO anon, authenticated USING (true);
DROP POLICY IF EXISTS "public read" ON public.syllabus_topics;
CREATE POLICY "public read" ON public.syllabus_topics FOR SELECT TO anon, authenticated USING (true);
DROP POLICY IF EXISTS "public read" ON public.topic_study_pillars;
CREATE POLICY "public read" ON public.topic_study_pillars FOR SELECT TO anon, authenticated USING (true);
DROP POLICY IF EXISTS "public read" ON public.questions;
CREATE POLICY "public read" ON public.questions FOR SELECT TO anon, authenticated USING (true);
DROP POLICY IF EXISTS "public read" ON public.question_translations;
CREATE POLICY "public read" ON public.question_translations FOR SELECT TO anon, authenticated USING (true);
DROP POLICY IF EXISTS "public read" ON public.question_options;
CREATE POLICY "public read" ON public.question_options FOR SELECT TO anon, authenticated USING (true);

-- User tables: owner-only access for authenticated users
ALTER TABLE public.user_profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.user_question_attempts ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.user_bookmarks ENABLE ROW LEVEL SECURITY;

GRANT SELECT, INSERT, UPDATE ON public.user_profiles TO authenticated;
GRANT SELECT, INSERT, DELETE ON public.user_question_attempts TO authenticated;
GRANT SELECT, INSERT, DELETE ON public.user_bookmarks TO authenticated;

DROP POLICY IF EXISTS "own profile" ON public.user_profiles;
CREATE POLICY "own profile" ON public.user_profiles FOR ALL TO authenticated USING (auth.uid() = id) WITH CHECK (auth.uid() = id);
DROP POLICY IF EXISTS "own attempts" ON public.user_question_attempts;
CREATE POLICY "own attempts" ON public.user_question_attempts FOR ALL TO authenticated USING (auth.uid() = user_id) WITH CHECK (auth.uid() = user_id);
DROP POLICY IF EXISTS "own bookmarks" ON public.user_bookmarks;
CREATE POLICY "own bookmarks" ON public.user_bookmarks FOR ALL TO authenticated USING (auth.uid() = user_id) WITH CHECK (auth.uid() = user_id);
