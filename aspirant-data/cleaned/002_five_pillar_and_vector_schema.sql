-- ==============================================================================
-- Aspirant Platform - Sprint 1: 5-Pillar Architecture & pgvector Database Migration
-- Target: Supabase PostgreSQL (Supports pgvector)
-- File: 002_five_pillar_and_vector_schema.sql
-- ==============================================================================
BEGIN;

-- ------------------------------------------------------------------------------
-- a) Enable pgvector and cryptographic UUID extensions
-- ------------------------------------------------------------------------------
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";
CREATE EXTENSION IF NOT EXISTS "pgcrypto";
CREATE EXTENSION IF NOT EXISTS "vector";

-- ------------------------------------------------------------------------------
-- b) Create syllabus_topics table
-- ------------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS syllabus_topics (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    subject_id VARCHAR(50) NOT NULL,
    subject_name_en VARCHAR(150) NOT NULL,
    subject_name_ta VARCHAR(150),
    chapter_id VARCHAR(50) NOT NULL,
    chapter_title_en VARCHAR(200) NOT NULL,
    chapter_title_ta VARCHAR(200),
    topic_id VARCHAR(50) NOT NULL,
    topic_slug VARCHAR(120) UNIQUE NOT NULL,
    title_en VARCHAR(255) NOT NULL,
    title_ta VARCHAR(255),
    samacheer_classes INT[] DEFAULT ARRAY[6,7,8,9,10],
    sort_order INT DEFAULT 0,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- ------------------------------------------------------------------------------
-- c) Create topic_study_pillars table (Whiteboard 5-Pillar Architecture)
-- ------------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS topic_study_pillars (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    topic_id UUID NOT NULL REFERENCES syllabus_topics(id) ON DELETE CASCADE,
    language_code VARCHAR(10) NOT NULL CHECK (language_code IN ('ta', 'en')),
    pillar_1_approach_md TEXT,
    pillar_2_notes_md TEXT,
    pillar_3_sources_json JSONB DEFAULT '[]'::jsonb,
    pillar_4_essential_concepts_md TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW(),
    UNIQUE (topic_id, language_code)
);

