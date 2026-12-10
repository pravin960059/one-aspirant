// ==============================================================================
// Aspirant Platform - Core TypeScript Types
// ==============================================================================

export type DifficultyTier = 'easy' | 'normal' | 'medium' | 'hard';
export type TestHubLevel = 1 | 2 | 3; // 1: PYQ, 2: Samacheer Book-Back, 3: High-Level / Assertion-Reason
export type LanguageCode = 'ta' | 'en';
export type QuestionType = 'mcq' | 'assertion_reason' | 'match_the_following' | 'chronological';

export interface Subject {
  id: string;
  slug: string;
  name_en: string;
  name_ta: string;
  icon_name: string;
  display_order: number;
  unit_number?: number;
  description_en?: string;
  description_ta?: string;
  topic_count?: number;
}

export interface SyllabusTopic {
  id: string;
  subject_id: string;
  chapter_slug: string;
  chapter_title_en: string;
  chapter_title_ta: string;
  topic_slug: string;
  title_en: string;
  title_ta: string;
  samacheer_classes: number[];
  display_order: number;
  unit_number?: number;
  question_counts?: {
    easy: number;
    normal: number;
    medium: number;
    hard: number;
    total: number;
  };
}

export interface SamacheerSourceItem {
  standard: string;
  subject: string;
  unit_title: string;
  page_numbers: string;
  curated_reference: string;
}

export interface TopicStudyPillars {
  id?: string;
  topic_id?: string;
  topic_slug: string;
  language_code: LanguageCode;
  pillar_1_approach_md: string;
  pillar_2_notes_md: string;
  pillar_3_sources_json: SamacheerSourceItem[];
  pillar_4_essential_concepts_md: string;
}

export interface QuestionOption {
  letter: 'A' | 'B' | 'C' | 'D' | 'E';
  text_ta: string;
  text_en: string;
  is_correct: boolean;
  distractor_trap_ta?: string;
  distractor_trap_en?: string;
  trap_type?: string;
}

export interface Question {
  id: string;
  exam_id: string;
  exam_name?: string;
  question_number: number;
  topic_id?: string;
  topic_slug: string;
  subject_slug?: string;
  difficulty_tier: DifficultyTier;
  test_hub_level: TestHubLevel;
  question_type: QuestionType;
  has_diagram: boolean;
  diagram_url?: string;
  question_stem_ta: string;
  question_stem_en: string;
  options: QuestionOption[];
  correct_answer: 'A' | 'B' | 'C' | 'D' | 'E';
  step_by_step_explanation_ta?: string;
  step_by_step_explanation_en?: string;
  shortcut_explanation_ta?: string;
  shortcut_explanation_en?: string;
  explanation_ta?: string;
  explanation_en?: string;
  mistake_traps_json?: Record<string, any>;
  samacheer_ref_json?: Record<string, any>;
  duplicate_cluster_id?: string;
  asked_count?: number;
  duplicate_exam_names?: string[];
  repeated_in?: string[];
  duplicate_instances?: Array<{
    question_id: string;
    exam_id: string;
    exam_name: string;
    exam_year: number;
    question_number: number;
    stem_ta: string;
    stem_en: string;
    correct_answer: string;
    similarity: number;
  }>;
  embedding_768?: number[];
  is_verified?: boolean;
  status?: 'verified' | 'needs_review';
}

export type UserRole = 'student_free' | 'student_pro' | 'admin';

export interface UserProfile {
  id: string;
  email?: string;
  phone?: string;
  display_name: string;
  role: UserRole;
  target_exam: string;
  preferred_language: 'ta' | 'en';
  district?: string;
  daily_goal_questions: number;
  current_streak_days: number;
  questions_solved_count: number;
  accuracy_percentage: number;
  subscription_tier: 'free' | 'pro';
  subscription_valid_until?: string;
  active_session_token?: string;
  weak_topics?: string[];
  revision_due_count?: number;
  created_at?: string;
}

export interface AuthSession {
  user: UserProfile;
  session_token: string;
  expires_at: number;
}

export interface SignupPayload {
  full_name: string;
  email: string;
  password?: string;
  phone?: string;
  target_exam: 'Group 4' | 'Group 2/2A' | 'Group 1';
  preferred_language: 'ta' | 'en';
  district: string;
  daily_goal_questions?: 25 | 50 | 100;
}

export interface OnboardingPayload {
  daily_goal_questions: 25 | 50 | 100;
  study_pace: 'casual' | 'regular' | 'intensive';
  target_exam_date?: string;
}

export interface UserQuestionAttempt {
  id: string;
  user_id: string;
  question_id: string;
  selected_option: 'A' | 'B' | 'C' | 'D' | 'E';
  is_correct: boolean;
  time_spent_seconds: number;
  fell_for_trap: boolean;
  trap_type?: string;
  attempted_at: string;
}

// ------------------------------------------------------------------------------
// SPRINT 5: Question Reports & Issue Queue Types
// ------------------------------------------------------------------------------
export type ReportIssueType = 'typo' | 'incorrect_key' | 'bad_formula' | 'missing_diagram' | 'other';

export interface QuestionReport {
  id: string;
  question_id: string;
  question_number: number;
  exam_id?: string;
  exam_name?: string;
  issue_type: ReportIssueType;
  description: string;
  user_id?: string;
  reporter_name?: string;
  status: 'pending' | 'in_review' | 'resolved';
  created_at: string;
  resolved_at?: string;
}

// ------------------------------------------------------------------------------
// SPRINT 5: Full-Length Timed Mock Exam Simulator Types
// ------------------------------------------------------------------------------
export interface MockExamSection {
  id: string;
  name_ta: string;
  name_en: string;
  start_idx: number; // 1-based question number
  end_idx: number;
  question_count: number;
  marks_per_question: number;
}

export interface MockExamMeta {
  id: string;
  exam_code: string;
  title_ta: string;
  title_en: string;
  category: 'Full Mock' | 'Mini Drill' | 'Subject Booster';
  year: number;
  total_questions: number;
  total_marks: number;
  duration_minutes: number;
  description_ta: string;
  description_en: string;
  is_full_length: boolean;
  sections: MockExamSection[];
}

export type OMRQuestionStatus =
  | 'not_visited'
  | 'not_answered'
  | 'answered'
  | 'marked_review'
  | 'answered_marked_review';

export interface ExamQuestionState {
  question_id: string;
  question_number: number;
  selected_option: 'A' | 'B' | 'C' | 'D' | 'E' | null;
  status: OMRQuestionStatus;
  time_spent_seconds: number;
}

export interface ExamSectionScore {
  section_name: string;
  score: number;
  max_score: number;
  total_questions: number;
  correct_count: number;
  incorrect_count: number;
  option_e_count: number;
  accuracy: number;
}

export interface ExamResultSummary {
  exam_id: string;
  exam_title_ta: string;
  exam_title_en: string;
  total_score: number;
  max_score: number;
  total_questions: number;
  answered_count: number;
  correct_count: number;
  incorrect_count: number;
  option_e_count: number;
  accuracy_percentage: number;
  time_taken_seconds: number;
  estimated_rank: number;
  total_aspirants_simulated: number;
  percentile: number;
  cutoff_threshold: number;
  is_qualified: boolean;
  section_breakdown: ExamSectionScore[];
  question_results: {
    question: Question;
    selected_option: 'A' | 'B' | 'C' | 'D' | 'E' | null;
    is_correct: boolean;
    fell_for_trap: boolean;
  }[];
}
