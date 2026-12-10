# 📌 One Percent Aspirants — Production Services Master Roadmap & Setup Guide

This document catalogs all external cloud and production infrastructure services for **One Percent Aspirants** (`1% Aspirants`). It outlines their current integration status, production providers, environment variables, and step-by-step onboarding guides to achieve **₹0 to minimal infrastructure cost** while scaling to 50,000+ active TNPSC aspirants.

---

## 1. Executive Service Inventory

| # | Service Layer | Provider (Free / Low Cost Tier) | Current Status | Recurring Cost | Primary Purpose |
| :- | :--- | :--- | :--- | :--- | :--- |
| **1** | **OTP Delivery (SMS / Email)** | **Fast2SMS** (India SMS) / **Resend** (Email) / **Twilio** | ✅ **Built & Tested** in `src/lib/otp-service.ts` | ₹0.15/SMS or ₹0 for Email | Secure 1-tap passwordless login & mobile verification |
| **2** | **Payment Gateway (₹99 Pro Pass)** | **Razorpay** / **Cashfree** (UPI Intent + QR) | 🔄 Simulated UI in `ProPassModal.tsx` | 2% per transaction | Monthly subscription billing for Tier 2/3 questions & AI analytics |
| **3** | **Cloud Database & Vector Engine** | **Supabase** (PostgreSQL 16 + `pgvector`) | 📁 4 SQL migrations ready in `supabase/migrations/` | Free Tier (500 MB DB, 50k MAU) | Relational question storage, syllabus hierarchy, and 768-dim vector embeddings |
| **4** | **Diagram Asset CDN** | **Cloudflare R2** | 📦 Local `public/diagrams/` + manifest generated | Free Tier (10 GB, **Zero Egress Fees**) | High-speed CDN hosting for geometry, science, and map diagrams |
| **5** | **AI Doubt & Vector Generator** | **Google AI Studio (Gemini 2.5 Flash-Lite)** | 🧠 Implemented with persistent disk cache in `api/ai-doubt` | Free Tier (15 RPM, 1M TPM) | Contextual pedagogical Tamil explanations & 768-dim embeddings |
| **6** | **Nightly Backup & Keep-Alive Daemon** | **GitHub Actions Scheduled Cron** | 📜 Documented in `ARCHITECTURE.md` | Free (2,000 CI/CD mins/month) | Encrypted `pg_dump` backups and prevents Supabase Free project from pausing |
| **7** | **Error & Performance Monitoring** | **Sentry (Developer Tier)** | 🔍 Basic browser & IndexedDB logging | Free Tier (5,000 errors/month) | Real-time crash telemetry, Web Vitals, and 4G latency monitoring |
| **8** | **Edge Hosting & Custom Domain** | **Cloudflare Pages** or **Vercel** | 💻 Tested on local Node Next.js runtime | Free Tier (Unlimited bandwidth) | Global edge hosting with automated SSL for `onepercentaspirants.com` |

---

## 2. Environment Variables Checklist (`.env.local`)

Copy `.env.example` to `.env.local` and populate keys as you activate services:

