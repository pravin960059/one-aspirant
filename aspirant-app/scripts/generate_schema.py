import json
import uuid
import os

NAMESPACE_ASPIRANT = uuid.UUID('6ba7b810-9dad-11d1-80b4-00c04fd430c8')

ICON_MAP = {
    'general-tamil': 'book-open',
    'general-science': 'atom',
    'geography': 'globe-2',
    'inm': 'flag',
    'polity': 'scale',
    'tn-admin': 'landmark',
    'economics': 'trending-up',
    'tn-culture': 'sparkles',
    'tn-history': 'hourglass',
    'aptitude': 'calculator',
    'reasoning': 'brain'
}

with open('../aspirant-data/schema/master_syllabus_taxonomy.json', 'r', encoding='utf-8') as f:
    tax = json.load(f)

os.makedirs('supabase/migrations', exist_ok=True)

sql_lines = [
    '-- ==============================================================================',
    '-- Aspirant Platform - Migration 001: Complete 5-Pillar & Full App Schema',
    '-- Supports Supabase PostgreSQL + pgvector + RLS Security',
    '-- File: 001_full_app_schema.sql',
    '-- ==============================================================================',
    'BEGIN;',
    '',
    '-- 1. Enable Required Extensions',
    'CREATE EXTENSION IF NOT EXISTS "uuid-ossp";',
    'CREATE EXTENSION IF NOT EXISTS "pgcrypto";',
    'CREATE EXTENSION IF NOT EXISTS "vector";',
    '',
    '-- 2. Subjects Table',
    'CREATE TABLE IF NOT EXISTS subjects (',
    '    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),',
    '    slug VARCHAR(64) UNIQUE NOT NULL,',
    '    name_en TEXT NOT NULL,',
    '    name_ta TEXT NOT NULL,',
    '    icon_name VARCHAR(64) NOT NULL DEFAULT \'book-open\',',
    '    display_order INT NOT NULL DEFAULT 0,',
    '    description_en TEXT,',
    '    description_ta TEXT,',
    '    created_at TIMESTAMPTZ DEFAULT NOW()',
    ');',
    '',
    '-- 3. Syllabus Topics Table (W3Schools-style syllabus hierarchy)',
    'CREATE TABLE IF NOT EXISTS syllabus_topics (',
    '    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),',
    '    subject_id UUID NOT NULL REFERENCES subjects(id) ON DELETE CASCADE,',
    '    chapter_slug VARCHAR(64) NOT NULL,',
    '    chapter_title_en TEXT NOT NULL,',
    '    chapter_title_ta TEXT NOT NULL,',
    '    topic_slug VARCHAR(128) UNIQUE NOT NULL,',
    '    title_en TEXT NOT NULL,',
    '    title_ta TEXT NOT NULL,',
    '    samacheer_classes INT[] DEFAULT ARRAY[6,7,8,9,10],',
    '    display_order INT NOT NULL DEFAULT 0,',
    '    created_at TIMESTAMPTZ DEFAULT NOW()',
    ');',
    '',
    '-- 4. Topic Study Pillars (5-Pillar Architecture: Approach, Notes, Sources, Essential Concepts)',
    'CREATE TABLE IF NOT EXISTS topic_study_pillars (',
    '    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),',
    '    topic_id UUID NOT NULL REFERENCES syllabus_topics(id) ON DELETE CASCADE,',
    '    language_code VARCHAR(5) NOT NULL CHECK (language_code IN (\'ta\', \'en\')),',
    '    pillar_1_approach_md TEXT NOT NULL,',
    '    pillar_2_notes_md TEXT NOT NULL,',
    '    pillar_3_sources_json JSONB NOT NULL DEFAULT \'[]\'::jsonb,',
    '    pillar_4_essential_concepts_md TEXT NOT NULL,',
    '    created_at TIMESTAMPTZ DEFAULT NOW(),',
    '    updated_at TIMESTAMPTZ DEFAULT NOW(),',
    '    UNIQUE(topic_id, language_code)',
    ');',
    '',
    '-- 5. Master Questions Table (Core Metadata + Vector Embedding + Duplicate Cluster)',
    'CREATE TABLE IF NOT EXISTS questions (',
    '    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),',
    '    exam_id VARCHAR(64) NOT NULL,',
    '    question_number INT NOT NULL,',
    '    topic_id UUID REFERENCES syllabus_topics(id) ON DELETE SET NULL,',
    '    difficulty_tier VARCHAR(16) NOT NULL DEFAULT \'normal\' CHECK (difficulty_tier IN (\'easy\', \'normal\', \'medium\', \'hard\')),',
    '    test_hub_level INT NOT NULL DEFAULT 1 CHECK (test_hub_level IN (1, 2, 3)),',
    '    question_type VARCHAR(32) NOT NULL DEFAULT \'mcq\',',
    '    has_diagram BOOLEAN NOT NULL DEFAULT FALSE,',
    '    diagram_url TEXT,',
    '    mistake_traps_json JSONB DEFAULT \'{}\'::jsonb,',
    '    samacheer_ref_json JSONB DEFAULT \'{}\'::jsonb,',
    '    embedding vector(768),',
    '    duplicate_cluster_id UUID,',
    '    created_at TIMESTAMPTZ DEFAULT NOW(),',
    '    UNIQUE(exam_id, question_number)',
    ');',
    '',
    '-- 6. Question Translations Table (Bilingual Stems, Step-by-Step & Shortcuts)',
    'CREATE TABLE IF NOT EXISTS question_translations (',
    '    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),',
    '    question_id UUID NOT NULL REFERENCES questions(id) ON DELETE CASCADE,',
    '    language_code VARCHAR(5) NOT NULL CHECK (language_code IN (\'ta\', \'en\')),',
    '    question_stem TEXT NOT NULL,',
    '    step_by_step_explanation TEXT,',
    '    shortcut_explanation TEXT,',
    '    created_at TIMESTAMPTZ DEFAULT NOW(),',
    '    UNIQUE(question_id, language_code)',
    ');',
    '',
    '-- 7. Question Options Table (A-E Options, Traps & Distractor Explanations)',
    'CREATE TABLE IF NOT EXISTS question_options (',
    '    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),',
    '    question_id UUID NOT NULL REFERENCES questions(id) ON DELETE CASCADE,',
    '    option_letter VARCHAR(1) NOT NULL CHECK (option_letter IN (\'A\', \'B\', \'C\', \'D\', \'E\')),',
    '    option_text_ta TEXT NOT NULL,',
    '    option_text_en TEXT NOT NULL,',
    '    is_correct BOOLEAN NOT NULL DEFAULT FALSE,',
    '    distractor_trap_ta TEXT,',
    '    distractor_trap_en TEXT,',
    '    trap_type VARCHAR(64),',
    '    created_at TIMESTAMPTZ DEFAULT NOW(),',
    '    UNIQUE(question_id, option_letter)',
    ');',
    '',
    '-- 8. User Profiles & Analytics',
    'CREATE TABLE IF NOT EXISTS user_profiles (',
    '    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),',
    '    email TEXT UNIQUE,',
    '    display_name TEXT,',
    '    target_exam VARCHAR(32) DEFAULT \'TNPSC Group 4\',',
    '    current_streak_days INT DEFAULT 0,',
    '    questions_solved_count INT DEFAULT 0,',
    '    accuracy_percentage NUMERIC(5, 2) DEFAULT 0.00,',
    '    created_at TIMESTAMPTZ DEFAULT NOW(),',
    '    updated_at TIMESTAMPTZ DEFAULT NOW()',
    ');',
    '',
    '-- 9. User Question Attempts (Telemetry & Trap Analytics)',
    'CREATE TABLE IF NOT EXISTS user_question_attempts (',
    '    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),',
    '    user_id UUID REFERENCES user_profiles(id) ON DELETE CASCADE,',
    '    question_id UUID NOT NULL REFERENCES questions(id) ON DELETE CASCADE,',
    '    selected_option VARCHAR(1) NOT NULL,',
    '    is_correct BOOLEAN NOT NULL,',
    '    time_spent_seconds INT DEFAULT 0,',
    '    fell_for_trap BOOLEAN DEFAULT FALSE,',
    '    trap_type VARCHAR(64),',
    '    attempted_at TIMESTAMPTZ DEFAULT NOW()',
    ');',
    '',
    '-- 10. User Bookmarks',
    'CREATE TABLE IF NOT EXISTS user_bookmarks (',
    '    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),',
    '    user_id UUID REFERENCES user_profiles(id) ON DELETE CASCADE,',
    '    question_id UUID NOT NULL REFERENCES questions(id) ON DELETE CASCADE,',
    '    notes TEXT,',
    '    created_at TIMESTAMPTZ DEFAULT NOW(),',
    '    UNIQUE(user_id, question_id)',
    ');',
    '',
    '-- 11. Performance & HNSW Vector Indexes',
    'CREATE INDEX IF NOT EXISTS idx_syllabus_topics_subject_id ON syllabus_topics(subject_id);',
    'CREATE INDEX IF NOT EXISTS idx_syllabus_topics_topic_slug ON syllabus_topics(topic_slug);',
    'CREATE INDEX IF NOT EXISTS idx_questions_topic_id ON questions(topic_id);',
    'CREATE INDEX IF NOT EXISTS idx_questions_difficulty_tier ON questions(difficulty_tier);',
    'CREATE INDEX IF NOT EXISTS idx_questions_test_hub_level ON questions(test_hub_level);',
    'CREATE INDEX IF NOT EXISTS idx_questions_duplicate_cluster_id ON questions(duplicate_cluster_id);',
    'CREATE INDEX IF NOT EXISTS idx_user_attempts_user_q ON user_question_attempts(user_id, question_id);',
    'CREATE INDEX IF NOT EXISTS idx_questions_embedding_hnsw ON questions USING hnsw (embedding vector_cosine_ops) WITH (m = 16, ef_construction = 64);',
    '',
    '-- 12. Deterministic Seeding for 11 Master Subjects',
]

