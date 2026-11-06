-- ==============================================================================
-- Aspirant Platform - Step 1: Educational Content & Database Architecture
-- Target: Supabase PostgreSQL (Supports pgvector)
-- ==============================================================================

-- Enable UUID and PGCrypto extensions
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";
CREATE EXTENSION IF NOT EXISTS "pgcrypto";
CREATE EXTENSION IF NOT EXISTS "vector";

-- Enum types
DO $$ BEGIN
    CREATE TYPE processing_stage_enum AS ENUM (
        'discovered', 'downloaded', 'extracted', 'cleaned', 'classified', 'pending_review', 'approved', 'published', 'failed'
    );
EXCEPTION WHEN duplicate_object THEN null; END $$;

DO $$ BEGIN
    CREATE TYPE medium_enum AS ENUM ('tamil', 'english', 'bilingual');
EXCEPTION WHEN duplicate_object THEN null; END $$;

DO $$ BEGIN
    CREATE TYPE difficulty_enum AS ENUM ('easy', 'medium', 'hard');
EXCEPTION WHEN duplicate_object THEN null; END $$;

DO $$ BEGIN
    CREATE TYPE question_type_enum AS ENUM ('mcq', 'match_the_following', 'assertion_reason', 'statement_evaluation');
EXCEPTION WHEN duplicate_object THEN null; END $$;

DO $$ BEGIN
    CREATE TYPE source_category_enum AS ENUM ('samacheer_textbook', 'tnpsc_previous_paper', 'official_answer_key', 'reference_material');
EXCEPTION WHEN duplicate_object THEN null; END $$;

-- ==============================================================================
-- 1. SOURCE TRACKING & RAW ARCHIVES
-- ==============================================================================

