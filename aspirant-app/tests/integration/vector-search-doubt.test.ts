import { describe, it, expect, beforeAll } from 'vitest';
import fs from 'fs';
import path from 'path';
import { generate768Embedding, cosineSimilarity, linkDuplicatePyqs } from '../../scripts/link_duplicate_pyqs';
import { GET as searchGet } from '../../src/app/api/search/route';
import { POST as doubtPost } from '../../src/app/api/ai-doubt/route';
import { NextRequest } from 'next/server';

describe('SPRINT 8: Vector Search, Duplicate PYQ Linker & AI Doubt Integration Suite', () => {
  const rootDir = path.resolve(__dirname, '../..');
  const seedPath = path.join(rootDir, 'src', 'data', 'seed-data.json');
  const clustersPath = path.join(rootDir, 'src', 'data', 'pyq-clusters.json');
  const cachePath = path.join(rootDir, '..', 'aspirant-data', 'tracker', 'ai_doubt_cache.json');

  let seedQuestions: any[] = [];

  beforeAll(() => {
    expect(fs.existsSync(seedPath)).toBe(true);
    const data = JSON.parse(fs.readFileSync(seedPath, 'utf-8'));
    seedQuestions = data.questions || [];
  });

  // --------------------------------------------------------------------------
  // 1. Cross-Year "Same Question" Detector & 768-Dim Vector Engine
  // --------------------------------------------------------------------------
  describe('1. Cross-Year Same Question Detector & 768-Dim Vector Engine', () => {
    it('generates normalized 768-dimensional embeddings for questions', () => {
      const q = seedQuestions[0];
      const emb = generate768Embedding(q);

      expect(emb).toBeDefined();
      expect(emb.length).toBe(768);

      // Verify L2 norm is 1.0 (within floating-point precision)
      let sumSq = 0;
      for (const val of emb) {
        sumSq += val * val;
      }
      expect(Math.sqrt(sumSq)).toBeCloseTo(1.0, 3);
    });

    it('computes cosine similarity > 0.88 for cross-year recurring PYQ variants', () => {
      const q24 = seedQuestions.find(q => q.exam_id === 'TNPSC_G4_2024' && q.question_number === 195);
      const q22 = seedQuestions.find(q => q.exam_id === 'TNPSC_G4_2022' && q.question_number === 121);

      expect(q24).toBeDefined();
      expect(q22).toBeDefined();

      const v24 = generate768Embedding(q24);
      const v22 = generate768Embedding(q22);
      const sim = cosineSimilarity(v24, v22);

      expect(sim).toBeGreaterThan(0.88);
    });

    it('creates pyq-clusters.json with shared duplicate_cluster_id and asked_count', () => {
      const result = linkDuplicatePyqs();
      expect(result.total_clusters).toBeGreaterThanOrEqual(1);
      expect(result.total_linked_questions).toBeGreaterThanOrEqual(2);

      expect(fs.existsSync(clustersPath)).toBe(true);
      const clusters = JSON.parse(fs.readFileSync(clustersPath, 'utf-8'));
      const clusterIds = Object.keys(clusters);
      expect(clusterIds.length).toBeGreaterThanOrEqual(1);

      const firstCluster = clusters[clusterIds[0]];
      expect(firstCluster.cluster_id).toBeDefined();
      expect(firstCluster.asked_count).toBeGreaterThanOrEqual(2);
      expect(firstCluster.exam_names.length).toBeGreaterThanOrEqual(2);
      expect(firstCluster.questions.length).toBeGreaterThanOrEqual(2);
    });
  });

  // --------------------------------------------------------------------------
  // 2. Hybrid Bilingual Search API (GET /api/search)
  // --------------------------------------------------------------------------
  describe('2. Hybrid Bilingual Search API (GET /api/search)', () => {
    it('returns empty results for empty or single-character queries', async () => {
      const req = new NextRequest('http://localhost:3000/api/search?q=a');
      const res = await searchGet(req);
      expect(res.status).toBe(200);

      const data = await res.json();
      expect(data.success).toBe(true);
      expect(data.total_results).toBe(0);
    });

    it('matches questions and topics using Tamil Unicode query (e.g. கூட்டு வட்டி)', async () => {
      const req = new NextRequest('http://localhost:3000/api/search?q=%E0%AE%95%E0%AF%82%E0%AE%9F%E0%AF%8D%E0%AE%9F%E0%AF%81%20%E0%AE% Stanley%E0%AE%B5%E0%AE%9F%E0%AF%8D%E0%AE%9F%E0%AE%BF');
      const directReq = new NextRequest('http://localhost:3000/api/search?q=கூட்டு வட்டி');
      const res = await searchGet(directReq);
      expect(res.status).toBe(200);

      const data = await res.json();
      expect(data.success).toBe(true);
      expect(data.total_results).toBeGreaterThan(0);
      expect(data.results.questions.length).toBeGreaterThan(0);

      const topQ = data.results.questions[0];
      expect(topQ.stem_ta).toContain('கூட்டு வட்டி');
    });

    it('matches topics and questions using English query (e.g. Preamble)', async () => {
      const req = new NextRequest('http://localhost:3000/api/search?q=Preamble');
      const res = await searchGet(req);
      expect(res.status).toBe(200);

      const data = await res.json();
      expect(data.success).toBe(true);
      expect(data.total_results).toBeGreaterThan(0);
      expect(data.results.topics.some((t: any) => t.topic_slug.includes('preamble'))).toBe(true);
    });

    it('supports Tanglish synonym expansion (e.g. "kootu vatti", "Article 356")', async () => {
      const req = new NextRequest('http://localhost:3000/api/search?q=kootu%20vatti');
      const res = await searchGet(req);
      expect(res.status).toBe(200);

      const data = await res.json();
      expect(data.success).toBe(true);
      // Tanglish "kootu vatti" expands to "கூட்டு வட்டி"
      expect(data.total_results).toBeGreaterThan(0);
    });

    it('enforces maximum results limit parameter to prevent scraping', async () => {
      const req = new NextRequest('http://localhost:3000/api/search?q=Tamil&limit=5');
      const res = await searchGet(req);
      const data = await res.json();

      expect(data.results.topics.length).toBeLessThanOrEqual(5);
      expect(data.results.questions.length).toBeLessThanOrEqual(5);
    });
  });

  // --------------------------------------------------------------------------
  // 3. Globally Cached "Ask AI Mentor" Doubt Drawer (POST /api/ai-doubt)
  // --------------------------------------------------------------------------
  describe('3. Globally Cached "Ask AI Mentor" Doubt Drawer (POST /api/ai-doubt)', () => {
    it('returns 400 when question_id is missing', async () => {
      const req = new NextRequest('http://localhost:3000/api/ai-doubt', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ doubt_type: 'simple_tamil' })
      });
      const res = await doubtPost(req);
      expect(res.status).toBe(400);
      const data = await res.json();
      expect(data.error).toBe('MISSING_QUESTION_ID');
    });

    it('returns 404 for non-existent question_id', async () => {
      const req = new NextRequest('http://localhost:3000/api/ai-doubt', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ question_id: 'non-existent-uuid-12345', doubt_type: 'simple_tamil' })
      });
      const res = await doubtPost(req);
      expect(res.status).toBe(404);
      const data = await res.json();
      expect(data.error).toBe('QUESTION_NOT_FOUND');
    });

    it('synthesizes explanation for simple_tamil doubt type and caches the response', async () => {
      const testQ = seedQuestions[0];
      const req = new NextRequest('http://localhost:3000/api/ai-doubt', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ question_id: testQ.id, doubt_type: 'simple_tamil' })
      });

      const res = await doubtPost(req);
      expect(res.status).toBe(200);

      const data = await res.json();
      expect(data.success).toBe(true);
      expect(data.question_id).toBe(testQ.id);
      expect(data.doubt_type).toBe('simple_tamil');
      expect(data.response.title).toBeDefined();
      expect(data.response.explanation_ta).toBeDefined();
      expect(data.cost_usd).toBe(0.00);

      // Verify persistent cache file exists
      expect(fs.existsSync(cachePath)).toBe(true);
    });

    it('returns instant zero-cost response from cache on repeated requests for the same question', async () => {
      const testQ = seedQuestions[0];
      const req = new NextRequest('http://localhost:3000/api/ai-doubt', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ question_id: testQ.id, doubt_type: 'simple_tamil' })
      });

      const startTime = Date.now();
      const res = await doubtPost(req);
      const durationMs = Date.now() - startTime;

      expect(res.status).toBe(200);
      const data = await res.json();
      expect(data.success).toBe(true);
      expect(data.source).toBe('cache'); // Confirms $0 cache hit!
      expect(data.cost_usd).toBe(0.00);
      expect(durationMs).toBeLessThan(50); // Served in under 50ms from memory
    });

    it('synthesizes 10s shortcut trick and why_not_others trap analysis', async () => {
      const testQ = seedQuestions[0];

      // Test shortcut_trick
      const reqShortcut = new NextRequest('http://localhost:3000/api/ai-doubt', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ question_id: testQ.id, doubt_type: 'shortcut_trick' })
      });
      const resShortcut = await doubtPost(reqShortcut);
      const dataShortcut = await resShortcut.json();
      expect(dataShortcut.success).toBe(true);
      expect(dataShortcut.response.elimination_steps).toBeDefined();

      // Test why_not_others
      const reqTraps = new NextRequest('http://localhost:3000/api/ai-doubt', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ question_id: testQ.id, doubt_type: 'why_not_others' })
      });
      const resTraps = await doubtPost(reqTraps);
      const dataTraps = await resTraps.json();
      expect(dataTraps.success).toBe(true);
      expect(dataTraps.response.options_analysis.length).toBeGreaterThan(0);
    });
  });
});