subject_uuid_map = {}
for idx, s in enumerate(tax['subjects'], start=1):
    s_uuid = str(uuid.uuid5(NAMESPACE_ASPIRANT, f"subject:{s['slug']}"))
    subject_uuid_map[s['slug']] = s_uuid
    icon = ICON_MAP.get(s['slug'], 'book-open')
    name_en = s['subject_name_en'].replace("'", "''")
    name_ta = s['subject_name_ta'].replace("'", "''")
    desc_en = s.get('description', '').replace("'", "''")
    sql_lines.append(
        f"INSERT INTO subjects (id, slug, name_en, name_ta, icon_name, display_order, description_en) "
        f"VALUES ('{s_uuid}', '{s['slug']}', '{name_en}', '{name_ta}', '{icon}', {idx}, '{desc_en}') "
        f"ON CONFLICT (slug) DO UPDATE SET name_en = EXCLUDED.name_en, name_ta = EXCLUDED.name_ta, icon_name = EXCLUDED.icon_name, display_order = EXCLUDED.display_order;"
    )

sql_lines.append('')
sql_lines.append('-- 13. Deterministic Seeding for 81 Canonical Syllabus Topics')

t_order = 1
for s in tax['subjects']:
    s_uuid = subject_uuid_map[s['slug']]
    for ch in s['chapters']:
        ch_slug = ch.get('slug', ch['chapter_id'].lower())
        ch_title_en = ch['chapter_title_en'].replace("'", "''")
        ch_title_ta = ch['chapter_title_ta'].replace("'", "''")
        for t in ch['topics']:
            t_uuid = str(uuid.uuid5(NAMESPACE_ASPIRANT, f"topic:{t['slug']}"))
            t_title_en = t['title_en'].replace("'", "''")
            t_title_ta = t['title_ta'].replace("'", "''")
            classes_arr = ','.join(map(str, t.get('samacheer_classes', [6, 7, 8, 9, 10])))
            sql_lines.append(
                f"INSERT INTO syllabus_topics (id, subject_id, chapter_slug, chapter_title_en, chapter_title_ta, topic_slug, title_en, title_ta, samacheer_classes, display_order) "
                f"VALUES ('{t_uuid}', '{s_uuid}', '{ch_slug}', '{ch_title_en}', '{ch_title_ta}', '{t['slug']}', '{t_title_en}', '{t_title_ta}', ARRAY[{classes_arr}], {t_order}) "
                f"ON CONFLICT (topic_slug) DO UPDATE SET title_en = EXCLUDED.title_en, title_ta = EXCLUDED.title_ta, chapter_title_en = EXCLUDED.chapter_title_en, chapter_title_ta = EXCLUDED.chapter_title_ta, samacheer_classes = EXCLUDED.samacheer_classes, display_order = EXCLUDED.display_order;"
            )
            t_order += 1

sql_lines.append('')
sql_lines.append('COMMIT;')
sql_lines.append('')

output_path = 'supabase/migrations/001_full_app_schema.sql'
with open(output_path, 'w', encoding='utf-8') as f:
    f.write('\n'.join(sql_lines))

print(f'Successfully wrote {output_path} with {len(sql_lines)} lines.')