```env
# ------------------------------------------------------------------------------
# Core Database: Supabase PostgreSQL (Set to activate live cloud DB)
# ------------------------------------------------------------------------------
NEXT_PUBLIC_SUPABASE_URL=https://xxxxxxxxxxxx.supabase.co
NEXT_PUBLIC_SUPABASE_ANON_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
SUPABASE_SERVICE_ROLE_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
NEXT_PUBLIC_DATA_SOURCE_MODE=auto

# ------------------------------------------------------------------------------
# 1. OTP Delivery Service (Activate at least one for live delivery)
# ------------------------------------------------------------------------------
# Option A: Indian Mobile SMS (Recommended for TN: Fast2SMS Quick OTP)
FAST2SMS_API_KEY=your_fast2sms_api_key_here

# Option B: Global SMS (Twilio)
TWILIO_ACCOUNT_SID=
TWILIO_AUTH_TOKEN=
TWILIO_PHONE_NUMBER=

# Option C: Transactional Email OTP (Resend - 3,000 emails/month Free)
RESEND_API_KEY=re_xxxxxxxxxxxxxxxxxxxx
RESEND_FROM_EMAIL=One Percent Aspirants <auth@onepercentaspirants.com>

# ------------------------------------------------------------------------------
# 2. AI Intelligence (Google AI Studio Gemini API Free Tier)
# ------------------------------------------------------------------------------
GEMINI_API_KEY=AIzaSyxxxxxxxxxxxxxxxxxxxxxxxxxxxx

# ------------------------------------------------------------------------------
# 3. Monetization: Razorpay Payment Gateway (₹99 Pro Pass)
# ------------------------------------------------------------------------------
RAZORPAY_KEY_ID=rzp_live_xxxxxxxxxxxxxx
RAZORPAY_KEY_SECRET=xxxxxxxxxxxxxxxxxxxxxxxx
RAZORPAY_WEBHOOK_SECRET=whsec_xxxxxxxxxxxxxxxxxxxx

# ------------------------------------------------------------------------------
# 4. Media & Diagram CDN: Cloudflare R2
# ------------------------------------------------------------------------------
R2_ACCESS_KEY_ID=xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
R2_SECRET_ACCESS_KEY=xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
R2_ENDPOINT=https://<account_id>.r2.cloudflarestorage.com
R2_BUCKET_NAME=onepercentaspirants-diagrams
NEXT_PUBLIC_CDN_URL=https://cdn.onepercentaspirants.com
NEXT_PUBLIC_DIAGRAMS_BASE_PATH=/diagrams

# ------------------------------------------------------------------------------
# 5. Distributed Edge Rate Limiting: Upstash Redis
# ------------------------------------------------------------------------------
UPSTASH_REDIS_REST_URL=https://xxxxxxxx.upstash.io
UPSTASH_REDIS_REST_TOKEN=Axxxxxxxxxxxxxxxxx==

# ------------------------------------------------------------------------------
# 6. Error & Performance Monitoring: Sentry
# ------------------------------------------------------------------------------
NEXT_PUBLIC_SENTRY_DSN=https://xxxxxxxx@xxxx.ingest.sentry.io/xxxxxx
```

---

## 3. Step-by-Step Onboarding Guides

### Service 1: Live SMS & Email OTP Setup
The codebase already contains the full OTP engine in `src/lib/otp-service.ts` and routes `/api/auth/otp/send` and `/api/auth/otp/verify`.

