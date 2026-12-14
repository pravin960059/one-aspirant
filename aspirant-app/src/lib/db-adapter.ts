// ==============================================================================
// Aspirant Platform - Database Adapter (Supabase + Local JSON/Offline Fallback)
// SPRINT 5 Upgraded: Supports CMS, Split Studio, Importer, Reports & Mock Exams
// ==============================================================================

import {
  Subject,
  SyllabusTopic,
  TopicStudyPillars,
  Question,
  UserQuestionAttempt,
  UserProfile,
  LanguageCode,
  DifficultyTier,
  TestHubLevel,
  QuestionReport,
  MockExamMeta
} from '@/types';
// P1b: CLIENT-SAFE adapter. The seed question bank (826 questions with
// answers) must never be bundled into browser JS. Server routes use
// '@/lib/db-adapter.server', which loads the seed server-side only.
// This client adapter works from Supabase + localStorage customs only.
import { MOCK_EXAMS_CATALOG, INITIAL_QUESTION_REPORTS } from '@/data/mock-exams-data';
import { supabase, isSupabaseConfigured } from './supabase';

export interface QuestionFilters {
  topicSlug?: string;
  subjectSlug?: string;
  examId?: string;
  difficulty?: DifficultyTier;
  level?: TestHubLevel;
  hasDiagram?: boolean;
  needsReview?: boolean;
  search?: string;
  limit?: number;
  offset?: number;
}

export interface IDatabaseAdapter {
  getSubjects(): Promise<Subject[]>;
  getSubjectBySlug(slug: string): Promise<Subject | null>;
  getTopicsBySubject(subjectSlug: string): Promise<SyllabusTopic[]>;
  getTopicBySlug(topicSlug: string): Promise<SyllabusTopic | null>;
  getStudyPillars(topicSlug: string, lang?: LanguageCode): Promise<TopicStudyPillars | null>;
  saveStudyPillars(pillars: TopicStudyPillars): Promise<TopicStudyPillars>;
  getQuestions(filters?: QuestionFilters): Promise<Question[]>;
  getQuestionById(id: string): Promise<Question | null>;
  saveQuestion(question: Question): Promise<Question>;
  bulkImportQuestions(questions: Question[]): Promise<{ imported: number; duplicates: number; updated: number }>;
  getReports(): Promise<QuestionReport[]>;
  submitReport(report: Omit<QuestionReport, 'id' | 'created_at' | 'status'>): Promise<QuestionReport>;
  resolveReport(id: string): Promise<boolean>;
  getMockExams(): Promise<MockExamMeta[]>;
  getMockExamById(id: string): Promise<MockExamMeta | null>;
  getMockExamQuestions(examId: string): Promise<Question[]>;
  recordAttempt(attempt: Omit<UserQuestionAttempt, 'id' | 'attempted_at'>): Promise<UserQuestionAttempt>;
  getUserProfile(userId?: string): Promise<UserProfile>;
  getUserBookmarks(userId?: string): Promise<string[]>;
  toggleBookmark(questionId: string, userId?: string): Promise<boolean>;
}

// ------------------------------------------------------------------------------
// Local JSON / Offline Adapter (Runs 100% locally out-of-the-box)
// ------------------------------------------------------------------------------
class LocalJsonAdapter implements IDatabaseAdapter {
  // No bundled seed on the client (P1b) — populated from localStorage customs.
  private subjects: Subject[] = [];
  private topics: SyllabusTopic[] = [];
  private pillars: TopicStudyPillars[] = [];
  private questions: Question[] = [];
  private reports: QuestionReport[] = [...INITIAL_QUESTION_REPORTS];
  private mockExams: MockExamMeta[] = [...MOCK_EXAMS_CATALOG];

  private attempts: UserQuestionAttempt[] = [];
  private bookmarks: Set<string> = new Set();
  private userProfile: UserProfile = {
    id: 'local-aspirant-user',
    display_name: 'Civil Service Aspirant',
    role: 'student_free',
    target_exam: 'TNPSC Group 4 / Group 2',
    preferred_language: 'ta',
    district: 'Chennai',
    daily_goal_questions: 50,
    current_streak_days: 14,
    questions_solved_count: 38,
    accuracy_percentage: 84.2,
    subscription_tier: 'free',
    active_session_token: 'sess_local_adapter_token',
    weak_topics: ['polity-preamble', 'aptitude-compound-interest'],
    revision_due_count: 5
  };

