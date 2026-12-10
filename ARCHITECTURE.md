# 📌 TNPSC "1% Aspirants Circle" — Zero-Cost Production Architecture & Master Plan

## 1. Executive Summary & Zero-Cost Production Stack

To serve thousands of Tamil Nadu and Puducherry aspirants with **sub-50ms response times**, **zero security vulnerabilities**, and **₹0/month recurring infrastructure cost**, we avoid heavy paid SaaS tiers and combine **Supabase** (PostgreSQL + `pgvector`) with **Cloudflare's Edge Ecosystem** and **Browser-Native Local-First Caching**.

| Architecture Layer | Tool / Service | Free Tier Allowance | Production Role & Why We Use It |
| :--- | :--- | :--- | :--- |
| **Frontend & Edge Hosting** | **Cloudflare Pages** | Unlimited static bandwidth, 500 builds/month | Hosts the Next.js (Static/Edge) W3Schools-style learning interface with zero bandwidth fees. |
| **API & Edge Compute** | **Cloudflare Workers** | 100,000 requests/day (~3M/month), 10ms CPU/invocation | Sits in front of Supabase to enforce rate-limiting, JWT verification, and edge response caching. |
| **Primary Database & Vector Search** | **Supabase (PostgreSQL + `pgvector`)** | 500 MB DB, 50,000 MAU, 5 GB Egress | Stores relational syllabus taxonomy, 5-Pillar notes, PYQs, user telemetry, and `halfvec(768)` embeddings. |
| **Diagram & Asset Storage** | **Cloudflare R2** | 10 GB storage, 10M Class B reads/month, **Zero Egress Fees** | Stores cropped PNG/WebP geometry, circuit, and biology diagrams without consuming Supabase's 1 GB storage or 5 GB egress limit. |
| **Distributed Rate Limiting & Cache** | **Upstash Redis** | 10,000 commands/day (Serverless Redis) | Sliding-window IP/User rate limiting and hot session token blacklisting. |
| **Client-Side Local-First DB** | **IndexedDB (Dexie.js)** | Unlimited (Browser Storage) | Caches syllabus trees, 5-Pillar study notes, and downloaded question packs locally on the aspirant's phone/laptop for 0ms offline-resilient switching. |
| **AI Extraction & Embeddings** | **Google AI Studio (Gemini API)** | Free Tier (`gemini-2.5-flash` + `text-embedding-004`) | Offline batch PDF extraction, LaTeX formatting, and 768-dimension semantic vector generation. |
| **CI/CD & Automated Backups** | **GitHub Actions** | 2,000 CI/CD minutes/month | Runs automated security scans, unit/E2E tests, daily `pg_dump` encrypted backups, and anti-pause cron pings. |
| **Error & Uptime Monitoring** | **Sentry (Developer Free) + BetterStack** | 5,000 errors/month + 10 monitors | Real-time exception tracking, Web Vitals telemetry, and instant Telegram/email downtime alerts. |

---

## 2. End-to-End Data Integration & Storage Architecture

### 2.1 Protecting Supabase's 500 MB Storage & 5 GB Egress Cap
A naive setup will exhaust Supabase's 500 MB database limit (due to vector indexes) and 5 GB monthly egress limit within two weeks of public launch. We prevent this with four strict engineering rules:

1. **Quantized Vectors (`halfvec`):** Standard `vector(768)` (`float32`) takes ~3 KB per row plus HNSW index overhead. By using `pgvector` 0.7+ `halfvec(768)` (`float16`), we cut vector storage and RAM usage by **50%** with zero measurable loss in duplicate-question recall.
2. **Zero Media in Supabase:** Never use Supabase Storage (1 GB limit, 5 GB egress cap) for cropped question diagrams. Upload all cropped diagrams converted to lossless **WebP** (~15 KB per diagram vs 120 KB PNG) to **Cloudflare R2** (`https://cdn.your-domain.in/diagrams/g4_2024_q143.webp`), which gives **10 GB storage and unlimited free egress**.
3. **Immutable JSON Packs on Cloudflare CDN:** The 10-Subject Syllabus Tree and Pillar 1–4 Study Notes rarely change after verification. Whenever an admin updates a topic note, a webhook publishes a static versioned JSON bundle to Cloudflare R2/KV (`Cache-Control: public, max-age=31536000, immutable`). Thus, **95% of read traffic never hits Supabase**.
4. **Explicit Postgres Grants (2026 Supabase Security Compliance):** Enforce strict schema permissions (`GRANT USAGE ON SCHEMA public` only to authenticated/service roles as required) and disable the public Data API on internal telemetry tables.