-- Source Documents (Textbooks, Examination Question Papers, Answer Keys)
CREATE TABLE IF NOT EXISTS source_documents (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    source_code VARCHAR(100) UNIQUE NOT NULL, -- e.g. 'SRC_TB_STD10_SCI_EN_2024'
    category source_category_enum NOT NULL,
    title VARCHAR(255) NOT NULL,
    standard_num INT CHECK (standard_num BETWEEN 6 AND 12),
    subject_name VARCHAR(100),
    medium medium_enum NOT NULL DEFAULT 'english',
    term VARCHAR(20) DEFAULT 'Annual', -- 'Term 1', 'Term 2', 'Term 3', 'Annual'
    academic_year VARCHAR(20),
    edition VARCHAR(100),
    local_rel_path TEXT,
    r2_storage_url TEXT,
    source_url TEXT,
    checksum_sha256 VARCHAR(64),
    page_count INT,
    status processing_stage_enum DEFAULT 'discovered',
    metadata JSONB DEFAULT '{}'::jsonb,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Source Pages (Granular page-by-page index, text and diagram links)
CREATE TABLE IF NOT EXISTS source_pages (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    source_document_id UUID NOT NULL REFERENCES source_documents(id) ON DELETE CASCADE,
    page_number INT NOT NULL,
    raw_text TEXT,
    cleaned_text TEXT,
    is_scanned BOOLEAN DEFAULT false,
    ocr_confidence NUMERIC(4, 2),
    diagram_urls TEXT[],
    r2_page_image_url TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    UNIQUE (source_document_id, page_number)
);

-- Extraction Jobs (Audit trail of background extraction and OCR runs)
CREATE TABLE IF NOT EXISTS extraction_jobs (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    source_document_id UUID REFERENCES source_documents(id) ON DELETE CASCADE,
    extractor_tool VARCHAR(50) NOT NULL, -- 'PyMuPDF', 'Tesseract', 'Surya', 'Docling'
    stage processing_stage_enum NOT NULL,
    started_at TIMESTAMPTZ DEFAULT NOW(),
    completed_at TIMESTAMPTZ,
    error_message TEXT,
    items_extracted INT DEFAULT 0,
    metadata JSONB DEFAULT '{}'::jsonb
);

-- ==============================================================================
-- 2. MASTER SYLLABUS HIERARCHY
-- Standard -> Subject -> Term -> Unit -> Chapter -> Topic -> Concept
-- ==============================================================================

CREATE TABLE IF NOT EXISTS standards (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    standard_number INT NOT NULL UNIQUE CHECK (standard_number BETWEEN 6 AND 12),
    name_en VARCHAR(100) NOT NULL,
    name_ta VARCHAR(100),
    sort_order INT DEFAULT 0,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS subjects (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    standard_id UUID NOT NULL REFERENCES standards(id) ON DELETE CASCADE,
    code VARCHAR(50) NOT NULL, -- e.g. 'STD10_SCI'
    name_en VARCHAR(150) NOT NULL,
    name_ta VARCHAR(150),
    slug VARCHAR(120) NOT NULL,
    icon VARCHAR(100),
    sort_order INT DEFAULT 0,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    UNIQUE (standard_id, code)
);

CREATE TABLE IF NOT EXISTS terms (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    standard_id UUID NOT NULL REFERENCES standards(id) ON DELETE CASCADE,
    term_number INT NOT NULL CHECK (term_number BETWEEN 1 AND 3),
    name_en VARCHAR(100) NOT NULL,
    name_ta VARCHAR(100),
    created_at TIMESTAMPTZ DEFAULT NOW(),
    UNIQUE (standard_id, term_number)
);

CREATE TABLE IF NOT EXISTS units (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    subject_id UUID NOT NULL REFERENCES subjects(id) ON DELETE CASCADE,
    term_id UUID REFERENCES terms(id) ON DELETE SET NULL,
    unit_number INT NOT NULL,
    title_en VARCHAR(255) NOT NULL,
    title_ta VARCHAR(255),
    slug VARCHAR(255) NOT NULL,
    sort_order INT DEFAULT 0,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    UNIQUE (subject_id, unit_number)
);

CREATE TABLE IF NOT EXISTS chapters (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    unit_id UUID NOT NULL REFERENCES units(id) ON DELETE CASCADE,
    chapter_number INT NOT NULL,
    title_en VARCHAR(255) NOT NULL,
    title_ta VARCHAR(255),
    slug VARCHAR(255) NOT NULL,
    page_start INT,
    page_end INT,
    source_document_id UUID REFERENCES source_documents(id) ON DELETE SET NULL,
    sort_order INT DEFAULT 0,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    UNIQUE (unit_id, chapter_number)
);

CREATE TABLE IF NOT EXISTS topics (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    chapter_id UUID NOT NULL REFERENCES chapters(id) ON DELETE CASCADE,
    topic_code VARCHAR(50),
    title_en VARCHAR(255) NOT NULL,
    title_ta VARCHAR(255),
    slug VARCHAR(255) NOT NULL,
    sort_order INT DEFAULT 0,
    embedding vector(384), -- Multilingual embeddings
    created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS concepts (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    topic_id UUID NOT NULL REFERENCES topics(id) ON DELETE CASCADE,
    title_en VARCHAR(255) NOT NULL,
    title_ta VARCHAR(255),
    summary_en TEXT,
    summary_ta TEXT,
    key_terms TEXT[],
    formulas TEXT[],
    embedding vector(384),
    sort_order INT DEFAULT 0,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS lessons (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    chapter_id UUID NOT NULL REFERENCES chapters(id) ON DELETE CASCADE,
    title_en VARCHAR(255) NOT NULL,
    title_ta VARCHAR(255),
    content_markdown_en TEXT,
    content_markdown_ta TEXT,
    summary_en TEXT,
    summary_ta TEXT,
    key_takeaways_en JSONB,
    key_takeaways_ta JSONB,
    is_published BOOLEAN DEFAULT false,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- ==============================================================================
-- 3. EXAMS, QUESTION PAPERS & ANSWER KEYS
-- ==============================================================================

CREATE TABLE IF NOT EXISTS exams (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    code VARCHAR(50) UNIQUE NOT NULL, -- 'TNPSC_G1', 'TNPSC_G2', 'TNPSC_G4', 'TNPSC_VAO'
    name VARCHAR(150) NOT NULL,
    conducting_body VARCHAR(100) DEFAULT 'TNPSC',
    description TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS question_papers (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    exam_id UUID NOT NULL REFERENCES exams(id) ON DELETE CASCADE,
    paper_code VARCHAR(100) UNIQUE NOT NULL, -- e.g. 'TNPSC_G4_2024_GS'
    title VARCHAR(255) NOT NULL,
    exam_year INT NOT NULL,
    exam_date DATE,
    session VARCHAR(50), -- 'FN', 'AN'
    language medium_enum DEFAULT 'bilingual',
    total_questions INT NOT NULL DEFAULT 200,
    source_document_id UUID REFERENCES source_documents(id) ON DELETE SET NULL,
    r2_pdf_url TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS answer_keys (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    question_paper_id UUID NOT NULL REFERENCES question_papers(id) ON DELETE CASCADE,
    question_number INT NOT NULL,
    official_option VARCHAR(10) NOT NULL, -- 'A', 'B', 'C', 'D', 'E'
    revised_option VARCHAR(10),
    is_challenged BOOLEAN DEFAULT false,
    remarks TEXT,
    source_url TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    UNIQUE (question_paper_id, question_number)
);

-- ==============================================================================
-- 4. QUESTION BANK & RELATIONS
-- ==============================================================================

CREATE TABLE IF NOT EXISTS questions (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    public_id VARCHAR(50) UNIQUE NOT NULL, -- e.g. 'Q00001'
    question_paper_id UUID REFERENCES question_papers(id) ON DELETE SET NULL,
    paper_q_num INT,
    source_page_id UUID REFERENCES source_pages(id) ON DELETE SET NULL,
    source_page_num INT,
    
    question_type question_type_enum DEFAULT 'mcq',
    difficulty difficulty_enum DEFAULT 'medium',
    verification_status processing_stage_enum DEFAULT 'pending_review',
    
    classifier_confidence NUMERIC(4, 3),
    suggested_topic_id UUID REFERENCES topics(id) ON DELETE SET NULL,
    
    diagram_url TEXT,
    has_diagram BOOLEAN DEFAULT false,
    
    embedding vector(384),
    
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Multilingual Question Translations (Tamil and English versions)
CREATE TABLE IF NOT EXISTS question_translations (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    question_id UUID NOT NULL REFERENCES questions(id) ON DELETE CASCADE,
    language VARCHAR(10) NOT NULL CHECK (language IN ('en', 'ta')),
    question_text TEXT NOT NULL,
    instructions TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    UNIQUE (question_id, language)
);

-- Question MCQ Options
CREATE TABLE IF NOT EXISTS question_options (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    question_id UUID NOT NULL REFERENCES questions(id) ON DELETE CASCADE,
    option_key VARCHAR(10) NOT NULL, -- 'A', 'B', 'C', 'D', 'E'
    text_en TEXT NOT NULL,
    text_ta TEXT,
    is_correct BOOLEAN DEFAULT false,
    sort_order INT DEFAULT 0,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    UNIQUE (question_id, option_key)
);

-- Correct Answers & Explanations with Textbook References
CREATE TABLE IF NOT EXISTS question_answers (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    question_id UUID NOT NULL REFERENCES questions(id) ON DELETE CASCADE,
    correct_option VARCHAR(10) NOT NULL,
    explanation_en TEXT,
    explanation_ta TEXT,
    textbook_reference TEXT, -- e.g. "Standard 10 Science, Unit 1, Section 1.2, Page 4"
    textbook_chapter_id UUID REFERENCES chapters(id) ON DELETE SET NULL,
    textbook_page_number INT,
    is_verified BOOLEAN DEFAULT false,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW(),
    UNIQUE (question_id)
);

-- Many-to-Many Question to Topics Mapping
CREATE TABLE IF NOT EXISTS question_topic_mapping (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    question_id UUID NOT NULL REFERENCES questions(id) ON DELETE CASCADE,
    topic_id UUID NOT NULL REFERENCES topics(id) ON DELETE CASCADE,
    is_primary BOOLEAN DEFAULT true,
    relevance_score NUMERIC(4, 3) DEFAULT 1.0,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    UNIQUE (question_id, topic_id)
);

-- Human Review Audit Logs
CREATE TABLE IF NOT EXISTS review_logs (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    question_id UUID NOT NULL REFERENCES questions(id) ON DELETE CASCADE,
    reviewer_name VARCHAR(100) NOT NULL,
    previous_status processing_stage_enum,
    new_status processing_stage_enum NOT NULL,
    correction_notes TEXT,
    reviewed_at TIMESTAMPTZ DEFAULT NOW()
);

-- ==============================================================================
-- 5. INDEXES FOR HIGH-PERFORMANCE FILTERING
-- ==============================================================================

CREATE INDEX IF NOT EXISTS idx_source_docs_status ON source_documents(status, category);
CREATE INDEX IF NOT EXISTS idx_source_pages_doc ON source_pages(source_document_id, page_number);
CREATE INDEX IF NOT EXISTS idx_subjects_standard ON subjects(standard_id);
CREATE INDEX IF NOT EXISTS idx_units_subject ON units(subject_id);
CREATE INDEX IF NOT EXISTS idx_chapters_unit ON chapters(unit_id);
CREATE INDEX IF NOT EXISTS idx_topics_chapter ON topics(chapter_id);
CREATE INDEX IF NOT EXISTS idx_concepts_topic ON concepts(topic_id);
CREATE INDEX IF NOT EXISTS idx_questions_verification ON questions(verification_status);
CREATE INDEX IF NOT EXISTS idx_questions_paper ON questions(question_paper_id);
CREATE INDEX IF NOT EXISTS idx_q_topic_map_q ON question_topic_mapping(question_id);
CREATE INDEX IF NOT EXISTS idx_q_topic_map_t ON question_topic_mapping(topic_id);
CREATE INDEX IF NOT EXISTS idx_q_options_q ON question_options(question_id);
CREATE INDEX IF NOT EXISTS idx_q_trans_q ON question_translations(question_id);