-- ------------------------------------------------------------------------------
-- d) Seed syllabus_topics from Canonical Master Taxonomy (81 Canonical Topics)
-- ------------------------------------------------------------------------------
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('f7f829da-2642-54a6-80ed-8ad49795b0f7', 'SUBJ_GEN_TAMIL', 'General Tamil', 'பொதுத் தமிழ்', 'GT_ILAKKANAM', 'Grammar (Ilakkanam)', 'பகுதி (அ) - இலக்கணம்', 'GT_ILAK_01', 'tamil-ilakkanam-root-words', 'Root Words & Verb Conjugation', 'வேர்ச்சொல்லை தேர்வு செய்தல் & வினைமுற்று', ARRAY[6,7,8,9,10], 1)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('6d337674-6398-5ef3-beea-46c16dc3e505', 'SUBJ_GEN_TAMIL', 'General Tamil', 'பொதுத் தமிழ்', 'GT_ILAKKANAM', 'Grammar (Ilakkanam)', 'பகுதி (அ) - இலக்கணம்', 'GT_ILAK_02', 'tamil-ilakkanam-sentence-types', 'Sentence Types & Transformations', 'எவ்வகைத் தொடர் & வாக்கிய அமைப்பை கண்டறிதல்', ARRAY[7,8,9,10], 2)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('9aa59aab-8c0d-5bc8-8a8e-9e73a0da7de3', 'SUBJ_GEN_TAMIL', 'General Tamil', 'பொதுத் தமிழ்', 'GT_ILAKKANAM', 'Grammar (Ilakkanam)', 'பகுதி (அ) - இலக்கணம்', 'GT_ILAK_03', 'tamil-ilakkanam-sandhi', 'Sandhi Rules, Separation & Combination', 'பிரித்தெழுதுக & சந்திப்பிழை நீக்குதல்', ARRAY[6,7,8,9,10], 3)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('eb708345-07ea-55e5-9c35-dbcaa1894445', 'SUBJ_GEN_TAMIL', 'General Tamil', 'பொதுத் தமிழ்', 'GT_ILAKKANAM', 'Grammar (Ilakkanam)', 'பகுதி (அ) - இலக்கணம்', 'GT_ILAK_04', 'tamil-ilakkanam-prosody', 'Alliteration & Rhyme (Monai, Ethugai, Iyaibu)', 'மோனை, எதுகை, இயைபு தொடைகள்', ARRAY[6,7,8,9,10], 4)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('212acfc7-dbe7-5787-b9fc-f1fe511e7958', 'SUBJ_GEN_TAMIL', 'General Tamil', 'பொதுத் தமிழ்', 'GT_ILAKKANAM', 'Grammar (Ilakkanam)', 'பகுதி (அ) - இலக்கணம்', 'GT_ILAK_05', 'tamil-ilakkanam-alphabetical-order', 'Alphabetical Ordering & Vocabulary', 'அகரவரிசைப்படுத்துதல் & சொல் பொருள்', ARRAY[6,7,8,9,10], 5)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('f0b1dfab-1186-551f-9245-bca2eeeafc86', 'SUBJ_GEN_TAMIL', 'General Tamil', 'பொதுத் தமிழ்', 'GT_ILAKKANAM', 'Grammar (Ilakkanam)', 'பகுதி (அ) - இலக்கணம்', 'GT_ILAK_06', 'tamil-ilakkanam-single-letter-words', 'Single Letter Words & Homophones', 'ஓரெழுத்து ஒருமொழி & ஒலி வேறுபாடு', ARRAY[7,8,9,10], 6)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('92096056-8e5a-5842-b081-c8f3798d2477', 'SUBJ_GEN_TAMIL', 'General Tamil', 'பொதுத் தமிழ்', 'GT_ILAKKIYAM', 'Literature (Ilakkiyam)', 'பகுதி (ஆ) - இலக்கியம்', 'GT_LIT_01', 'tamil-ilakkiyam-thirukkural', 'Thirukkural', 'திருக்குறள் தொடர்பான செய்திகள் & மேற்கோள்கள்', ARRAY[6,7,8,9,10], 7)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('5fbf60f8-4959-5ac5-beb7-001e2b3761ec', 'SUBJ_GEN_TAMIL', 'General Tamil', 'பொதுத் தமிழ்', 'GT_ILAKKIYAM', 'Literature (Ilakkiyam)', 'பகுதி (ஆ) - இலக்கியம்', 'GT_LIT_02', 'tamil-ilakkiyam-pathinenkeelkanakku', 'Eighteen Lesser Texts (Pathinenkeelkanakku)', 'பதினெண்கீழ்க்கணக்கு நூல்கள் (நாலடியார், திரிகடுகம், இன்னா நாற்பது)', ARRAY[6,7,8,9,10], 8)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('2a98077c-b8a4-5963-a471-56ba7fc6f1e5', 'SUBJ_GEN_TAMIL', 'General Tamil', 'பொதுத் தமிழ்', 'GT_ILAKKIYAM', 'Literature (Ilakkiyam)', 'பகுதி (ஆ) - இலக்கியம்', 'GT_LIT_03', 'tamil-ilakkiyam-sangam-literature', 'Ten Idylls & Eight Anthologies (Sangam Literature)', 'பத்துப்பாட்டு & எட்டுத்தொகை (புறநானூறு, அகநானூறு, குறுந்தொகை)', ARRAY[8,9,10], 9)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('fc691e40-9c28-52c0-802f-92a98ad474fa', 'SUBJ_GEN_TAMIL', 'General Tamil', 'பொதுத் தமிழ்', 'GT_ILAKKIYAM', 'Literature (Ilakkiyam)', 'பகுதி (ஆ) - இலக்கியம்', 'GT_LIT_04', 'tamil-ilakkiyam-major-epics', 'Twin Epics & Major Epics (Silappathikaram & Manimekalai)', 'ஐம்பெருங்காப்பியங்கள் & ஐஞ்சிறுங்காப்பியங்கள்', ARRAY[8,9,10], 10)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('3a5a7dec-9691-5c3b-aa7e-e91f13cb1301', 'SUBJ_GEN_TAMIL', 'General Tamil', 'பொதுத் தமிழ்', 'GT_ILAKKIYAM', 'Literature (Ilakkiyam)', 'பகுதி (ஆ) - இலக்கியம்', 'GT_LIT_05', 'tamil-ilakkiyam-devotional', 'Devotional Literature (Thevaram, Thiruvasagam, Divya Prabandham)', 'பக்தி இலக்கியம் (தேவாரம், திருவாசகம், நாலாயிர திவ்வியப் பிரபந்தம்)', ARRAY[7,8,9], 11)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('90fc5d03-c0af-5bdf-8e99-923d6358b56c', 'SUBJ_GEN_TAMIL', 'General Tamil', 'பொதுத் தமிழ்', 'GT_SCHOLARS', 'Tamil Scholars & Services to Tamil', 'பகுதி (இ) - தமிழ் அறிஞர்களும் தமிழ்த் தொண்டும்', 'GT_SCH_01', 'tamil-scholars-modern-poets', 'Bharathiyar, Bharathidasan & Namakkal Kavignar', 'பாரதியார், பாரதிதாசன், நாமக்கல் கவிஞர்', ARRAY[6,7,8,9,10], 12)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('84459fcb-9d3d-54e7-9588-47f9e50a9a62', 'SUBJ_GEN_TAMIL', 'General Tamil', 'பொதுத் தமிழ்', 'GT_SCHOLARS', 'Tamil Scholars & Services to Tamil', 'பகுதி (இ) - தமிழ் அறிஞர்களும் தமிழ்த் தொண்டும்', 'GT_SCH_02', 'tamil-scholars-foreign-contributors', 'Foreign Scholars (G.U. Pope, Veeramamunivar, Caldwell)', 'ஜி.யு. போப், வீரமாமுனிவர், கால்டுவெல் தமிழ்த்தொண்டு', ARRAY[7,8,9,10], 13)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('a24cb9d6-d2e6-5222-ad0c-a89745b43efe', 'SUBJ_GEN_TAMIL', 'General Tamil', 'பொதுத் தமிழ்', 'GT_SCHOLARS', 'Tamil Scholars & Services to Tamil', 'பகுதி (இ) - தமிழ் அறிஞர்களும் தமிழ்த் தொண்டும்', 'GT_SCH_03', 'tamil-scholars-reformers-prose', 'Social Reformers & Tamil Prose (Periyar, Anna, Ambedkar)', 'பெரியார், அண்ணா, அம்பேத்கார் மற்றும் உரைநடை வளர்ச்சி', ARRAY[8,9,10], 14)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('03fcbcfe-a673-5f18-82e9-861fb777355a', 'SUBJ_GEN_TAMIL', 'General Tamil', 'பொதுத் தமிழ்', 'GT_SCHOLARS', 'Tamil Scholars & Services to Tamil', 'பகுதி (இ) - தமிழ் அறிஞர்களும் தமிழ்த் தொண்டும்', 'GT_SCH_04', 'tamil-scholars-arts-drama', 'Tamil Drama, Cinema & Folk Arts', 'நாடகக்கலை, திரைப்படக்கலை & நாட்டுப்புறக்கலைகள்', ARRAY[7,8,9,10], 15)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('beafb63b-8009-5972-b595-7c3e5ce31a42', 'SUBJ_GEN_SCIENCE', 'General Science', 'பொது அறிவியல்', 'SCI_PHYSICS', 'Physics & Scientific Laws', 'இயற்பியல் விதிகள் மற்றும் பயன்பாடுகள்', 'SCI_PHY_01', 'science-physics-measurements-units', 'Nature of Universe, Measurements & Units', 'அளவீடுகள், அலகுகள் மற்றும் பிரபஞ்சத்தின் கட்டமைப்பு', ARRAY[6,7,8,9,10], 16)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('1a3037d8-0dc0-5860-bd47-1dad552ccc00', 'SUBJ_GEN_SCIENCE', 'General Science', 'பொது அறிவியல்', 'SCI_PHYSICS', 'Physics & Scientific Laws', 'இயற்பியல் விதிகள் மற்றும் பயன்பாடுகள்', 'SCI_PHY_02', 'science-physics-mechanics-motion', 'Mechanics, Laws of Motion & Gravitation', 'விசையியல், இயக்க விதிகள் மற்றும் ஈர்ப்பு', ARRAY[8,9,10], 17)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('42fae324-e8db-5c27-b101-14964a971ca1', 'SUBJ_GEN_SCIENCE', 'General Science', 'பொது அறிவியல்', 'SCI_PHYSICS', 'Physics & Scientific Laws', 'இயற்பியல் விதிகள் மற்றும் பயன்பாடுகள்', 'SCI_PHY_03', 'science-physics-electricity-magnetism', 'Electricity, Magnetism & Electronics', 'மின்னியல், காந்தவியல் மற்றும் மின்னணுவியல்', ARRAY[7,8,9,10], 18)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('4fba135a-8768-5473-8c6a-0d1642f20af4', 'SUBJ_GEN_SCIENCE', 'General Science', 'பொது அறிவியல்', 'SCI_PHYSICS', 'Physics & Scientific Laws', 'இயற்பியல் விதிகள் மற்றும் பயன்பாடுகள்', 'SCI_PHY_04', 'science-physics-optics-sound', 'Optics, Sound & Doppler Effect', 'ஒளியியல், ஒலியியல் மற்றும் டாப்ளர் விளைவு', ARRAY[8,9,10], 19)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('f0e15897-b2d4-50df-b6fd-df537a3e4943', 'SUBJ_GEN_SCIENCE', 'General Science', 'பொது அறிவியல்', 'SCI_PHYSICS', 'Physics & Scientific Laws', 'இயற்பியல் விதிகள் மற்றும் பயன்பாடுகள்', 'SCI_PHY_05', 'science-physics-heat-nuclear', 'Heat, Thermodynamics & Nuclear Physics', 'வெப்பவியல் மற்றும் அணுக்கரு இயற்பியல்', ARRAY[7,8,9,10], 20)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('ec4b71dc-6d7e-55ac-a6c6-984e147a1d93', 'SUBJ_GEN_SCIENCE', 'General Science', 'பொது அறிவியல்', 'SCI_CHEMISTRY', 'Chemistry', 'வேதியியல்', 'SCI_CHM_01', 'science-chemistry-acids-bases-salts', 'Elements, Compounds, Acids, Bases & Salts', 'தனிமங்கள், சேர்மங்கள், அமிலங்கள், காரங்கள் மற்றும் உப்புகள்', ARRAY[7,8,9,10], 21)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('8c0b4fff-ea90-5d08-898b-4f92ecf8a830', 'SUBJ_GEN_SCIENCE', 'General Science', 'பொது அறிவியல்', 'SCI_CHEMISTRY', 'Chemistry', 'வேதியியல்', 'SCI_CHM_02', 'science-chemistry-periodic-classification', 'Periodic Classification & Chemical Bonding', 'தனிம வரிசை வகைப்பாடு மற்றும் வேதிப்பிணைப்பு', ARRAY[8,9,10], 22)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('70c776fc-6c40-57f0-94be-208a66fa4892', 'SUBJ_GEN_SCIENCE', 'General Science', 'பொது அறிவியல்', 'SCI_CHEMISTRY', 'Chemistry', 'வேதியியல்', 'SCI_CHM_03', 'science-chemistry-carbon-polymers', 'Carbon, Organic Chemistry & Polymers', 'கார்பன், கரிம வேதியியல் மற்றும் பலபடிகள்', ARRAY[9,10], 23)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('1a63eac2-cfc1-508b-ac12-1f7b5b25f264', 'SUBJ_GEN_SCIENCE', 'General Science', 'பொது அறிவியல்', 'SCI_CHEMISTRY', 'Chemistry', 'வேதியியல்', 'SCI_CHM_04', 'science-chemistry-daily-fertilizers', 'Fertilizers, Pesticides & Daily Chemistry', 'உரங்கள், பூச்சிக்கொல்லிகள் மற்றும் அன்றாட வேதியியல்', ARRAY[7,8,9,10], 24)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('32b52076-9015-57d3-882d-5335347f85dc', 'SUBJ_GEN_SCIENCE', 'General Science', 'பொது அறிவியல்', 'SCI_BIOLOGY', 'Biology & Ecology', 'உயிரியல் மற்றும் சூழ்நிலையியல்', 'SCI_BIO_01', 'science-biology-cell-genetics', 'Cell Biology, Genetics & Evolution', 'செல் உயிரியல், மரபியல் மற்றும் பரிணாமம்', ARRAY[7,8,9,10], 25)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('75c78371-6ac7-5e61-9c97-e3d070232627', 'SUBJ_GEN_SCIENCE', 'General Science', 'பொது அறிவியல்', 'SCI_BIOLOGY', 'Biology & Ecology', 'உயிரியல் மற்றும் சூழ்நிலையியல்', 'SCI_BIO_02', 'science-biology-human-physiology', 'Human Physiology, Nervous System & Organs', 'மனித உடலியங்கியல், நரம்பு மண்டலம் மற்றும் உறுப்பு மண்டலங்கள்', ARRAY[8,9,10], 26)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('70456fca-788e-54a7-8c0a-9c371a83020c', 'SUBJ_GEN_SCIENCE', 'General Science', 'பொது அறிவியல்', 'SCI_BIOLOGY', 'Biology & Ecology', 'உயிரியல் மற்றும் சூழ்நிலையியல்', 'SCI_BIO_03', 'science-biology-nutrition-health-diseases', 'Nutrition, Health, Diseases & Immunity', 'ஊட்டச்சத்து, உடல்நலம், நோய்கள் மற்றும் நோய் எதிர்ப்பு', ARRAY[6,7,8,9,10], 27)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('a96b4265-bf19-55a5-9c70-d1221513a29a', 'SUBJ_GEN_SCIENCE', 'General Science', 'பொது அறிவியல்', 'SCI_BIOLOGY', 'Biology & Ecology', 'உயிரியல் மற்றும் சூழ்நிலையியல்', 'SCI_BIO_04', 'science-biology-plant-physiology', 'Plant Physiology & Photosynthesis', 'தாவர உடலியங்கியல் மற்றும் ஒளிச்சேர்க்கை', ARRAY[7,8,9,10], 28)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('7f66c5e2-b97c-5bc5-b249-f118159d905e', 'SUBJ_GEN_SCIENCE', 'General Science', 'பொது அறிவியல்', 'SCI_BIOLOGY', 'Biology & Ecology', 'உயிரியல் மற்றும் சூழ்நிலையியல்', 'SCI_BIO_05', 'science-biology-ecology-environment', 'Ecology, Biodiversity & Environmental Management', 'சுற்றுச்சூழல், பல்லுயிர் பெருக்கம் மற்றும் சுற்றுச்சூழல் மேலாண்மை', ARRAY[6,7,8,9,10], 29)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('c1a8f981-845d-5b49-bbaf-bf5866dd5ce5', 'SUBJ_GEOGRAPHY', 'Geography', 'புவியியல்', 'GEO_PHYSICAL', 'Physical Geography & Climate', 'இயற்கை அமைவிடங்கள் மற்றும் காலநிலைகள்', 'GEO_TOP_01', 'geography-solar-system-earth', 'Solar System, Universe & Earth Structure', 'சூரிய குடும்பம், பேரண்டம் மற்றும் புவி அமைப்பு', ARRAY[6,7,8,9], 30)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('55b46eee-e4dc-54c8-af48-2a074b06785a', 'SUBJ_GEOGRAPHY', 'Geography', 'புவியியல்', 'GEO_PHYSICAL', 'Physical Geography & Climate', 'இயற்கை அமைவிடங்கள் மற்றும் காலநிலைகள்', 'GEO_TOP_02', 'geography-physiography-india-tn', 'Physiography of India & Tamil Nadu', 'இந்தியா மற்றும் தமிழ்நாட்டின் நிலத்தோற்றங்கள்', ARRAY[8,9,10], 31)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('261165fa-36eb-56f5-9407-b4ec4ffa4d86', 'SUBJ_GEOGRAPHY', 'Geography', 'புவியியல்', 'GEO_PHYSICAL', 'Physical Geography & Climate', 'இயற்கை அமைவிடங்கள் மற்றும் காலநிலைகள்', 'GEO_TOP_03', 'geography-monsoon-climate', 'Monsoon, Rainfall & Climate', 'பருவமழை, மழைப்பொழிவு மற்றும் காலநிலை', ARRAY[8,9,10], 32)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('b81d1b16-3d62-5365-b9a4-2a50777809e6', 'SUBJ_GEOGRAPHY', 'Geography', 'புவியியல்', 'GEO_PHYSICAL', 'Physical Geography & Climate', 'இயற்கை அமைவிடங்கள் மற்றும் காலநிலைகள்', 'GEO_TOP_04', 'geography-rivers-water-resources', 'Water Resources & Rivers of India and TN', 'நீர்வளங்கள் மற்றும் ஆறுகள்', ARRAY[7,8,9,10], 33)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('f2296a48-59cc-5338-a5c8-707333dc273a', 'SUBJ_GEOGRAPHY', 'Geography', 'புவியியல்', 'GEO_ECONOMIC', 'Resources, Transport & Demography', 'வளங்கள், போக்குவரத்து மற்றும் மக்கள்தொகை', 'GEO_TOP_05', 'geography-soil-minerals-resources', 'Soil, Minerals, Energy & Natural Resources', 'மண், கனிமங்கள், ஆற்றல் மற்றும் இயற்கை வளங்கள்', ARRAY[7,8,9,10], 34)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('a2d94892-750b-5b5f-be40-c729071566b9', 'SUBJ_GEOGRAPHY', 'Geography', 'புவியியல்', 'GEO_ECONOMIC', 'Resources, Transport & Demography', 'வளங்கள், போக்குவரத்து மற்றும் மக்கள்தொகை', 'GEO_TOP_06', 'geography-agriculture-crops', 'Agriculture Patterns & Crops', 'வேளாண்மை முறைகள் மற்றும் பயிர்கள்', ARRAY[8,9,10], 35)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('e7525d7b-140e-50a5-823b-6d0fe56d735e', 'SUBJ_GEOGRAPHY', 'Geography', 'புவியியல்', 'GEO_ECONOMIC', 'Resources, Transport & Demography', 'வளங்கள், போக்குவரத்து மற்றும் மக்கள்தொகை', 'GEO_TOP_07', 'geography-transport-trade', 'Transport, Communication & Trade', 'போக்குவரத்து, தகவல் தொடர்பு மற்றும் வர்த்தகம்', ARRAY[8,9,10], 36)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('d1a25dbc-b505-5352-975c-c6f0f6cf50b5', 'SUBJ_GEOGRAPHY', 'Geography', 'புவியியல்', 'GEO_ECONOMIC', 'Resources, Transport & Demography', 'வளங்கள், போக்குவரத்து மற்றும் மக்கள்தொகை', 'GEO_TOP_08', 'geography-population-demography', 'Population Density & Demography', 'மக்கள்தொகை அடர்த்தி மற்றும் பரவல்', ARRAY[8,9,10], 37)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('04dfe9ee-596d-5c2c-85b0-1f428b7163d2', 'SUBJ_INM', 'Indian National Movement (INM)', 'இந்திய தேசிய இயக்கம்', 'INM_STRUGGLE', 'Freedom Struggle & National Leaders', 'விடுதலைப் போராட்டமும் தேசியத் தலைவர்களும்', 'INM_TOP_01', 'inm-early-uprisings-revolts', 'Early Uprisings (1806 Vellore, 1857 Revolt)', 'ஆரம்பகால கிளர்ச்சிகள் (வேலூர் சிப்பாய் புரட்சி, 1857 பெரும் புரட்சி)', ARRAY[8,10], 38)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('ba3348df-b6f5-5faa-ae6a-76fdd7477b14', 'SUBJ_INM', 'Indian National Movement (INM)', 'இந்திய தேசிய இயக்கம்', 'INM_STRUGGLE', 'Freedom Struggle & National Leaders', 'விடுதலைப் போராட்டமும் தேசியத் தலைவர்களும்', 'INM_TOP_02', 'inm-inc-moderates-extremists', 'Indian National Congress & Moderate/Extremist Era', 'இந்திய தேசிய காங்கிரஸ், மிதவாதிகள் மற்றும் தீவிரவாதிகள்', ARRAY[8,10], 39)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('63e9d172-7ea9-5061-8303-10bd059da9de', 'SUBJ_INM', 'Indian National Movement (INM)', 'இந்திய தேசிய இயக்கம்', 'INM_STRUGGLE', 'Freedom Struggle & National Leaders', 'விடுதலைப் போராட்டமும் தேசியத் தலைவர்களும்', 'INM_TOP_03', 'inm-gandhian-era-movements', 'Gandhian Era & Mass Movements (Non-Cooperation, Civil Disobedience, Quit India)', 'காந்திய சகாப்தம் மற்றும் மக்கள் இயக்கங்கள்', ARRAY[8,10], 40)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('67b6a9d3-6c56-5dc8-9138-47720ec6a471', 'SUBJ_INM', 'Indian National Movement (INM)', 'இந்திய தேசிய இயக்கம்', 'INM_STRUGGLE', 'Freedom Struggle & National Leaders', 'விடுதலைப் போராட்டமும் தேசியத் தலைவர்களும்', 'INM_TOP_04', 'inm-national-leaders', 'National Leaders (Bhagat Singh, Subhas Bose, Patel, Nehru, Ambedkar)', 'தேசியத் தலைவர்கள் (பகத் சிங், போஸ், படேல், நேரு, அம்பேத்கர்)', ARRAY[8,9,10], 41)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('91e1b83b-e578-5a9e-adf6-bef9d9cc2e1c', 'SUBJ_INM', 'Indian National Movement (INM)', 'இந்திய தேசிய இயக்கம்', 'INM_STRUGGLE', 'Freedom Struggle & National Leaders', 'விடுதலைப் போராட்டமும் தேசியத் தலைவர்களும்', 'INM_TOP_05', 'inm-tamilnadu-freedom-struggle', 'Role of Tamil Nadu in Freedom Movement (VOC, Bharathi, Rajaji, Kamaraj)', 'விடுதலைப் போராட்டத்தில் தமிழ்நாட்டின் பங்கு (வ.உ.சி, பாரதி, ராஜாஜி, காமராஜர்)', ARRAY[8,10], 42)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('20db0466-9376-529e-8bae-cd0c15e060a8', 'SUBJ_POLITY', 'Polity', 'இந்திய ஆட்சியியல்', 'POL_CONSTITUTION', 'Constitutional Framework & Principles', 'அரசியலமைப்பு கட்டமைப்பு மற்றும் கோட்பாடுகள்', 'POL_TOP_01', 'polity-constitutional-laws', 'Constitutional Laws & Historical Background', 'அரசியலமைப்பு சட்டங்கள் மற்றும் வரலாற்றுப் பின்னணி', ARRAY[8,9,10], 43)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('8315c24b-413e-5249-bc20-9b2d610fecf2', 'SUBJ_POLITY', 'Polity', 'இந்திய ஆட்சியியல்', 'POL_CONSTITUTION', 'Constitutional Framework & Principles', 'அரசியலமைப்பு கட்டமைப்பு மற்றும் கோட்பாடுகள்', 'POL_TOP_02', 'polity-making-of-constitution', 'Making of the Constitution & Constituent Assembly', 'அரசியலமைப்பு உருவாக்கம் & அரசியல் நிர்ணய சபை', ARRAY[8,9,10], 44)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('a9622736-3c9e-55cc-8691-c4c284a6a774', 'SUBJ_POLITY', 'Polity', 'இந்திய ஆட்சியியல்', 'POL_CONSTITUTION', 'Constitutional Framework & Principles', 'அரசியலமைப்பு கட்டமைப்பு மற்றும் கோட்பாடுகள்', 'POL_TOP_03', 'polity-preamble', 'Preamble to the Constitution', 'அரசியலமைப்பின் முகப்புரை', ARRAY[8,9,10], 45)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('418c6fb9-459c-54f6-a377-7bcbec4ceb2a', 'SUBJ_POLITY', 'Polity', 'இந்திய ஆட்சியியல்', 'POL_CONSTITUTION', 'Constitutional Framework & Principles', 'அரசியலமைப்பு கட்டமைப்பு மற்றும் கோட்பாடுகள்', 'POL_TOP_04', 'polity-union-territories', 'Union & its Territories & Reorganization', 'இந்திய ஒன்றியம் மற்றும் அதன் நிலப்பரப்பு', ARRAY[9,10], 46)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('fd48d8a2-68b5-5916-b7f4-8728f8e65dcb', 'SUBJ_POLITY', 'Polity', 'இந்திய ஆட்சியியல்', 'POL_CONSTITUTION', 'Constitutional Framework & Principles', 'அரசியலமைப்பு கட்டமைப்பு மற்றும் கோட்பாடுகள்', 'POL_TOP_05', 'polity-citizenship', 'Citizenship (Articles 5-11)', 'குடியுரிமை (சரத்துகள் 5-11)', ARRAY[8,9,10], 47)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('082b5c1b-af1a-514b-93c5-a2fa83093707', 'SUBJ_POLITY', 'Polity', 'இந்திய ஆட்சியியல்', 'POL_CONSTITUTION', 'Constitutional Framework & Principles', 'அரசியலமைப்பு கட்டமைப்பு மற்றும் கோட்பாடுகள்', 'POL_TOP_06', 'polity-fundamental-rights', 'Fundamental Rights (Articles 12-35)', 'அடிப்படை உரிமைகள் (சரத்துகள் 12-35)', ARRAY[8,9,10], 48)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('6544b23f-449c-5f63-b726-1310802333cb', 'SUBJ_POLITY', 'Polity', 'இந்திய ஆட்சியியல்', 'POL_CONSTITUTION', 'Constitutional Framework & Principles', 'அரசியலமைப்பு கட்டமைப்பு மற்றும் கோட்பாடுகள்', 'POL_TOP_07', 'polity-dpsp', 'Directive Principles of State Policy (DPSP, Articles 36-51)', 'அரசு வழிகாட்டு நெறிமுறைகள் (சரத்துகள் 36-51)', ARRAY[8,9,10], 49)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('5caa1ceb-fea7-5529-aa4f-f5d290fe92d0', 'SUBJ_POLITY', 'Polity', 'இந்திய ஆட்சியியல்', 'POL_CONSTITUTION', 'Constitutional Framework & Principles', 'அரசியலமைப்பு கட்டமைப்பு மற்றும் கோட்பாடுகள்', 'POL_TOP_08', 'polity-fundamental-duties', 'Fundamental Duties (Article 51A)', 'அடிப்படைக் கடமைகள் (சரத்து 51A)', ARRAY[8,9,10], 50)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('b0475e67-9532-5e65-97a6-aa809ad15828', 'SUBJ_POLITY', 'Polity', 'இந்திய ஆட்சியியல்', 'POL_GOVERNANCE', 'Union, State Government & Local Bodies', 'மத்திய, மாநில அரசுகள் மற்றும் உள்ளாட்சி அமைப்புகள்', 'POL_TOP_09', 'polity-union-parliament', 'Union Executive & Parliament (President, PM, Lok Sabha, Rajya Sabha)', 'மத்திய அரசு மற்றும் நாடாளுமன்றம்', ARRAY[8,9,10], 51)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('08ebf91e-fab1-52ab-86e7-b508bd0006a8', 'SUBJ_POLITY', 'Polity', 'இந்திய ஆட்சியியல்', 'POL_GOVERNANCE', 'Union, State Government & Local Bodies', 'மத்திய, மாநில அரசுகள் மற்றும் உள்ளாட்சி அமைப்புகள்', 'POL_TOP_10', 'polity-state-legislature', 'State Executive & Legislature (Governor, CM, Assembly)', 'மாநில அரசு மற்றும் சட்டமன்றம்', ARRAY[8,9,10], 52)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('c1a85f7c-2c5a-5950-954a-4c190ab172b6', 'SUBJ_POLITY', 'Polity', 'இந்திய ஆட்சியியல்', 'POL_GOVERNANCE', 'Union, State Government & Local Bodies', 'மத்திய, மாநில அரசுகள் மற்றும் உள்ளாட்சி அமைப்புகள்', 'POL_TOP_11', 'polity-judiciary', 'Judiciary (Supreme Court, High Courts, Subordinate Courts)', 'நீதித்துறை (உச்சநீதிமன்றம், உயர்நீதிமன்றங்கள்)', ARRAY[8,9,10], 53)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('7565cfff-ec5e-55f8-8f48-2b11c6a5c68d', 'SUBJ_POLITY', 'Polity', 'இந்திய ஆட்சியியல்', 'POL_GOVERNANCE', 'Union, State Government & Local Bodies', 'மத்திய, மாநில அரசுகள் மற்றும் உள்ளாட்சி அமைப்புகள்', 'POL_TOP_12', 'polity-local-self-government', 'Local Self Government (Panchayati Raj & Municipalities)', 'உள்ளாட்சி அமைப்புகள் (பஞ்சாயத்து ராஜ் & நகராட்சிகள்)', ARRAY[6,9,10], 54)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('45fd8200-7774-5a67-b9f5-2e45a00f8f6e', 'SUBJ_POLITY', 'Polity', 'இந்திய ஆட்சியியல்', 'POL_GOVERNANCE', 'Union, State Government & Local Bodies', 'மத்திய, மாநில அரசுகள் மற்றும் உள்ளாட்சி அமைப்புகள்', 'POL_TOP_13', 'polity-constitutional-bodies', 'Constitutional Bodies, Election Commission & CAG', 'அரசியலமைப்பு அமைப்புகள், தேர்தல் ஆணையம் மற்றும் சி.ஏ.ஜி', ARRAY[9,10], 55)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('79476650-cea2-5be9-a592-a4e773d6c420', 'SUBJ_TN_ADMIN', 'TN Administration', 'தமிழக நிர்வாகம்', 'TNA_DEVELOPMENT', 'TN Development, Welfare & Governance', 'தமிழக வளர்ச்சி, நலத்திட்டங்கள் மற்றும் ஆளுகை', 'TNA_TOP_01', 'tn-admin-hdi-trends', 'Human Development Indicators & Socio-Economic Trends in TN', 'மனித வள மேம்பாட்டு குறியீடுகள் மற்றும் சமூகப் பொருளாதார போக்குகள்', ARRAY[9,10], 56)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('ace874b1-3a4b-59a0-8891-2f2eb2db713e', 'SUBJ_TN_ADMIN', 'TN Administration', 'தமிழக நிர்வாகம்', 'TNA_DEVELOPMENT', 'TN Development, Welfare & Governance', 'தமிழக வளர்ச்சி, நலத்திட்டங்கள் மற்றும் ஆளுகை', 'TNA_TOP_02', 'tn-admin-welfare-schemes', 'Social Welfare Schemes of Tamil Nadu Government', 'தமிழக அரசின் சமூக நலத்திட்டங்கள்', ARRAY[9,10], 57)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('6a7db326-192c-5f00-9ce8-cc287492230f', 'SUBJ_TN_ADMIN', 'TN Administration', 'தமிழக நிர்வாகம்', 'TNA_DEVELOPMENT', 'TN Development, Welfare & Governance', 'தமிழக வளர்ச்சி, நலத்திட்டங்கள் மற்றும் ஆளுகை', 'TNA_TOP_03', 'tn-admin-e-governance', 'e-Governance Initiatives in Tamil Nadu', 'தமிழகத்தின் மின்னாளுமை திட்டங்கள்', ARRAY[9,10], 58)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('ef640b12-a690-51ee-b017-16737592b537', 'SUBJ_TN_ADMIN', 'TN Administration', 'தமிழக நிர்வாகம்', 'TNA_DEVELOPMENT', 'TN Development, Welfare & Governance', 'தமிழக வளர்ச்சி, நலத்திட்டங்கள் மற்றும் ஆளுகை', 'TNA_TOP_04', 'tn-admin-reservation-social-justice', 'Reservation Policy & Social Justice in TN', 'இடஒதுக்கீட்டுக் கொள்கை மற்றும் சமூக நீதி', ARRAY[9,10], 59)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('1cb59f2b-fa91-5f2e-9fcc-82329d44a265', 'SUBJ_ECONOMICS', 'Economics', 'இந்தியப் பொருளாதாரம்', 'ECO_NATIONAL', 'Indian Economy, Banking & Public Finance', 'இந்தியப் பொருளாதாரம், வங்கியியல் மற்றும் பொது நிதி', 'ECO_TOP_01', 'economics-plans-niti-aayog', 'Nature of Indian Economy, Five Year Plans & NITI Aayog', 'இந்தியப் பொருளாதாரத்தின் இயல்புகள், ஐந்தாண்டுத் திட்டங்கள் & நிதி ஆயோக்', ARRAY[9,10], 60)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('9aa50f4f-9b7d-5d17-af8b-358afb7825cc', 'SUBJ_ECONOMICS', 'Economics', 'இந்தியப் பொருளாதாரம்', 'ECO_NATIONAL', 'Indian Economy, Banking & Public Finance', 'இந்தியப் பொருளாதாரம், வங்கியியல் மற்றும் பொது நிதி', 'ECO_TOP_02', 'economics-rbi-monetary-policy', 'Reserve Bank of India & Monetary Policy', 'இந்திய ரிசர்வ் வங்கி மற்றும் பணவியல் கொள்கை', ARRAY[8,9,10], 61)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('485254d6-d43d-5300-9787-99780c194e9c', 'SUBJ_ECONOMICS', 'Economics', 'இந்தியப் பொருளாதாரம்', 'ECO_NATIONAL', 'Indian Economy, Banking & Public Finance', 'இந்தியப் பொருளாதாரம், வங்கியியல் மற்றும் பொது நிதி', 'ECO_TOP_03', 'economics-gst-finance-commission', 'Public Finance, GST & Finance Commission', 'பொது நிதி, ஜி.எஸ்.டி மற்றும் நிதிக்குழு', ARRAY[9,10], 62)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('eed2f40f-935a-5613-9610-0ed678c55fa9', 'SUBJ_ECONOMICS', 'Economics', 'இந்தியப் பொருளாதாரம்', 'ECO_NATIONAL', 'Indian Economy, Banking & Public Finance', 'இந்தியப் பொருளாதாரம், வங்கியியல் மற்றும் பொது நிதி', 'ECO_TOP_04', 'economics-poverty-rural-development', 'Poverty, Employment & Rural Development', 'வறுமை, வேலைவாய்ப்பு மற்றும் ஊரக வளர்ச்சி', ARRAY[8,9,10], 63)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('975c56d2-6dc0-5321-8ba6-91aa5ac2ca4b', 'SUBJ_TN_CULTURE', 'TN Culture', 'தமிழ்நாட்டின் வரலாறு, மரபு மற்றும் பண்பாடு', 'TNC_HERITAGE', 'Heritage, Archaeology & Thirukkural', 'மரபு, தொல்லியல் மற்றும் திருக்குறள்', 'TNC_TOP_01', 'tn-culture-archaeology-keeladi', 'History of Tamil Society, Archaeological Discoveries (Keeladi, Adichanallur)', 'தமிழ் சமுதாய வரலாறு, தொல்லியல் கண்டுபிடிப்புகள் (கீழடி, ஆதிச்சநல்லூர்)', ARRAY[6,9,10], 64)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('b7e301f3-9552-5b47-8678-0573e1774388', 'SUBJ_TN_CULTURE', 'TN Culture', 'தமிழ்நாட்டின் வரலாறு, மரபு மற்றும் பண்பாடு', 'TNC_HERITAGE', 'Heritage, Archaeology & Thirukkural', 'மரபு, தொல்லியல் மற்றும் திருக்குறள்', 'TNC_TOP_02', 'tn-culture-thirukkural-secular', 'Thirukkural as a Secular Literature & Philosophical Values', 'மதச்சார்பற்ற இலக்கியமாக திருக்குறள்', ARRAY[6,7,8,9,10], 65)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('7c3fd2b3-b388-5d1c-a8ae-32768afbd3b1', 'SUBJ_TN_CULTURE', 'TN Culture', 'தமிழ்நாட்டின் வரலாறு, மரபு மற்றும் பண்பாடு', 'TNC_HERITAGE', 'Heritage, Archaeology & Thirukkural', 'மரபு, தொல்லியல் மற்றும் திருக்குறள்', 'TNC_TOP_03', 'tn-culture-architecture-arts', 'Tamil Architecture, Sculptures & Performing Arts', 'தமிழக கட்டடக் கலை, சிற்பக் கலை மற்றும் நாட்டியக் கலைகள்', ARRAY[7,8,9,10], 66)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('c57756c4-75ba-5cc8-90f7-4fcd3aaa33ef', 'SUBJ_TN_HISTORY', 'TN History', 'தமிழ்நாட்டு வரலாறு மற்றும் சமூக இயக்கங்கள்', 'TNH_MOVEMENTS', 'Socio-Political Movements & Tamil Rulers', 'சமூக-அரசியல் இயக்கங்கள் மற்றும் மன்னராட்சி', 'TNH_TOP_01', 'tn-history-ancient-kingdoms', 'Early Tamil Kingdoms (Chera, Chola, Pandya, Pallava dynasties)', 'பண்டைய தமிழக அரசுகள் (சேர, சோழ, பாண்டிய, பல்லவ வம்சங்கள்)', ARRAY[6,7,9], 67)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('911f5d62-8139-5037-a179-83e1c15f8453', 'SUBJ_TN_HISTORY', 'TN History', 'தமிழ்நாட்டு வரலாறு மற்றும் சமூக இயக்கங்கள்', 'TNH_MOVEMENTS', 'Socio-Political Movements & Tamil Rulers', 'சமூக-அரசியல் இயக்கங்கள் மற்றும் மன்னராட்சி', 'TNH_TOP_02', 'tn-history-justice-party', 'Justice Party & Non-Brahmin Movement', 'நீதிக் கட்சி மற்றும் பிராமணரல்லாதோர் இயக்கம்', ARRAY[10], 68)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('72a8995d-224b-5e69-9500-f5dea2318ab6', 'SUBJ_TN_HISTORY', 'TN History', 'தமிழ்நாட்டு வரலாறு மற்றும் சமூக இயக்கங்கள்', 'TNH_MOVEMENTS', 'Socio-Political Movements & Tamil Rulers', 'சமூக-அரசியல் இயக்கங்கள் மற்றும் மன்னராட்சி', 'TNH_TOP_03', 'tn-history-self-respect-periyar', 'Self-Respect Movement & Thanthai Periyar', 'சுயமரியாதை இயக்கம் மற்றும் தந்தை பெரியார்', ARRAY[10], 69)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('4d3c5fb6-c640-55da-964e-f5b92f0e923f', 'SUBJ_TN_HISTORY', 'TN History', 'தமிழ்நாட்டு வரலாறு மற்றும் சமூக இயக்கங்கள்', 'TNH_MOVEMENTS', 'Socio-Political Movements & Tamil Rulers', 'சமூக-அரசியல் இயக்கங்கள் மற்றும் மன்னராட்சி', 'TNH_TOP_04', 'tn-history-dravidian-movement', 'Dravidian Movement & Post-Independence TN Politics (Anna, Kamaraj)', 'திராவிட இயக்கம் மற்றும் சுதந்திரத்திற்குப் பிந்தைய தமிழக அரசியல்', ARRAY[10], 70)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('a5a13c79-8b61-52e1-9cee-d703ff59481c', 'SUBJ_APTITUDE', 'Aptitude', 'திறனறிவும் மனக்கணக்கும் (கணிதம்)', 'APT_QUANT', 'Quantitative Aptitude', 'எண்ணியல் மற்றும் அளவியல் கணக்குகள்', 'APT_TOP_01', 'aptitude-simplification-percentage', 'Simplification, Percentage & Fractions', 'சுருக்குதல், விழுக்காடு மற்றும் பின்னங்கள்', ARRAY[6,7,8], 71)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('38be8bf4-4955-59c5-bd0f-0af12585d36e', 'SUBJ_APTITUDE', 'Aptitude', 'திறனறிவும் மனக்கணக்கும் (கணிதம்)', 'APT_QUANT', 'Quantitative Aptitude', 'எண்ணியல் மற்றும் அளவியல் கணக்குகள்', 'APT_TOP_02', 'aptitude-hcf-lcm', 'Highest Common Factor (HCF) & Lowest Common Multiple (LCM)', 'மீப்பெரு பொது காரணி (HCF) & மீச்சிறு பொது மடங்கு (LCM)', ARRAY[6,7,8,9,10], 72)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('0140f6e6-6b50-52b5-b969-60cfeec5a8ca', 'SUBJ_APTITUDE', 'Aptitude', 'திறனறிவும் மனக்கணக்கும் (கணிதம்)', 'APT_QUANT', 'Quantitative Aptitude', 'எண்ணியல் மற்றும் அளவியல் கணக்குகள்', 'APT_TOP_03', 'aptitude-ratio-proportion', 'Ratio, Proportion & Variations', 'விகிதம் மற்றும் விகிதாசாரம்', ARRAY[6,7,8], 73)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('6384650e-53ea-57d7-9638-b91df4e8aa2c', 'SUBJ_APTITUDE', 'Aptitude', 'திறனறிவும் மனக்கணக்கும் (கணிதம்)', 'APT_QUANT', 'Quantitative Aptitude', 'எண்ணியல் மற்றும் அளவியல் கணக்குகள்', 'APT_TOP_04', 'aptitude-compound-interest', 'Simple Interest & Compound Interest', 'தனிவட்டி மற்றும் கூட்டுவட்டி', ARRAY[7,8], 74)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('159697ee-e6b7-5aa5-9ab2-8b8f4a9848ac', 'SUBJ_APTITUDE', 'Aptitude', 'திறனறிவும் மனக்கணக்கும் (கணிதம்)', 'APT_QUANT', 'Quantitative Aptitude', 'எண்ணியல் மற்றும் அளவியல் கணக்குகள்', 'APT_TOP_05', 'aptitude-area-volume-mensuration', 'Area, Volume & Mensuration (2D/3D)', 'பரப்பளவு, கனஅளவு மற்றும் அளவியல்', ARRAY[7,8,9,10], 75)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('317e5d65-81a5-549f-ae81-93573f437ecc', 'SUBJ_APTITUDE', 'Aptitude', 'திறனறிவும் மனக்கணக்கும் (கணிதம்)', 'APT_QUANT', 'Quantitative Aptitude', 'எண்ணியல் மற்றும் அளவியல் கணக்குகள்', 'APT_TOP_06', 'aptitude-time-and-work', 'Time and Work, Pipes and Cisterns', 'நேரம் மற்றும் வேலை', ARRAY[7,8], 76)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('7aca8ef3-2eb1-5255-ac5b-e1b0f3f569e9', 'SUBJ_REASONING', 'Reasoning', 'தர்க்க அறிவு மற்றும் பகுப்பாய்வு', 'REA_LOGICAL', 'Logical & Visual Reasoning', 'தர்க்கவியல் மற்றும் பார்வைசார் பகுத்தறிதல்', 'REA_TOP_01', 'reasoning-number-letter-series', 'Number, Letter & Alphanumeric Series', 'எண் மற்றும் எழுத்து வரிசைத் தொடர்கள்', ARRAY[7,8,9,10], 77)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('63bbe4b1-0d07-5029-89ec-cf5071e0f047', 'SUBJ_REASONING', 'Reasoning', 'தர்க்க அறிவு மற்றும் பகுப்பாய்வு', 'REA_LOGICAL', 'Logical & Visual Reasoning', 'தர்க்கவியல் மற்றும் பார்வைசார் பகுத்தறிதல்', 'REA_TOP_02', 'reasoning-blood-relations', 'Blood Relations & Family Tree', 'இரத்த உறவுகள்', ARRAY[8,9,10], 78)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('279773c0-513c-5ab4-8b75-b6608516a7f2', 'SUBJ_REASONING', 'Reasoning', 'தர்க்க அறிவு மற்றும் பகுப்பாய்வு', 'REA_LOGICAL', 'Logical & Visual Reasoning', 'தர்க்கவியல் மற்றும் பார்வைசார் பகுத்தறிதல்', 'REA_TOP_03', 'reasoning-direction-sense', 'Direction Sense & Spatial Orientation', 'திசை மற்றும் தொலைவு கணக்குகள்', ARRAY[8,9,10], 79)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('9568a083-12cd-52ff-877b-3f5b0d0c60ac', 'SUBJ_REASONING', 'Reasoning', 'தர்க்க அறிவு மற்றும் பகுப்பாய்வு', 'REA_LOGICAL', 'Logical & Visual Reasoning', 'தர்க்கவியல் மற்றும் பார்வைசார் பகுத்தறிதல்', 'REA_TOP_04', 'reasoning-puzzles-dice', 'Puzzles, Dice & Visual Reasoning', 'புதிர்கள், பகடை மற்றும் காட்சிசார் காரணவியல்', ARRAY[7,8,9,10], 80)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();
INSERT INTO syllabus_topics (id, subject_id, subject_name_en, subject_name_ta, chapter_id, chapter_title_en, chapter_title_ta, topic_id, topic_slug, title_en, title_ta, samacheer_classes, sort_order)
VALUES ('8c6820a7-f98e-5662-bedd-0579a2f029a0', 'SUBJ_REASONING', 'Reasoning', 'தர்க்க அறிவு மற்றும் பகுப்பாய்வு', 'REA_LOGICAL', 'Logical & Visual Reasoning', 'தர்க்கவியல் மற்றும் பார்வைசார் பகுத்தறிதல்', 'REA_TOP_05', 'reasoning-data-interpretation', 'Data Interpretation & Analytical Charts', 'விவரப் பகுப்பாய்வு மற்றும் வரைபடங்கள்', ARRAY[8,9,10], 81)
ON CONFLICT (topic_slug) DO UPDATE SET
    title_en = EXCLUDED.title_en,
    title_ta = EXCLUDED.title_ta,
    chapter_title_en = EXCLUDED.chapter_title_en,
    chapter_title_ta = EXCLUDED.chapter_title_ta,
    samacheer_classes = EXCLUDED.samacheer_classes,
    updated_at = NOW();

