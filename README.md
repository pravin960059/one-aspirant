# Aspirant — Step 1: Educational Data Pipeline & Database Architecture

> **First Principle**: Collect the original source first, extract second, classify third, verify before publishing.

This repository implements **Step 1** of Aspirant: building the foundational educational data collection pipeline, syllabus extractor, and Supabase database architecture prior to building student-facing web interfaces.

---

## 📁 Project Architecture

```
aspirant/
├── aspirant-data/                     # Preserved data assets and trackers
│   ├── sources/                       # Original PDFs and text files
│   │   ├── textbooks/                 # Samacheer Kalvi Classes 6–12
│   │   │   ├── standard_06/
│   │   │   └── standard_10/
│   │   │       ├── science/ (tamil / english)
│   │   │       └── social_science/
│   │   └── tnpsc/                     # Previous Question Papers & Answer Keys
│   │       ├── group_1/
│   │       ├── group_2/
│   │       ├── group_2a/
│   │       └── group_4/
│   ├── tracker/                       # Source Collection & Processing Trackers
│   │   ├── textbooks_tracker.csv
│   │   └── tnpsc_papers_tracker.csv
│   ├── extracted/                     # Raw extraction outputs & page JSONs
│   ├── cleaned/                       # Normalized content & SQL migrations
│   ├── classified/                    # Mapped question-to-topic outputs
│   ├── reviewed/                      # Teacher/admin approved questions
│   └── rejected/                      # Discarded/invalid items with logs
│
└── aspirant-data-pipeline/            # Python Processing Engine
    ├── collectors/
    │   ├── textbook_collector.py      # Preserves originals, hashes SHA-256, tracks status
    │   ├── tnpsc_collector.py         # Exam papers and answer key tracker
    │   └── website_collector.py       # Crawls permitted textbook & TNPSC URLs
    ├── extractors/
    │   ├── pdf_extractor.py           # PyMuPDF digital vs scanned layout inspector
    │   └── layout_extractor.py        # Maps pages into Units, Chapters, Topics, Concepts
    ├── processors/
    │   └── text_cleaner.py            # NFC normalization, Tamil encoding & noise cleaner
    ├── database/
    │   ├── schema.sql                 # Supabase PostgreSQL DDL (UUIDs, pgvector ready)
    │   ├── supabase_client.py         # Connection wrapper with fallback
    │   └── import_data.py             # Syllabus importer & SQL migration generator
    ├── main.py                        # Central pipeline CLI
    └── requirements.txt
```

---

## 🗄️ Supabase Database Design

The PostgreSQL database schema is defined in [`aspirant-data-pipeline/database/schema.sql`](file:///d:/projects/one_Aspirant/aspirant-data-pipeline/database/schema.sql):

1. **Source Tracking & Traceability**:
   - `source_documents` (Stores file metadata, checksum, R2 storage URL, download URL, processing status)
   - `source_pages` (Granular page-by-page index, text, diagram links, OCR confidence)
   - `extraction_jobs` (Audit log of extraction runs)
2. **Master Syllabus Hierarchy**:
   - `standards` (Classes 6–12)
   - `subjects` (Science, Social Science, Mathematics, Tamil, etc.)
   - `terms` (Term 1, 2, 3, or Annual)
   - `units` (Main thematic blocks)
   - `chapters` (Chapter details, page ranges)
   - `topics` (Sub-topics with 384-d vector embeddings)
   - `concepts` (Atomic definitions, formulas, summaries, key terms)
   - `lessons` (Curated notes and key takeaways)
3. **Question Bank & Multi-Topic Mapping**:
   - `exams`, `question_papers`, `answer_keys`
   - `questions`, `question_translations`, `question_options`, `question_answers`
   - `question_topic_mapping` (Many-to-many relationship linking questions to multiple syllabus topics)
   - `review_logs` (Human verification audit history)

---

## 🚀 Execution & Verification

### 1. Install Dependencies
```bash
pip install -r aspirant-data-pipeline/requirements.txt
```

### 2. Run the Step 1 Pilot
```bash
python aspirant-data-pipeline/main.py pilot
```

The pilot executes all three foundational components in order:
1. **Source Collector**: Validates catalogued entries from [`textbooks_tracker.csv`](file:///d:/projects/one_Aspirant/aspirant-data/tracker/textbooks_tracker.csv) and [`tnpsc_papers_tracker.csv`](file:///d:/projects/one_Aspirant/aspirant-data/tracker/tnpsc_papers_tracker.csv).
2. **Structure Extractor**: Parses textbook content into Chapter, Unit, Topic, and Concept nodes with source page numbers.
3. **Supabase Importer**: Generates deterministic SQL migration [`aspirant-data/cleaned/supabase_syllabus_seed.sql`](file:///d:/projects/one_Aspirant/aspirant-data/cleaned/supabase_syllabus_seed.sql) ready for execution in Supabase.