### 2.2 Complete Production Database Schema (PostgreSQL + `pgvector` + RLS)

```sql
-- Enable required extensions
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";
CREATE EXTENSION IF NOT EXISTS "vector";

-- 1. MASTER SYLLABUS TAXONOMY (10 Subjects + General Tamil)
CREATE TABLE public.syllabus_topics (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    subject_code VARCHAR(32) NOT NULL, -- e.g., 'POLITY', 'APTITUDE', 'GEN_TAMIL'
    unit_number SMALLINT NOT NULL,
    topic_slug VARCHAR(120) UNIQUE NOT NULL,
    title_ta TEXT NOT NULL,
    title_en TEXT NOT NULL,
    samacheer_mapping JSONB NOT NULL DEFAULT '[]', -- [{"class": 10, "subject": "Civics", "unit": 1, "pages": "1-14"}]
    display_order SMALLINT NOT NULL,
    is_published BOOLEAN DEFAULT false,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 2. THE 5-PILLAR STUDY CONTENT (Pillars 1 to 4)
CREATE TABLE public.topic_study_pillars (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    topic_id UUID NOT NULL REFERENCES public.syllabus_topics(id) ON DELETE CASCADE,
    pillar_1_approach_ta TEXT,
    pillar_1_approach_en TEXT,
    pillar_2_notes_ta TEXT,             -- Markdown + Samacheer Box Notes
    pillar_2_notes_en TEXT,
    pillar_3_sources JSONB DEFAULT '[]',-- Verified textbook references
    pillar_4_concepts_ta TEXT,          -- Shortcuts, Articles, Formulas in LaTeX
    pillar_4_concepts_en TEXT,
    content_hash VARCHAR(64) NOT NULL,  -- SHA-256 hash for client cache invalidation
    updated_at TIMESTAMPTZ DEFAULT NOW(),
    UNIQUE(topic_id)
);

-- 3. MASTER QUESTIONS TABLE (Pillar 5: Adaptive Test Hub)
CREATE TABLE public.questions (
    id UUID PRIMARY KEY, -- Deterministic UUIDv5 from (exam_code + year + q_no)
    topic_id UUID NOT NULL REFERENCES public.syllabus_topics(id),
    exam_code VARCHAR(32) NOT NULL,     -- e.g., 'TNPSC_G4_2024', 'SAMACHEER_10_SCI'
    exam_year SMALLINT NOT NULL,
    question_number SMALLINT NOT NULL,
    difficulty_tier VARCHAR(12) NOT NULL CHECK (difficulty_tier IN ('easy', 'normal', 'medium', 'hard')),
    test_hub_level SMALLINT NOT NULL DEFAULT 1 CHECK (test_hub_level IN (1, 2, 3)), -- 1=PYQ, 2=Moderate, 3=High-Level
    question_format VARCHAR(24) NOT NULL DEFAULT 'mcq_single', -- 'mcq_single', 'match_list', 'assertion_reason'
    diagram_r2_url TEXT,                -- Cloudflare R2 WebP URL
    embedding halfvec(768),             -- 50% smaller float16 vector from text-embedding-004
    duplicate_cluster_id UUID,          -- Links identical questions across years
    is_verified BOOLEAN DEFAULT false,  -- Must be true before public visibility
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 4. BILINGUAL QUESTION CONTENT & OPTIONS
CREATE TABLE public.question_translations (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    question_id UUID NOT NULL REFERENCES public.questions(id) ON DELETE CASCADE,
    lang VARCHAR(2) NOT NULL CHECK (lang IN ('ta', 'en')),
    stem_md TEXT NOT NULL,              -- Contains Markdown + $$LaTeX$$ equations
    options_json JSONB NOT NULL,        -- [{"key":"A","text":"..."},{"key":"B","text":"..."}] (Excludes correct answer!)
    UNIQUE(question_id, lang)
);

-- 5. PROTECTED ANSWERS & AI MISTAKE TRAP METADATA (Server-Validated Only)
CREATE TABLE public.question_answers (
    question_id UUID PRIMARY KEY REFERENCES public.questions(id) ON DELETE CASCADE,
    official_key CHAR(1) NOT NULL CHECK (official_key IN ('A', 'B', 'C', 'D', 'E')),
    step_by_step_ta TEXT NOT NULL,
    step_by_step_en TEXT NOT NULL,
    shortcut_trick_ta TEXT,
    shortcut_trick_en TEXT,
    distractor_traps JSONB DEFAULT '{}', -- {"A": "Calculated Simple Interest instead of Compound Interest"}
    samacheer_proof_citation TEXT
);

-- 6. USER SUBSCRIPTIONS & ROLES
CREATE TABLE public.user_profiles (
    user_id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
    subscription_tier VARCHAR(16) NOT NULL DEFAULT 'free' CHECK (subscription_tier IN ('free', 'pro')),
    pro_expires_at TIMESTAMPTZ,
    active_device_fingerprint VARCHAR(128),
    daily_streak SMALLINT DEFAULT 0,
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- 7. PHASE 3: GRANULAR MISTAKE TELEMETRY & SPACED REPETITION (SM-2)
CREATE TABLE public.user_attempt_telemetry (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    question_id UUID NOT NULL REFERENCES public.questions(id) ON DELETE CASCADE,
    selected_option CHAR(1) NOT NULL,
    is_correct BOOLEAN NOT NULL,
    time_spent_ms INT NOT NULL,
    triggered_trap_tag VARCHAR(64),     -- Auto-populated from distractor_traps
    sm2_Easiness REAL DEFAULT 2.5,
    sm2_interval_days SMALLINT DEFAULT 1,
    next_review_date DATE DEFAULT (CURRENT_DATE + 1),
    attempted_at TIMESTAMPTZ DEFAULT NOW()
);

-- HNSW Index on halfvec for fast duplicate & semantic search
CREATE INDEX idx_questions_embedding_halfvec 
ON public.questions USING hnsw (embedding halfvec_cosine_ops)
WITH (m = 16, ef_construction = 64);

CREATE INDEX idx_questions_topic_tier ON public.questions(topic_id, difficulty_tier) WHERE is_verified = true;
CREATE INDEX idx_telemetry_user_review ON public.user_attempt_telemetry(user_id, next_review_date);
```