  constructor() {
    // Client adapter starts empty (P1b); server adapter preloads the seed.
    this.questions = [];

    if (typeof window !== 'undefined') {
      try {
        const storedBookmarks = localStorage.getItem('aspirant_bookmarks');
        if (storedBookmarks) {
          this.bookmarks = new Set(JSON.parse(storedBookmarks));
        }
        const storedProfile = localStorage.getItem('aspirant_profile');
        if (storedProfile) {
          this.userProfile = { ...this.userProfile, ...JSON.parse(storedProfile) };
        }
        const storedReports = localStorage.getItem('aspirant_reports');
        if (storedReports) {
          this.reports = JSON.parse(storedReports);
        }
        const storedCustomQuestions = localStorage.getItem('aspirant_custom_questions');
        if (storedCustomQuestions) {
          const custom = JSON.parse(storedCustomQuestions) as Question[];
          const map = new Map<string, Question>();
          this.questions.forEach(q => map.set(q.id, q));
          custom.forEach(q => map.set(q.id, q));
          this.questions = Array.from(map.values());
        }
        const storedCustomPillars = localStorage.getItem('aspirant_custom_pillars');
        if (storedCustomPillars) {
          const customPillars = JSON.parse(storedCustomPillars) as TopicStudyPillars[];
          const pMap = new Map<string, TopicStudyPillars>();
          this.pillars.forEach(p => pMap.set(`${p.topic_slug}_${p.language_code}`, p));
          customPillars.forEach(p => pMap.set(`${p.topic_slug}_${p.language_code}`, p));
          this.pillars = Array.from(pMap.values());
        }
      } catch (e) {
        console.warn('LocalStorage not accessible in current environment', e);
      }
    }
  }

  async getSubjects(): Promise<Subject[]> {
    return this.subjects;
  }

  async getSubjectBySlug(slug: string): Promise<Subject | null> {
    return this.subjects.find(s => s.slug === slug) || null;
  }

  async getTopicsBySubject(subjectSlug: string): Promise<SyllabusTopic[]> {
    const subj = this.subjects.find(s => s.slug === subjectSlug);
    if (!subj) return [];
    return this.topics.filter(t => t.subject_id === subj.id);
  }

  async getTopicBySlug(topicSlug: string): Promise<SyllabusTopic | null> {
    return this.topics.find(t => t.topic_slug === topicSlug) || null;
  }

  async getStudyPillars(topicSlug: string, lang: LanguageCode = 'ta'): Promise<TopicStudyPillars | null> {
    const match = this.pillars.find(p => p.topic_slug === topicSlug && p.language_code === lang);
    if (match) return match;
    // Fallback to opposite language if preferred is missing
    const fallback = this.pillars.find(p => p.topic_slug === topicSlug);
    return fallback || null;
  }

  async saveStudyPillars(pillars: TopicStudyPillars): Promise<TopicStudyPillars> {
    const idx = this.pillars.findIndex(
      p => p.topic_slug === pillars.topic_slug && p.language_code === pillars.language_code
    );
    if (idx >= 0) {
      this.pillars[idx] = { ...this.pillars[idx], ...pillars };
    } else {
      this.pillars.push(pillars);
    }

    if (typeof window !== 'undefined') {
      try {
        localStorage.setItem('aspirant_custom_pillars', JSON.stringify(this.pillars));
      } catch (e) {
        // ignore
      }
    }
    return pillars;
  }

  async getQuestions(filters: QuestionFilters = {}): Promise<Question[]> {
    let result = [...this.questions];

    if (filters.topicSlug) {
      result = result.filter(q => q.topic_slug === filters.topicSlug);
    }
    if (filters.subjectSlug) {
      result = result.filter(q => q.subject_slug === filters.subjectSlug);
    }
    if (filters.examId) {
      result = result.filter(q => q.exam_id === filters.examId);
    }
    if (filters.difficulty) {
      result = result.filter(q => q.difficulty_tier === filters.difficulty);
    }
    if (filters.level) {
      result = result.filter(q => q.test_hub_level === filters.level);
    }
    if (filters.hasDiagram !== undefined) {
      result = result.filter(q => q.has_diagram === filters.hasDiagram);
    }
    if (filters.needsReview) {
      result = result.filter(q => q.is_verified === false || q.status === 'needs_review');
    }
    if (filters.search) {
      const s = filters.search.toLowerCase().trim();
      result = result.filter(
        q =>
          q.question_stem_ta?.toLowerCase().includes(s) ||
          q.question_stem_en?.toLowerCase().includes(s) ||
          q.question_number.toString() === s ||
          q.id.toLowerCase().includes(s)
      );
    }

    const offset = filters.offset || 0;
    const limit = filters.limit || result.length;
    return result.slice(offset, offset + limit);
  }