-- ------------------------------------------------------------------------------
-- e) Seed initial 5-Pillar record for Preamble (Whiteboard Prototype Example)
-- ------------------------------------------------------------------------------
INSERT INTO topic_study_pillars (topic_id, language_code, pillar_1_approach_md, pillar_2_notes_md, pillar_3_sources_json, pillar_4_essential_concepts_md)
VALUES (
    'a9622736-3c9e-55cc-8691-c4c284a6a774',
    'en',
    '# Approach: Preamble to the Constitution\n- **Exam Weightage**: High (1-2 questions every year in Group 1, 2, 4)\n- **High-Yield Areas**: 42nd Amendment 1976, Berubari vs Kesavananda Bharati rulings, Chronological order of words.\n- **Common Pitfalls**: Confusing 26th Nov 1949 (Adoption) with 26th Jan 1950 (Enactment).',
    '# Notes: Preamble\n- **Identity Card of the Constitution**: Coined by N.A. Palkhivala.\n- **Objective Resolution**: Introduced by Pt. Nehru on Dec 13, 1946; adopted Jan 22, 1947.\n- **Key Terms**: SOVEREIGN, SOCIALIST, SECULAR, DEMOCRATIC, REPUBLIC.',
    '[{"type": "textbook", "title": "Samacheer Kalvi Std 10 Social Science", "unit": "Civics Unit 1", "page": 164}, {"type": "video", "title": "Polity Preamble Masterclass", "url": "https://youtube.com/watch?v=example"}]'::jsonb,
    '# Essential Space Concepts\n- **42nd Amendment (1976)**: Added Socialist, Secular, Integrity.\n- **Basic Structure**: Preamble is an integral part and CAN be amended without destroying basic structure.'
)
ON CONFLICT (topic_id, language_code) DO NOTHING;