---

## 3. Application & Data Security Architecture (Zero-Vulnerability Mandate)

### 3.1 Row-Level Security (RLS) & Anti-Cheating Isolation
A common flaw in EdTech apps is sending `correct_option` and `explanation` inside the initial `GET /questions` payload, allowing anyone to press `F12 -> Network` to scrape the entire answer key or bypass the Pro paywall.

1. **Strict Table Separation:** `public.question_translations` holds only the question stem and options `A–E`. `public.question_answers` has **RLS enabled with ZERO public `SELECT` policies** for anonymous or standard client queries.
2. **Paywall Enforcement at Database Level:**
   ```sql
   ALTER TABLE public.questions ENABLE ROW LEVEL SECURITY;

   -- Anyone can read verified 'easy' questions
   CREATE POLICY "Public read easy verified questions"
   ON public.questions FOR SELECT
   USING (is_verified = true AND difficulty_tier = 'easy');

   -- Only active Pro users can read 'normal', 'medium', and 'hard' questions
   CREATE POLICY "Pro users read all verified questions"
   ON public.questions FOR SELECT
   TO authenticated
   USING (
       is_verified = true AND (
           difficulty_tier = 'easy' OR
           EXISTS (
               SELECT 1 FROM public.user_profiles up
               WHERE up.user_id = auth.uid()
                 AND up.subscription_tier = 'pro'
                 AND up.pro_expires_at > NOW()
           )
       )
   );
   ```
3. **Server-Side Answer Verification RPC:** When a user selects Option B, the frontend calls a Postgres `SECURITY DEFINER` function (`submit_question_attempt(q_id, selected_opt, time_ms)`) via Cloudflare Worker. The database checks subscription access, records telemetry, and returns the explanation and trap diagnosis only *after* the attempt is logged.

