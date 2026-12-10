import { describe, it, expect } from 'vitest';
import { NextRequest } from 'next/server';
import fs from 'fs';
import path from 'path';
import { GET as getWebhookRoute, POST as postWebhookRoute } from '../../src/app/api/webhooks/sheet-sync/route';
import {
  deterministicUuid,
  determineComplexity,
  SUBJECT_DEFINITIONS
} from '../../scripts/ingest_all_papers';
import { syncDiagrams } from '../../scripts/sync_diagrams';

describe('SPRINT 7: End-to-End Data Bridge Integration Suite', () => {
  const rootDir = path.resolve(__dirname, '..', '..');
  const diagramsDir = path.join(rootDir, 'public', 'diagrams');
  const manifestPath = path.join(diagramsDir, 'manifest.json');
  const seedDataPath = path.join(rootDir, 'src', 'data', 'seed-data.json');
  const sqlMigrationPath = path.join(rootDir, 'supabase', 'migrations', '003_client_matrix_ingested_papers.sql');

  // --------------------------------------------------------------------------
  // 1. Diagram Asset Optimizer & Path Mapper Tests
  // --------------------------------------------------------------------------
  describe('1. Diagram Asset Optimizer & Public Path Mapper', () => {
    it('generates a valid Cloudflare R2 manifest with 40 optimized diagrams and DRM tags', () => {
      // Ensure syncDiagrams has executed
      const manifest = syncDiagrams();
      expect(manifest).toBeDefined();
      expect(manifest?.total_diagrams).toBeGreaterThanOrEqual(40);
      expect(fs.existsSync(manifestPath)).toBe(true);

      const savedManifest = JSON.parse(fs.readFileSync(manifestPath, 'utf-8'));
      expect(savedManifest.total_diagrams).toBeGreaterThanOrEqual(40);

      // Verify each diagram entry has web path and sha256
      for (const d of savedManifest.diagrams) {
        expect(d.web_path).toMatch(/^\/diagrams\/.+\.png$/);
        expect(d.sha256).toMatch(/^[a-f0-9]{64}$/);
        expect(d.size_bytes).toBeGreaterThan(0);
        expect(d.watermark_meta.text).toContain('Aspirants Circle');
      }
    });

    it('rewrites local disk paths in seed-data.json to clean web-resolvable /diagrams/* paths', () => {
      expect(fs.existsSync(seedDataPath)).toBe(true);
      const seedData = JSON.parse(fs.readFileSync(seedDataPath, 'utf-8'));

      const diagramQuestions = seedData.questions.filter((q: any) => q.has_diagram);
      expect(diagramQuestions.length).toBeGreaterThan(0);

      for (const q of diagramQuestions) {
        if (q.diagram_url) {
          expect(q.diagram_url).toMatch(/^\/diagrams\/.+\.png$/);
          // Must never contain local disk markers
          expect(q.diagram_url).not.toContain('aspirant-data');
          expect(q.diagram_url).not.toContain(':\\');
        }
      }
    });
  });

  // --------------------------------------------------------------------------
  // 2. Client Matrix Ingestion, Complexity Mapping & Deterministic UUIDs
  // --------------------------------------------------------------------------
  describe('2. Unified Client Matrix Ingestion & Complexity Auto-Assignment', () => {
    it('produces deterministic RFC 4122 UUIDv5 strings that remain constant across runs', () => {
      const id1 = deterministicUuid('question:TNPSC_G4_2024_72');
      const id2 = deterministicUuid('question:TNPSC_G4_2024_72');
      const idDiff = deterministicUuid('question:TNPSC_G4_2024_73');

      expect(id1).toBe(id2);
      expect(id1).not.toBe(idDiff);
      // Valid UUID format with version 5
      expect(id1).toMatch(/^[0-9a-f]{8}-[0-9a-f]{4}-5[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$/i);
    });

    it('auto-assigns difficulty and test_hub_level accurately based on question taxonomy', () => {
      // Direct factual short query
      const shortStem = determineComplexity('இந்திய அரசியலமைப்பின் முகப்புரை எப்போது ஏற்றுக்கொள்ளப்பட்டது?', 'When was the Preamble adopted?', []);
      expect(shortStem.difficulty_tier).toBe('easy');
      expect(shortStem.test_hub_level).toBe(1);

      // Match the following (பொருத்துக)
      const matchStem = determineComplexity('பொருத்துக: (a) விதிகள் (b) அட்டவணைகள்', 'Match the following: Lists', []);
      expect(matchStem.difficulty_tier).toBe('hard');
      expect(matchStem.question_type).toBe('match_the_following');
      expect(matchStem.test_hub_level).toBe(2);

      // Assertion-Reason (கூற்று - காரணம்)
      const assertionStem = determineComplexity('கூற்று (A): இந்திய அரசியலமைப்பு நெகிழும் தன்மை கொண்டது. காரணம் (R): திருத்தங்கள் எளிது.', 'Assertion (A): Flexible constitution. Reason (R): Easy amendments.', []);
      expect(assertionStem.difficulty_tier).toBe('hard');
      expect(assertionStem.question_type).toBe('assertion_reason');
      expect(assertionStem.test_hub_level).toBe(3);

      // Multi-statement (கீழ்கண்ட கூற்றுகளில் எது சரியானது?)
      const multiStem = determineComplexity('கீழ்கண்ட கூற்றுகளில் எது/எவை சரியானது? (i) குடியரசுத் தலைவர் (ii) பிரதமர்', 'Which of the statements is/are correct?', []);
      expect(multiStem.difficulty_tier).toBe('medium');
      expect(multiStem.test_hub_level).toBe(2);
    });

    it('generates an idempotent Supabase SQL migration with ON CONFLICT DO UPDATE clauses', () => {
      expect(fs.existsSync(sqlMigrationPath)).toBe(true);
      const sqlContent = fs.readFileSync(sqlMigrationPath, 'utf-8');

      expect(sqlContent).toContain('INSERT INTO public.subjects');
      expect(sqlContent).toContain('ON CONFLICT (slug) DO UPDATE');
      expect(sqlContent).toContain('INSERT INTO public.syllabus_topics');
      expect(sqlContent).toContain('ON CONFLICT (topic_slug) DO UPDATE');
      expect(sqlContent).toContain('INSERT INTO public.questions');
      expect(sqlContent).toContain('ON CONFLICT (id) DO UPDATE');
    });
  });

  // --------------------------------------------------------------------------
  // 3. Admin Webhook Endpoint Security & Execution (/api/webhooks/sheet-sync)
  // --------------------------------------------------------------------------
  describe('3. Google Sheet Sync Webhook Security & Execution', () => {
    it('GET /api/webhooks/sheet-sync returns ready status and Google Apps Script onEdit snippet', async () => {
      const req = new NextRequest('http://localhost:3000/api/webhooks/sheet-sync');
      const res = await getWebhookRoute(req);

      expect(res.status).toBe(200);
      const data = await res.json();
      expect(data.success).toBe(true);
      expect(data.endpoint).toBe('/api/webhooks/sheet-sync');
      expect(data.setup_snippet).toContain('function onEdit(e)');
      expect(data.setup_snippet).toContain('x-webhook-secret');
    });

    it('POST /api/webhooks/sheet-sync blocks unauthorized requests without secret (401)', async () => {
      const req = new NextRequest('http://localhost:3000/api/webhooks/sheet-sync', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ event: 'row_completed' })
      });
      const res = await postWebhookRoute(req);

      expect(res.status).toBe(401);
      const data = await res.json();
      expect(data.success).toBe(false);
      expect(data.error).toBe('UNAUTHORIZED_WEBHOOK');
    });

    it('POST /api/webhooks/sheet-sync executes sync bridge when authorized with x-webhook-secret', async () => {
      const req = new NextRequest('http://localhost:3000/api/webhooks/sheet-sync', {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json',
          'x-webhook-secret': 'aspirant_sheet_sync_secret_2026'
        },
        body: JSON.stringify({
          event: 'row_completed',
          sheet_name: 'Aspirant Data',
          row: 4,
          value: 'completed'
        })
      });
      const res = await postWebhookRoute(req);

      expect(res.status).toBe(200);
      const data = await res.json();
      expect(data.success).toBe(true);
      expect(data.message).toContain('processed successfully');
      expect(data.ingestion).toBeDefined();
      expect(data.ingestion.total_questions).toBeGreaterThanOrEqual(1000);
    });
  });
});