  async getQuestionById(id: string): Promise<Question | null> {
    const local = this.questions.find(q => q.id === id);
    if (local) return local;
    // P3a: seed no longer ships to clients — resolve via API.
    if (typeof window !== 'undefined') {
      try {
        const res = await fetch(`/api/questions/${encodeURIComponent(id)}`);
        const json = await res.json();
        if (json.success && json.data) return json.data as Question;
      } catch {
        // fall through
      }
    }
    return null;
  }

  async saveQuestion(question: Question): Promise<Question> {
    const idx = this.questions.findIndex(q => q.id === question.id);
    if (idx >= 0) {
      this.questions[idx] = { ...this.questions[idx], ...question };
    } else {
      this.questions.push(question);
    }

    if (typeof window !== 'undefined') {
      try {
        localStorage.setItem('aspirant_custom_questions', JSON.stringify(this.questions));
      } catch (e) {
        // ignore
      }
    }
    return question;
  }

  async bulkImportQuestions(newQuestions: Question[]): Promise<{ imported: number; duplicates: number; updated: number }> {
    let imported = 0;
    let duplicates = 0;
    let updated = 0;

    const existingMap = new Map<string, Question>();
    this.questions.forEach(q => existingMap.set(q.id, q));

    newQuestions.forEach(q => {
      // Check duplicate by id or (exam_id + question_number)
      const existing =
        existingMap.get(q.id) ||
        this.questions.find(eq => eq.exam_id === q.exam_id && eq.question_number === q.question_number);

      if (existing) {
        duplicates++;
        // Update existing with new metadata
        existingMap.set(existing.id, { ...existing, ...q, id: existing.id });
        updated++;
      } else {
        existingMap.set(q.id, q);
        imported++;
      }
    });

    this.questions = Array.from(existingMap.values());

    if (typeof window !== 'undefined') {
      try {
        localStorage.setItem('aspirant_custom_questions', JSON.stringify(this.questions));
      } catch (e) {
        // ignore
      }
    }

    return { imported, duplicates, updated };
  }

  async getReports(): Promise<QuestionReport[]> {
    return this.reports;
  }

  async submitReport(report: Omit<QuestionReport, 'id' | 'created_at' | 'status'>): Promise<QuestionReport> {
    const newReport: QuestionReport = {
      ...report,
      id: `rep_${Date.now()}_${Math.random().toString(36).substring(2, 6)}`,
      status: 'pending',
      created_at: new Date().toISOString()
    };
    this.reports.unshift(newReport);

    if (typeof window !== 'undefined') {
      try {
        localStorage.setItem('aspirant_reports', JSON.stringify(this.reports));
      } catch (e) {
        // ignore
      }
    }
    return newReport;
  }

  async resolveReport(id: string): Promise<boolean> {
    const report = this.reports.find(r => r.id === id);
    if (report) {
      report.status = 'resolved';
      report.resolved_at = new Date().toISOString();
      if (typeof window !== 'undefined') {
        try {
          localStorage.setItem('aspirant_reports', JSON.stringify(this.reports));
        } catch (e) {
          // ignore
        }
      }
      return true;
    }
    return false;
  }

  async getMockExams(): Promise<MockExamMeta[]> {
    return this.mockExams;
  }

  async getMockExamById(id: string): Promise<MockExamMeta | null> {
    return this.mockExams.find(e => e.id === id) || null;
  }

  async getMockExamQuestions(examId: string): Promise<Question[]> {
    if (examId === 'tnpsc-g4-2024-full') {
      return this.questions
        .filter(q => q.exam_id === 'TNPSC_G4_2024')
        .sort((a, b) => a.question_number - b.question_number);
    }
    if (examId === 'tnpsc-g4-2022-full') {
      return this.questions
        .filter(q => q.exam_id === 'TNPSC_G4_2022')
        .sort((a, b) => a.question_number - b.question_number);
    }
    if (examId === 'mini-gs-drill') {
      // 25 General Studies questions (Qs 101 to 125 of 2024)
      const subset = this.questions
        .filter(q => q.exam_id === 'TNPSC_G4_2024' && q.question_number >= 101 && q.question_number <= 125)
        .sort((a, b) => a.question_number - b.question_number);
      // Remap question numbers to 1..25 for clean simulator experience
      return subset.map((q, idx) => ({ ...q, question_number: idx + 1 }));
    }
    if (examId === 'mini-aptitude-sprint') {
      // 25 Aptitude questions (Qs 176 to 200 of 2024)
      const subset = this.questions
        .filter(q => q.exam_id === 'TNPSC_G4_2024' && q.question_number >= 176 && q.question_number <= 200)
        .sort((a, b) => a.question_number - b.question_number);
      return subset.map((q, idx) => ({ ...q, question_number: idx + 1 }));
    }
    if (examId === 'general-tamil-booster') {
      // 50 General Tamil questions (Qs 1 to 50 of 2024)
      const subset = this.questions
        .filter(q => q.exam_id === 'TNPSC_G4_2024' && q.question_number >= 1 && q.question_number <= 50)
        .sort((a, b) => a.question_number - b.question_number);
      return subset.map((q, idx) => ({ ...q, question_number: idx + 1 }));
    }

    // Default fallback: return first 25 questions
    return this.questions.slice(0, 25);
  }