### 3.2 Anti-Scraping & Content DRM Protection
Competitors and Telegram piracy channels regularly scrape clean Tamil/English question banks. We block them across four layers:
* **Cloudflare Turnstile (Invisible Bot Challenge):** Required before issuing an anonymous session token or executing search queries.
* **No Sequential Integer IDs:** All question IDs are UUIDv5 hashes; pagination uses encrypted cursor tokens (`?cursor=eyJ...`), preventing `for (i=1; i<=10000; i++)` scraping loops.
* **Honeypot Canary Questions:** Each API batch of 20 questions injects 1 invisible, CSS-hidden canary question with a unique UUID per IP. If a client fetches or submits the canary UUID, the Cloudflare Worker immediately blocks the IP/User-Agent in WAF.
* **Single-Device Session Binding:** Pro accounts bind the active JWT session ID to a device fingerprint in Upstash Redis, preventing 50 students in a coaching centre from sharing a single ₹99/month account simultaneously.

### 3.3 OWASP Top 10 & Math/Markdown XSS Hardening
* **Safe LaTeX & Markdown Rendering:** Because questions contain mathematical expressions (`$$\frac{a}{b}$$`) and chemical formulas, rendering raw HTML opens Cross-Site Scripting (XSS) vectors. Use `rehype-katex` with `rehype-sanitize` (strictly disallowing `<script>`, `<iframe>`, `onload`, `onerror`) and set `trust: false` in KaTeX options.
* **Strict Content Security Policy (CSP) Headers:** Deployed via Cloudflare Pages `_headers`:
  ```text
  Content-Security-Policy: default-src 'self'; img-src 'self' https://cdn.your-domain.in data:; style-src 'self' 'unsafe-inline'; script-src 'self' https://challenges.cloudflare.com; connect-src 'self' https://*.supabase.co; frame-ancestors 'none';
  X-Frame-Options: DENY
  X-Content-Type-Options: nosniff
  Referrer-Policy: strict-origin-when-cross-origin
  ```

---

## 4. Performance, Multi-Layer Caching & Rate-Limiting Strategy

```
[Aspirant Browser (IndexedDB / Dexie.js: 0ms)]
       │ (Cache Miss)
       ▼
[Cloudflare Edge Cache & R2 CDN: 10–25ms in Chennai/Puducherry PoP]
       │ (Cache Miss / Dynamic Mutation)
       ▼
[Cloudflare Worker + Upstash Redis Rate Limiter]
       │ (Verified Request)
       ▼
[Supabase Supavisor Connection Pooler (Port 6543) -> PostgreSQL]
```

### 4.1 3-Tier Caching Architecture (Target: <40ms P95 Latency)
1. **Tier 1 — Browser IndexedDB (Dexie.js):**
   * When an aspirant opens *"Polity $\rightarrow$ Preamble"*, the app checks the `content_hash` in IndexedDB against a 1 KB manifest. If unchanged, Pillars 1–4 and Easy PYQs load in **0ms without network I/O**, working smoothly even on unstable rural bus 4G connections.
2. **Tier 2 — Cloudflare Edge Cache & R2 Static Packs:**
   * All verified topic study notes and Level 1 (Easy) question sets are pre-compiled into compressed `.json.br` (Brotli) files on Cloudflare R2 and cached at the **Chennai (`MAA`) Cloudflare Edge PoP**.
3. **Tier 3 — Supavisor Connection Pooling:**
   * Serverless functions can exhaust PostgreSQL connection limits under burst traffic. All Cloudflare Worker database calls connect exclusively through **Supabase Supavisor Transaction Mode (Port 6543)** with prepared statements disabled (`?pgbouncer=true`).

### 4.2 Granular Rate-Limiting Matrix (Cloudflare WAF + Upstash Redis)

| Endpoint / Action | Anonymous User Limit | Authenticated Free User | Authenticated Pro User | Enforcement Layer |
| :--- | :--- | :--- | :--- | :--- |
| **Static Topic Notes & Easy Qs** | 60 req / min / IP | 120 req / min / IP | 300 req / min / IP | Cloudflare WAF Rule |
| **Answer Verification (`POST /attempt`)** | 15 req / min / IP | 40 req / min / User | 120 req / min / User | Worker + Upstash Sliding Window |
| **AI Semantic Search (`pgvector`)** | Blocked (Auth Required) | 5 queries / day / User | 50 queries / day / User | Worker + Upstash Daily Counter |
| **OTP / Auth Login Attempts** | 3 req / 15 min / IP | N/A | N/A | Supabase Auth + Cloudflare Turnstile |

---

## 5. DevOps, Automation, Testing & Zero-Downtime Operations