-- ------------------------------------------------------------------------------
-- f) Idempotent ALTER TABLE questions for 5-Pillar and vector clustering
-- ------------------------------------------------------------------------------
DO $$ BEGIN
    IF NOT EXISTS (SELECT 1 FROM information_schema.columns WHERE table_name = 'questions' AND column_name = 'topic_id') THEN
        ALTER TABLE questions ADD COLUMN topic_id UUID REFERENCES syllabus_topics(id) ON DELETE SET NULL;
    END IF;
    IF NOT EXISTS (SELECT 1 FROM information_schema.columns WHERE table_name = 'questions' AND column_name = 'test_hub_level') THEN
        ALTER TABLE questions ADD COLUMN test_hub_level INT DEFAULT 1; -- 1: PYQ, 2: Moderate, 3: High-Level
    END IF;
    IF NOT EXISTS (SELECT 1 FROM information_schema.columns WHERE table_name = 'questions' AND column_name = 'duplicate_cluster_id') THEN
        ALTER TABLE questions ADD COLUMN duplicate_cluster_id UUID; -- Groups identical/same questions across 10 years
    END IF;
    IF NOT EXISTS (SELECT 1 FROM information_schema.columns WHERE table_name = 'questions' AND column_name = 'mistake_traps_json') THEN
        ALTER TABLE questions ADD COLUMN mistake_traps_json JSONB DEFAULT '{}'::jsonb;
    END IF;