  async recordAttempt(attempt: Omit<UserQuestionAttempt, 'id' | 'attempted_at'>): Promise<UserQuestionAttempt> {
    const fullAttempt: UserQuestionAttempt = {
      ...attempt,
      id: `attempt_${Date.now()}_${Math.random().toString(36).substring(2, 7)}`,
      attempted_at: new Date().toISOString()
    };
    this.attempts.push(fullAttempt);

    // Update telemetry in userProfile
    this.userProfile.questions_solved_count++;
    const totalCorrect = this.attempts.filter(a => a.is_correct).length;
    this.userProfile.accuracy_percentage = Number(((totalCorrect / this.attempts.length) * 100).toFixed(1));

    if (typeof window !== 'undefined') {
      try {
        localStorage.setItem('aspirant_profile', JSON.stringify(this.userProfile));
      } catch (e) {
        // ignore
      }
    }
    return fullAttempt;
  }

  async getUserProfile(userId?: string): Promise<UserProfile> {
    return this.userProfile;
  }

  private persistBookmarksLocally() {
    if (typeof window !== 'undefined') {
      try {
        localStorage.setItem('aspirant_bookmarks', JSON.stringify(Array.from(this.bookmarks)));
      } catch (e) {
        // ignore
      }
    }
  }

  async getUserBookmarks(userId?: string): Promise<string[]> {
    // P3a: server-synced per user when signed in; localStorage fallback otherwise.
    if (typeof window !== 'undefined') {
      try {
        const res = await fetch('/api/bookmarks');
        const json = await res.json();
        if (json.success && Array.isArray(json.bookmarks)) {
          this.bookmarks = new Set(json.bookmarks);
          this.persistBookmarksLocally();
          return json.bookmarks;
        }
      } catch {
        // fall through to local
      }
    }
    return Array.from(this.bookmarks);
  }

  async toggleBookmark(questionId: string, userId?: string): Promise<boolean> {
    if (typeof window !== 'undefined') {
      try {
        const res = await fetch('/api/bookmarks', {
          method: 'POST',
          headers: { 'Content-Type': 'application/json' },
          body: JSON.stringify({ question_id: questionId }),
        });
        const json = await res.json();
        if (json.success && Array.isArray(json.bookmarks)) {
          this.bookmarks = new Set(json.bookmarks);
          this.persistBookmarksLocally();
          return Boolean(json.bookmarked);
        }
      } catch {
        // fall through to local toggle
      }
    }
    const isBookmarked = this.bookmarks.has(questionId);
    if (isBookmarked) {
      this.bookmarks.delete(questionId);
    } else {
      this.bookmarks.add(questionId);
    }
    this.persistBookmarksLocally();
    return !isBookmarked;
  }
}

// ------------------------------------------------------------------------------
// Supabase Cloud Adapter (Delegates to PostgreSQL when configured)
// ------------------------------------------------------------------------------
class SupabaseAdapter implements IDatabaseAdapter {
  private fallback = new LocalJsonAdapter();

  async getSubjects(): Promise<Subject[]> {
    if (!supabase) return this.fallback.getSubjects();
    const { data, error } = await supabase.from('subjects').select('*').order('display_order', { ascending: true });
    if (error || !data || data.length === 0) return this.fallback.getSubjects();
    return data as Subject[];
  }

  async getSubjectBySlug(slug: string): Promise<Subject | null> {
    if (!supabase) return this.fallback.getSubjectBySlug(slug);
    const { data, error } = await supabase.from('subjects').select('*').eq('slug', slug).single();
    if (error || !data) return this.fallback.getSubjectBySlug(slug);
    return data as Subject;
  }