### 5.1 Automated CI/CD & Quality Gates (GitHub Actions)
Every Pull Request to `main` runs a 4-stage automated pipeline (`.github/workflows/ci.yml`):
1. **Static Analysis & Security Audit:**
   * Python Data Pipeline: `ruff` (linting), `mypy` (strict type checking), `bandit` (security vulnerability scanner), and `gitleaks` (ensures no Supabase service keys or Gemini API keys are ever committed).
   * Frontend/Edge: `eslint`, `tsc --noEmit`, and `npm audit --audit-level=high`.
2. **Data Integrity & Schema Gate (`pytest`):**
   * Validates every JSON file in `aspirant-data/classified/`:
     * Ensures all 200 questions per exam exist with zero missing options (`A–E`).
     * Runs a **LaTeX balanced-delimiter check** (verifies every `$$` or `\left(` has a matching closing delimiter so KaTeX never crashes on the frontend).
     * Verifies Tamil Unicode normalization (NFC) and checks for stray legacy Bamini/TAB ASCII artifacts.
3. **End-to-End (E2E) Browser Testing (`Playwright`):**
   * Spins up the app and tests:
     * Language switcher (`தமிழ் | EN | Both`).
     * KaTeX formula rendering and R2 diagram loading.
     * RLS verification (confirms a Free user cannot fetch `medium` or `hard` questions via direct API manipulation).
4. **Zero-Downtime Deployment:**
   * Automatically runs `supabase db push` migrations followed by Cloudflare Pages atomic deployment.

### 5.2 Automated Daily Backups & Anti-Pause Cron (Critical for Supabase Free Tier)
Supabase Free Tier has **two operational limits** you must automate around: **(1) Projects pause after 7 days of inactivity**, and **(2) Free tier does not include automated daily backups**.
* We solve both with a single free **GitHub Actions Scheduled Workflow** running every night at 02:30 AM IST:
  ```yaml
  name: Nightly Supabase Backup & Keep-Alive
  on:
    schedule:
      - cron: '0 21 * * *' # 02:30 AM IST every day
    workflow_dispatch:
  jobs:
    backup:
      runs-on: ubuntu-latest
      steps:
        - uses: actions/checkout@v4
        - name: Dump PostgreSQL Database & Encrypt
          env:
            DB_URL: ${{ secrets.SUPABASE_DIRECT_DB_URL }}
            BACKUP_PASSPHRASE: ${{ secrets.BACKUP_GPG_PASSPHRASE }}
          run: |
            pg_dump "$DB_URL" --clean --if-exists --no-owner | gzip | gpg --symmetric --batch --passphrase "$BACKUP_PASSPHRASE" -o backup_$(date +%F).sql.gz.gpg
        - name: Upload Encrypted Backup to Cloudflare R2 (Private Bucket)
          uses: jakejarvis/s3-sync-action@master
          with:
            args: --acl private
          env:
            AWS_S3_BUCKET: ${{ secrets.R2_BACKUP_BUCKET }}
            AWS_ACCESS_KEY_ID: ${{ secrets.R2_ACCESS_KEY_ID }}
            AWS_SECRET_ACCESS_KEY: ${{ secrets.R2_SECRET_ACCESS_KEY }}
            AWS_S3_ENDPOINT: ${{ secrets.R2_ENDPOINT }}
  ```

---

## 6. Risk Register: Edge Cases & Battle-Tested Mitigations

