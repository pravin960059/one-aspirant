import { describe, it, expect, beforeEach } from 'vitest';
import { NextRequest } from 'next/server';
import { dbAdapter } from '../../src/lib/db-adapter';
import { GET as getQuestionsRoute } from '../../src/app/api/topics/[topicSlug]/questions/route';
import { POST as postAttemptRoute } from '../../src/app/api/attempts/route';
import { proxy } from '../../src/proxy';
import {
  decryptPayload,
  encryptPayload,
  generateRequestSignature,
  verifyRequestSignature
} from '../../src/lib/payload-crypto';
import {
  generateZeroWidthWatermark,
  injectZeroWidthWatermark
} from '../../src/components/security/ContentShield';
import {
  checkBotFingerprint,
  checkQuestionRateLimit
} from '../../src/lib/security/anti-scraping';

describe('Backend API, Security, DRM & Paywall Integration Suite', () => {

  // --------------------------------------------------------------------------
  // 1. Freemium Server-Side Paywall Gating & Payload Obfuscation Tests
  // --------------------------------------------------------------------------
  describe('1. GET /api/topics/[topicSlug]/questions Paywall & DRM Gating', () => {
    it('free/unauthenticated request must NEVER receive normal, medium, or hard questions, and response must be DRM encrypted', async () => {
      // 1. Request normal difficulty as free user
      const reqNormal = new NextRequest(
        'http://localhost:3000/api/topics/polity-preamble/questions?difficulty=normal',
        {
          headers: {
            'x-aspirant-role': 'student_free'
          }
        }
      );
      const resNormal = await getQuestionsRoute(reqNormal, {
        params: Promise.resolve({ topicSlug: 'polity-preamble' })
      });

      expect(resNormal.status).toBe(403);
      const dataNormal = await resNormal.json();
      expect(dataNormal.error).toBe('PRO_REQUIRED');
      expect(dataNormal.required_tier).toBe('normal');

      // 2. Request Level 2/3 questions as free user
      const reqLevel2 = new NextRequest(
        'http://localhost:3000/api/topics/polity-preamble/questions?level=2',
        {
          headers: {
            'x-aspirant-role': 'student_free'
          }
        }
      );
      const resLevel2 = await getQuestionsRoute(reqLevel2, {
        params: Promise.resolve({ topicSlug: 'polity-preamble' })
      });
      expect(resLevel2.status).toBe(403);
      const dataLevel2 = await resLevel2.json();
      expect(dataLevel2.error).toBe('PRO_REQUIRED');

      // 3. Unauthenticated generic request must return DRM encrypted payload containing only easy questions
      const reqGeneric = new NextRequest(
        'http://localhost:3000/api/topics/polity-preamble/questions'
      );
      const resGeneric = await getQuestionsRoute(reqGeneric, {
        params: Promise.resolve({ topicSlug: 'polity-preamble' })
      });
      expect(resGeneric.status).toBe(200);
      const dataGeneric = await resGeneric.json();
      expect(dataGeneric.success).toBe(true);
      expect(dataGeneric.encrypted).toBe(true);
      expect(typeof dataGeneric.payload).toBe('string');
      expect(typeof dataGeneric.iv).toBe('string');
      expect(dataGeneric.data).toBeUndefined(); // Plain-text data is NOT exposed over the wire

      // Decrypt in memory using client DRM crypto
      const decrypted = decryptPayload<any[]>(dataGeneric);
      expect(decrypted).toBeInstanceOf(Array);

      // Verify ZERO normal, medium, or hard questions are leaked in payload
      decrypted.forEach((q: any) => {
        expect(q.difficulty_tier).toBe('easy');
      });
    });

    it('student_pro or admin role MUST receive all requested difficulty tiers', async () => {
      // Pro user request (encrypted DRM)
      const reqPro = new NextRequest(
        'http://localhost:3000/api/topics/polity-preamble/questions?difficulty=normal',
        {
          headers: {
            'x-aspirant-role': 'student_pro'
          }
        }
      );
      const resPro = await getQuestionsRoute(reqPro, {
        params: Promise.resolve({ topicSlug: 'polity-preamble' })
      });
      expect(resPro.status).toBe(200);
      const dataPro = await resPro.json();
      expect(dataPro.success).toBe(true);
      const proQuestions = dataPro.encrypted ? decryptPayload<any[]>(dataPro) : dataPro.data;
      expect(proQuestions).toBeInstanceOf(Array);

      // Admin user request with explicit raw payload header
      const reqAdmin = new NextRequest(
        'http://localhost:3000/api/topics/polity-preamble/questions?difficulty=normal',
        {
          headers: {
            'x-aspirant-role': 'admin',
            'x-raw-payload': 'true'
          }
        }
      );
      const resAdmin = await getQuestionsRoute(reqAdmin, {
        params: Promise.resolve({ topicSlug: 'polity-preamble' })
      });
      expect(resAdmin.status).toBe(200);
      const dataAdmin = await resAdmin.json();
      expect(dataAdmin.success).toBe(true);
      expect(dataAdmin.data).toBeInstanceOf(Array);
    });
  });

  // --------------------------------------------------------------------------
  // 2. Role-Based Access Control (RBAC) & Route Protection Tests
  // --------------------------------------------------------------------------
  describe('2. Admin API & Route RBAC Protection', () => {
    it('guest or unauthenticated user must receive 401 Unauthorized for admin API', () => {
      const req = new NextRequest('http://localhost:3000/api/admin/stats');
      const response = proxy(req);
      expect(response.status).toBe(401);
    });

    it('student_free or student_pro user must receive 403 Forbidden for admin API', () => {
      const reqFree = new NextRequest('http://localhost:3000/api/admin/stats', {
        headers: { 'x-aspirant-role': 'student_free' }
      });
      expect(proxy(reqFree).status).toBe(403);

      const reqPro = new NextRequest('http://localhost:3000/api/admin/stats', {
        headers: { 'x-aspirant-role': 'student_pro' }
      });
      expect(proxy(reqPro).status).toBe(403);
    });

    it('admin user must be granted access to admin API and frontend routes', () => {
      const reqApi = new NextRequest('http://localhost:3000/api/admin/stats', {
        headers: { 'x-aspirant-role': 'admin' }
      });
      expect(proxy(reqApi).status).toBe(200);

      const reqPage = new NextRequest('http://localhost:3000/admin/questions', {
        headers: { 'x-aspirant-role': 'admin' }
      });
      expect(proxy(reqPage).status).toBe(200);
    });

    it('unauthorized user visiting /admin frontend route must be redirected to /login', () => {
      const req = new NextRequest('http://localhost:3000/admin/questions');
      const response = proxy(req);
      expect(response.status).toBe(307);
      const location = response.headers.get('location') || '';
      expect(location).toContain('/login');
      expect(location).toContain('error=admin_required');
    });
  });

  // --------------------------------------------------------------------------
  // 3. API Rate-Limiting & Anti-Scraping Tests
  // --------------------------------------------------------------------------
  describe('3. Rate-Limiting & Anti-Scraping Protection (Sprint 6.25)', () => {
    it('should trigger 429 when exceeding sliding window rate limit', () => {
      const testIp = '198.51.100.99';

      let lastResponse: any = null;
      // Send 40 valid requests under baseline rate limit
      for (let i = 0; i < 40; i++) {
        const req = new NextRequest('http://localhost:3000/api/subjects', {
          headers: {
            'x-forwarded-for': testIp
          }
        });
        lastResponse = proxy(req);
        expect(lastResponse.status).toBe(200);
      }

      // Request 41 must be rejected with 429 Too Many Requests
      const blockedReq = new NextRequest('http://localhost:3000/api/subjects', {
        headers: {
          'x-forwarded-for': testIp
        }
      });
      const blockedResponse = proxy(blockedReq);
      expect(blockedResponse.status).toBe(429);
      expect(blockedResponse.headers.get('Retry-After')).toBe('60');
    });

    it('should enforce strict question rate limiting (max 15 requests/min on questions endpoint)', () => {
      const uniqueIp = '198.51.200.77';

      // Simulate 15 question requests (5 cards each = 75 cards, below 120 hourly limit)
      for (let i = 0; i < 15; i++) {
        const check = checkQuestionRateLimit(uniqueIp, 5, false);
        expect(check.allowed).toBe(true);
      }

      // 16th request must trigger 429 with Turnstile required
      const exceeded = checkQuestionRateLimit(uniqueIp, 5, false);
      expect(exceeded.allowed).toBe(false);
      expect(exceeded.statusCode).toBe(429);
      expect(exceeded.triggerTurnstile).toBe(true);
      expect(exceeded.reason).toContain('15 requests per minute');

      // Test 120 question cards hourly limit
      const quotaIp = '198.51.200.88';
      const quotaExceeded = checkQuestionRateLimit(quotaIp, 125, false);
      expect(quotaExceeded.allowed).toBe(false);
      expect(quotaExceeded.reason).toContain('120 questions per hour');
    });

    it('should detect and block known automated scraper bots (curl, python-requests, scrapy)', () => {
      const curlReq = new NextRequest('http://localhost:3000/api/topics/polity/questions', {
        headers: { 'user-agent': 'curl/7.88.1' }
      });
      const curlCheck = checkBotFingerprint(curlReq);
      expect(curlCheck.allowed).toBe(false);
      expect(curlCheck.statusCode).toBe(403);
      expect(curlCheck.triggerTurnstile).toBe(true);

      const pythonReq = new NextRequest('http://localhost:3000/api/topics/polity/questions', {
        headers: { 'user-agent': 'python-requests/2.31.0' }
      });
      const pythonCheck = checkBotFingerprint(pythonReq);
      expect(pythonCheck.allowed).toBe(false);

      const scrapyReq = new NextRequest('http://localhost:3000/api/topics/polity/questions', {
        headers: { 'user-agent': 'Scrapy/2.11 (+https://scrapy.org)' }
      });
      const scrapyCheck = checkBotFingerprint(scrapyReq);
      expect(scrapyCheck.allowed).toBe(false);
    });

    it('should generate and verify short-lived HMAC request signatures (X-Aspirant-Sig)', () => {
      const sig = generateRequestSignature();
      expect(verifyRequestSignature(sig)).toBe(true);

      // Tampered signature should be rejected
      expect(verifyRequestSignature('123456789.badhash')).toBe(false);
      expect(verifyRequestSignature(null)).toBe(false);

      // Expired signature (> 5 minutes ago) should be rejected
      const expiredTs = Date.now() - 10 * 60 * 1000;
      expect(verifyRequestSignature(`${expiredTs}.fakehash`)).toBe(false);
    });
  });

  // --------------------------------------------------------------------------
  // 4. Content DRM & Honeypot Watermarking Tests
  // --------------------------------------------------------------------------
  describe('4. Client-Side Content DRM & Honeypot Watermarking', () => {
    it('should generate invisible zero-width watermarks encoding user identity', () => {
      const userId = 'user_chennai_9840';
      const watermark = generateZeroWidthWatermark(userId);

      // Zero-width characters only
      expect(watermark).toMatch(/^[\u200B\u200C\u200D]+$/);
      expect(watermark.length).toBeGreaterThan(10);
    });

    it('should inject zero-width honeypot into text without altering readable appearance', () => {
      const originalText = 'இந்திய அரசியலமைப்பு சட்ட வரைவுக் குழுவின் தலைவர் யார்?';
      const watermarked = injectZeroWidthWatermark(originalText, 'aspirant_9944');

      // Cleaned of zero-width characters, it exactly equals original
      const stripped = watermarked.replace(/[\u200B\u200C\u200D]/g, '');
      expect(stripped).toBe(originalText);

      // But contains the hidden watermark characters
      expect(watermarked).not.toBe(originalText);
      expect(/[\u200B\u200C]/.test(watermarked)).toBe(true);
    });
  });

  // --------------------------------------------------------------------------
  // 5. POST /api/attempts: SM-2 Spaced Repetition & Mistake Traps
  // --------------------------------------------------------------------------
  describe('5. POST /api/attempts: SM-2 Telemetry & Trap Logging', () => {
    it('wrong option selection must trigger fell_for_trap and calculate SM-2 review interval', async () => {
      const questions = await dbAdapter.getQuestions({ limit: 1 });
      const sampleQ = questions[0];
      const wrongOpt = ['A', 'B', 'C', 'D'].find(l => l !== sampleQ.correct_answer) || 'A';

      const req = new NextRequest('http://localhost:3000/api/attempts', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
          question_id: sampleQ.id,
          selected_option: wrongOpt,
          time_spent_ms: 12500
        })
      });

      const res = await postAttemptRoute(req);
      expect(res.status).toBe(200);
      const json = await res.json();
      expect(json.success).toBe(true);
      expect(json.data.is_correct).toBe(false);
      expect(json.data.spaced_repetition).toBeDefined();
      expect(json.data.spaced_repetition.interval_days).toBe(1);
    });

    it('correct option selection must increase SM-2 review interval to 6 days', async () => {
      const questions = await dbAdapter.getQuestions({ limit: 1 });
      const sampleQ = questions[0];

      const req = new NextRequest('http://localhost:3000/api/attempts', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
          question_id: sampleQ.id,
          selected_option: sampleQ.correct_answer,
          time_spent_ms: 9200
        })
      });

      const res = await postAttemptRoute(req);
      expect(res.status).toBe(200);
      const json = await res.json();
      expect(json.success).toBe(true);
      expect(json.data.is_correct).toBe(true);
      expect(json.data.fell_for_trap).toBe(false);
      expect(json.data.spaced_repetition.interval_days).toBe(6);
    });
  });

});