  async getTopicsBySubject(subjectSlug: string): Promise<SyllabusTopic[]> {
    if (!supabase) return this.fallback.getTopicsBySubject(subjectSlug);
    const subj = await this.getSubjectBySlug(subjectSlug);
    if (!subj) return [];
    const { data, error } = await supabase
      .from('syllabus_topics')
      .select('*')
      .eq('subject_id', subj.id)
      .order('display_order', { ascending: true });
    if (error || !data) return this.fallback.getTopicsBySubject(subjectSlug);
    return data as SyllabusTopic[];
  }

  async getTopicBySlug(topicSlug: string): Promise<SyllabusTopic | null> {
    if (!supabase) return this.fallback.getTopicBySlug(topicSlug);
    const { data, error } = await supabase.from('syllabus_topics').select('*').eq('topic_slug', topicSlug).single();
    if (error || !data) return this.fallback.getTopicBySlug(topicSlug);
    return data as SyllabusTopic;
  }

  async getStudyPillars(topicSlug: string, lang: LanguageCode = 'ta'): Promise<TopicStudyPillars | null> {
    if (!supabase) return this.fallback.getStudyPillars(topicSlug, lang);
    const topic = await this.getTopicBySlug(topicSlug);
    if (!topic) return null;
    const { data, error } = await supabase
      .from('topic_study_pillars')
      .select('*')
      .eq('topic_id', topic.id)
      .eq('language_code', lang)
      .maybeSingle();
    if (error || !data) return this.fallback.getStudyPillars(topicSlug, lang);
    return { ...data, topic_slug: topicSlug } as TopicStudyPillars;
  }

  async saveStudyPillars(pillars: TopicStudyPillars): Promise<TopicStudyPillars> {
    return this.fallback.saveStudyPillars(pillars);
  }

  async getQuestions(filters: QuestionFilters = {}): Promise<Question[]> {
    return this.fallback.getQuestions(filters);
  }

  async getQuestionById(id: string): Promise<Question | null> {
    return this.fallback.getQuestionById(id);
  }

  async saveQuestion(question: Question): Promise<Question> {
    return this.fallback.saveQuestion(question);
  }

  async bulkImportQuestions(questions: Question[]): Promise<{ imported: number; duplicates: number; updated: number }> {
    return this.fallback.bulkImportQuestions(questions);
  }

  async getReports(): Promise<QuestionReport[]> {
    return this.fallback.getReports();
  }

  async submitReport(report: Omit<QuestionReport, 'id' | 'created_at' | 'status'>): Promise<QuestionReport> {
    return this.fallback.submitReport(report);
  }

  async resolveReport(id: string): Promise<boolean> {
    return this.fallback.resolveReport(id);
  }

  async getMockExams(): Promise<MockExamMeta[]> {
    return this.fallback.getMockExams();
  }

  async getMockExamById(id: string): Promise<MockExamMeta | null> {
    return this.fallback.getMockExamById(id);
  }

  async getMockExamQuestions(examId: string): Promise<Question[]> {
    return this.fallback.getMockExamQuestions(examId);
  }

  async recordAttempt(attempt: Omit<UserQuestionAttempt, 'id' | 'attempted_at'>): Promise<UserQuestionAttempt> {
    if (supabase) {
      try {
        const { data } = await supabase.from('user_question_attempts').insert(attempt).select().single();
        if (data) return data as UserQuestionAttempt;
      } catch (e) {
        console.warn('Could not persist attempt to Supabase, saving to local adapter', e);
      }
    }
    return this.fallback.recordAttempt(attempt);
  }

  async getUserProfile(userId?: string): Promise<UserProfile> {
    return this.fallback.getUserProfile(userId);
  }

  async getUserBookmarks(userId?: string): Promise<string[]> {
    return this.fallback.getUserBookmarks(userId);
  }

  async toggleBookmark(questionId: string, userId?: string): Promise<boolean> {
    return this.fallback.toggleBookmark(questionId, userId);
  }
}

// ------------------------------------------------------------------------------
// Adapter Factory
// ------------------------------------------------------------------------------
const forceLocal = process.env.NEXT_PUBLIC_DATA_SOURCE_MODE === 'local';

export const dbAdapter: IDatabaseAdapter = (!forceLocal && isSupabaseConfigured)
  ? new SupabaseAdapter()
  : new LocalJsonAdapter();

export function getDatabaseAdapter(): IDatabaseAdapter {
  return dbAdapter;
}