| # | Failure Mode / Pitfall | Root Cause | Concrete Mitigation in Our Plan |
| :- | :--- | :--- | :--- |
| **1** | **Tamil Font Corruption / Mojibake** | Older TNPSC PDFs or textbooks use non-Unicode encodings (Bamini, Vanavil, TAB/TAM), or copy-pasted text splits Tamil *Uyir-Mei* vowel ligatures (`கொ`, `ௌ`). | Never use raw PDF text streams on legacy files; render pages at 160 DPI via PyMuPDF to Gemini Vision, normalize all output strings with Python `unicodedata.normalize('NFC', text)`, and run a regex gate blocking non-UTF8 Tamil ranges (`\u0B80–\u0BFF`). |
| **2** | **Broken Math / Chemistry Equations in UI** | Vision LLM outputs unescaped backslashes in JSON (`\frac` instead of `\\frac`, which becomes a form-feed `\f` character in JSON!). | Enforce Pydantic schema validation in Python that parses every `$$...$$` block with a LaTeX syntax validator and forces raw string escaping (`\\frac`, `\\sqrt`) before generating the SQL seed. |
| **3** | **Cropped Diagram Missing Labels** | Vision bounding boxes (`[ymin, xmin, ymax, xmax]`) often clip the `X/Y` axis labels or bottom option letters `(a), (b)` on geometry/circuit diagrams. | Add an automatic **+6% padding margin** around all normalized bounding box coordinates in `extract_complete_tnpsc_paper.py` before cropping, and inspect all crops in the Local Verification Viewer. |
| **4** | **TNPSC Official Answer Key Disputes** | TNPSC preliminary keys often have 3–5 challenged questions where the **Final Key** marks `"*"` (All Correct / Grace Marks) or changes Option B to Option C. | Add an `is_grace_mark BOOLEAN DEFAULT false` and `valid_keys CHAR(1)[]` array in `question_answers` so questions with multiple official correct options award marks accurately. |
| **5** | **Cloudflare Worker 10ms Free CPU Limit (`Error 1102`)** | Doing heavy JSON parsing, cryptographic hashing, or SSR loops inside a Free Tier Cloudflare Worker exceeds the 10ms CPU cap (note: network wait time for Supabase is free and doesn't count toward CPU time). | Offload all heavy computation (vector similarity, SM-2 math, answer checking) into **PostgreSQL RPC functions** and **pre-built static JSON files**, keeping Worker CPU time under **1.5ms per request**. |
| **6** | **Payment Webhook Replay / Race Condition (Phase 2)** | User closes browser mid-UPI payment or replays a Razorpay webhook payload to get free Pro access. | Verify `X-Razorpay-Signature` HMAC-SHA256 inside the Worker, store processed `event_id` in an `idempotency_keys` table, and grant Pro status only via server-to-server webhook. |

---

## 7. Phased Scrum Execution Checklist (Definition of Done)

### Phase 0: Data Pipeline & Ground Truth Verification (Current Sprint)
- [ ] **0.1:** Lock `master_syllabus_taxonomy.json` (10 Master Subjects + General Tamil $\rightarrow$ ~180 canonical `topic_slug` entries).
- [ ] **0.2:** Run the Local Verification HTML/FastAPI Viewer to visually audit all 200 extracted Group 4 (2024) questions, equations, and diagrams.
- [ ] **0.3:** Refactor `extract_complete_tnpsc_paper.py` with SQLite page-level checkpointing (`extraction_progress.sqlite`), +6% diagram bounding-box padding, and automatic Monolingual/Bilingual layout detection.
- [ ] **0.4:** Batch-extract the remaining 6 official papers (1,200 questions), convert cropped diagrams to WebP on Cloudflare R2, and generate `halfvec(768)` embeddings using `text-embedding-004`.
- [ ] **0.5:** Split the 54 Samacheer textbooks by Table of Contents using PyMuPDF and generate the 5-Pillar study notes + Book-Back questions per topic.

### Phase 1: W3Schools MVP Launch (Free Tier + Security Baseline)
- [ ] **1.1:** Apply the production Supabase SQL migration (`syllabus_topics`, `topic_study_pillars`, `questions` with `halfvec`, `question_translations`, `question_answers` with RLS).
- [ ] **1.2:** Build the W3Schools-style frontend (Left Syllabus Sidebar, 5-Pillar Top Tabs, `தமிழ் | EN | Both` instant switcher, KaTeX math renderer, Dexie.js local-first cache).
- [ ] **1.3:** Configure Cloudflare Pages + Worker API proxy with Turnstile bot protection, Upstash rate limiting, and nightly GitHub Actions encrypted database backups.

### Phase 2: Pro Monetization & Hardening
- [ ] **2.1:** Unlock `normal`, `medium`, and `hard` difficulty tiers behind the Pro Pass paywall with RLS enforcement.
- [ ] **2.2:** Integrate Razorpay UPI Intent flow with HMAC-verified webhooks and single-device session fingerprinting.

### Phase 3: AI Mistake Analyzer & Adaptive Spaced Repetition
- [ ] **3.1:** Activate `user_attempt_telemetry` logging time-per-question, distractor trap tags, and SM-2 spaced repetition intervals.
- [ ] **3.2:** Launch the Personal AI Analytics Dashboard showing exact Samacheer textbook chapters to revise based on historical mistake patterns.