END $$;

-- Ensure embedding column is 768 dimensions for modern embedding models
DO $$ BEGIN
    IF NOT EXISTS (SELECT 1 FROM information_schema.columns WHERE table_name = 'questions' AND column_name = 'embedding') THEN
        ALTER TABLE questions ADD COLUMN embedding vector(768);
    ELSE
        -- Modify to 768 if needed or leave compatible
        BEGIN
            ALTER TABLE questions ALTER COLUMN embedding TYPE vector(768);
        EXCEPTION WHEN others THEN
            NULL;
        END;
    END IF;
END $$;

-- ------------------------------------------------------------------------------
-- g) Create HNSW Cosine Index for Sub-10ms Vector Similarity Search
-- ------------------------------------------------------------------------------
CREATE INDEX IF NOT EXISTS idx_questions_embedding_hnsw
ON questions USING hnsw (embedding vector_cosine_ops)
WITH (m = 16, ef_construction = 64);

CREATE INDEX IF NOT EXISTS idx_questions_topic_id ON questions(topic_id);
CREATE INDEX IF NOT EXISTS idx_questions_test_hub_level ON questions(test_hub_level);
CREATE INDEX IF NOT EXISTS idx_questions_duplicate_cluster_id ON questions(duplicate_cluster_id);

COMMIT;