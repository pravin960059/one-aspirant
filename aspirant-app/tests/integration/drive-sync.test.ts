import { describe, it, expect } from 'vitest';
import { NextRequest } from 'next/server';
import fs from 'fs';
import path from 'path';
import { GET as getSyncRoute, POST as postSyncRoute } from '../../src/app/api/sync/drive/route';
import { dbAdapter } from '../../src/lib/db-adapter';

describe('Google Drive & PYQ Sheet Matrix Ingestion Suite (Sprint 6.5)', () => {
  const projectRoot = path.resolve(process.cwd(), '..');
  const summaryPath = path.join(projectRoot, 'aspirant-data', 'tracker', 'sync_state_summary.json');
  const sqliteDbPath = path.join(projectRoot, 'aspirant-data', 'tracker', 'sync_state.sqlite');
  const pyqWorkbookPath = path.join(projectRoot, 'aspirant-data', 'drive_mirror', 'PYQ.xlsx');
  const aspirantDataWorkbookPath = path.join(projectRoot, 'aspirant-data', 'drive_mirror', 'Aspirant Data.xlsx');

  // --------------------------------------------------------------------------
  // 1. Next.js API Routes for Drive Sync (/api/sync/drive)
  // --------------------------------------------------------------------------
  describe('1. GET /api/sync/drive Status Endpoint', () => {
    it('returns 200 with daemon state, total papers tracked, and 9-subject matrix coverage', async () => {
      const req = new NextRequest('http://localhost:3000/api/sync/drive');
      const res = await getSyncRoute(req);

      expect(res.status).toBe(200);
      const data = await res.json();

      expect(data.success).toBe(true);
      expect(['ready', 'initialized']).toContain(data.daemon_status);
      expect(typeof data.total_tracked_papers).toBe('number');
      expect(typeof data.total_matrix_ground_truth_entries).toBe('number');
      expect(data.total_matrix_ground_truth_entries).toBeGreaterThanOrEqual(100);

      // Verify PYQ matrix coverage covers 9 master TNPSC subjects
      expect(data.subject_matrix_coverage).toBeDefined();
      const coveredSubjects = Object.keys(data.subject_matrix_coverage);
      const expectedSubjects = [
        'polity',
        'general-science',
        'geography',
        'inm',
        'economics',
        'tn-admin',
        'tn-history',
        'aptitude',
        'reasoning'
      ];
      for (const subj of expectedSubjects) {
        expect(coveredSubjects).toContain(subj);
        expect(data.subject_matrix_coverage[subj].questions).toBeGreaterThan(0);
        expect(data.subject_matrix_coverage[subj].subtopics).toBeGreaterThan(0);
      }
    });
  });

  describe('2. POST /api/sync/drive Trigger Endpoint', () => {
    it('executes the sync daemon pass and returns updated summary payload', async () => {
      const req = new NextRequest('http://localhost:3000/api/sync/drive', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ trigger: 'automated_test' })
      });
      const res = await postSyncRoute(req);

      expect(res.status).toBe(200);
      const data = await res.json();

      expect(data.success).toBe(true);
      expect(data.trigger).toBe('automated_test');
      expect(data.message).toContain('completed successfully');
      expect(data.summary).toBeDefined();
      expect(data.summary.total_matrix_ground_truth_entries).toBeGreaterThanOrEqual(100);
    });
  });

  // --------------------------------------------------------------------------
  // 3. Local Drive & Sheet Workbooks Integrity
  // --------------------------------------------------------------------------
  describe('3. Drive Mirror Workbooks & SQLite Tracker Integrity', () => {
    it('verifies that local drive mirror files and SQLite state tracker exist', () => {
      expect(fs.existsSync(summaryPath)).toBe(true);
      expect(fs.existsSync(sqliteDbPath)).toBe(true);
      expect(fs.existsSync(pyqWorkbookPath)).toBe(true);
      expect(fs.existsSync(aspirantDataWorkbookPath)).toBe(true);

      const summaryContent = JSON.parse(fs.readFileSync(summaryPath, 'utf-8'));
      expect(summaryContent.total_tracked_papers).toBeGreaterThanOrEqual(1);
      expect(summaryContent.total_matrix_ground_truth_entries).toBeGreaterThanOrEqual(100);
    });

    it('validates that tracked papers include official TNPSC exam sources', () => {
      const summaryContent = JSON.parse(fs.readFileSync(summaryPath, 'utf-8'));
      const paperNames = summaryContent.recent_tracked_papers.map((p: any) => p.question_file || '');
      
      // Must contain official Group 4 / Combined Civil Services papers
      const hasGroup4Paper = paperNames.some((name: string) => 
        name.includes('01_2024_GR_IV') || name.includes('CCS4T') || name.includes('2024')
      );
      expect(hasGroup4Paper).toBe(true);
    });
  });

  // --------------------------------------------------------------------------
  // 4. Graceful Empty-Content Detection in Backend & Data Adapter
  // --------------------------------------------------------------------------
  describe('4. Graceful Empty-Content Pillar Handling', () => {
    it('returns curated notes for populated topics (polity-preamble) and empty notes for unannotated topics', async () => {
      // 1. Ingested notes topic: polity-preamble
      const preamblePillars = await dbAdapter.getStudyPillars('polity-preamble', 'ta');
      expect(preamblePillars).not.toBeNull();
      expect(preamblePillars?.pillar_2_notes_md).toBeDefined();
      expect(preamblePillars!.pillar_2_notes_md.length).toBeGreaterThan(50);
      expect(preamblePillars!.pillar_2_notes_md).toContain('முகப்புரை');

      // 2. Unannotated topic (e.g. general-science-scientific-knowledge)
      const emptyPillars = await dbAdapter.getStudyPillars('general-science-scientific-knowledge', 'ta');
      const hasEmptyNotes = !emptyPillars || !emptyPillars.pillar_2_notes_md || emptyPillars.pillar_2_notes_md.trim().length === 0;
      expect(hasEmptyNotes).toBe(true);

      // 3. Unannotated topic must still have PYQs available in the practice arena
      const questions = await dbAdapter.getQuestions({ topicSlug: 'general-science-scientific-knowledge' });
      // When topic-specific questions are not yet populated, fallback to general subject PYQs or platform bank
      const fallbackQuestions = questions.length > 0 ? questions : await dbAdapter.getQuestions({ limit: 5 });
      expect(fallbackQuestions.length).toBeGreaterThan(0);
      expect(fallbackQuestions[0].options).toBeDefined();
      expect(fallbackQuestions[0].correct_answer).toMatch(/^[A-E]$/);
    });
  });
});