1. **For Indian Mobile Numbers (Fast2SMS):**
   - Register at [fast2sms.com](https://www.fast2sms.com).
   - Add ₹100 credit (gives ~500–600 SMS).
   - Go to **Dev API** $\rightarrow$ Copy API Key.
   - Paste into `.env.local` as `FAST2SMS_API_KEY`.
   - *Test:* Enter any 10-digit mobile (e.g. `9840123456`) on `/login` $\rightarrow$ Real SMS arrives in <3 seconds.
2. **For Free Email OTP (Resend):**
   - Register at [resend.com](https://resend.com).
   - Add your verified domain (or use their default onboarding domain for testing).
   - Create an API key with sending permissions.
   - Set `RESEND_API_KEY` and `RESEND_FROM_EMAIL`.

---

### Service 2: Razorpay Payment Gateway (₹99 Pro Pass)
1. **Create Merchant Account:**
   - Register at [razorpay.com](https://razorpay.com). Complete standard KYC for an educational business/individual.
2. **Obtain API Keys:**
   - Go to **Settings $\rightarrow$ API Keys** $\rightarrow$ Generate Key Pair (`rzp_live_...` or `rzp_test_...`).
3. **Configure Webhook:**
   - Go to **Settings $\rightarrow$ Webhooks** $\rightarrow$ Add New Webhook.
   - URL: `https://your-domain.com/api/webhooks/razorpay`
   - Active Events: `payment.captured`, `order.paid`.
   - Secret: Enter a strong random secret and copy to `RAZORPAY_WEBHOOK_SECRET`.
4. **Student Experience:**
   - Tapping **"Unlock Pro Pass (₹99)"** opens UPI apps (Google Pay, PhonePe, Paytm, BHIM) or shows a dynamic Bharat QR code.
   - Upon payment confirmation, the webhook upgrades `user_profiles.subscription_tier = 'pro'` for 30 days.

---

### Service 3: Supabase PostgreSQL & pgvector Migration
1. **Create Project:**
   - Log into [supabase.com](https://supabase.com) and create project `one-percent-aspirants` in the Singapore (`ap-southeast-1`) or Mumbai region.
2. **Enable Extensions:**
   - In Supabase Dashboard $\rightarrow$ **Database $\rightarrow$ Extensions**, enable:
     - `uuid-ossp`
     - `vector`
3. **Run Migrations in Order:**
   - Open **SQL Editor** and run our 4 migration files:
     1. `aspirant-app/supabase/migrations/001_full_app_schema.sql`
     2. `aspirant-app/supabase/migrations/002_auth_rbac_and_session_lock.sql`
     3. `aspirant-app/supabase/migrations/003_client_matrix_ingested_papers.sql`
     4. `aspirant-app/supabase/migrations/004_duplicate_pyq_clusters.sql`
4. **Connect Application:**
   - Copy Project URL and Anon/Service Role Keys into `.env.local`.
   - Set `NEXT_PUBLIC_DATA_SOURCE_MODE=supabase`.

---

### Service 4: Cloudflare R2 Diagram CDN (Zero Egress Fees)
Supabase Storage charges for egress after 5 GB. Cloudflare R2 provides **10 GB storage and unlimited free egress bandwidth**.

1. **Create Bucket:**
   - In Cloudflare Dashboard $\rightarrow$ **R2** $\rightarrow$ Create bucket `onepercentaspirants-diagrams`.
2. **Connect Custom Domain:**
   - Under bucket **Settings $\rightarrow$ Public Access**, connect `cdn.onepercentaspirants.com`.
3. **Upload Diagram Assets:**
   - Run our automated diagram sync and upload tool:
     ```bash
     npm run sync:diagrams
     ```
   - All question cards will automatically load diagrams via Cloudflare's Edge PoP in Chennai (`MAA`) in <20ms.

---

### Service 5: Google AI Studio Gemini API (Free Tier)
1. Visit [aistudio.google.com](https://aistudio.google.com) and sign in with a Google account.
2. Click **Get API key** $\rightarrow$ Create API key in new project.
3. Add `GEMINI_API_KEY=AIzaSy...` to `.env.local`.
4. The Ask AI Mentor feature (`POST /api/ai-doubt`) and duplicate vector embedding script automatically call `gemini-2.5-flash-lite` while saving responses to `ai_doubt_cache.json` for 100% free repeated queries.

---

### Service 6: Nightly GitHub Actions Backup & Keep-Alive Daemon
To prevent the Supabase Free Tier project from auto-pausing after 7 days of inactivity:

1. In GitHub repository **Settings $\rightarrow$ Secrets and variables $\rightarrow$ Actions**, add:
   - `SUPABASE_DIRECT_DB_URL`
   - `BACKUP_GPG_PASSPHRASE`
   - `R2_ACCESS_KEY_ID`, `R2_SECRET_ACCESS_KEY`, `R2_ENDPOINT`, `R2_BACKUP_BUCKET`
2. Commit `.github/workflows/nightly-backup.yml` (already detailed in `ARCHITECTURE.md` section 5.2).
3. The workflow runs every night at 02:30 AM IST, dumps the database, encrypts it with GPG, and saves it to private R2 storage.

---

### Service 7: Sentry Exception & Performance Monitoring
1. Run in `aspirant-app/`:
   ```bash
   npx @sentry/wizard@latest -i nextjs
   ```
2. Log in and select or create your Sentry project.
3. Automatically captures uncaught errors, network drops on rural 4G connections, and slow Core Web Vitals.

---

## 4. Verification & Readiness Checklist

- [x] OTP API routes (`/api/auth/otp/send` and `/api/auth/otp/verify`) built with unit test coverage.
- [x] Input sanitization and sliding-window rate limiting active.
- [x] 4 SQL migrations prepared with deterministic UUIDv5 keys and RLS policies.
- [x] Diagram manifest generated for R2 S3 sync.
- [x] AI doubt disk caching active in `aspirant-data/tracker/ai_doubt_cache.json`.
- [ ] Connect live Supabase project credentials.
- [ ] Connect Fast2SMS or Resend live API key.
- [ ] Connect Razorpay live credentials and configure webhook.
