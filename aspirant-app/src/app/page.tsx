'use client';

import React, { useState, useEffect, useMemo, useRef } from 'react';
import Link from 'next/link';
import {
  BookOpen,
  Scale,
  Calculator,
  Atom,
  Hourglass,
  Globe2,
  Flag,
  Landmark,
  TrendingUp,
  Sparkles,
  Brain,
  CheckCircle2,
  XCircle,
  AlertTriangle,
  Lightbulb,
  Bookmark,
  ChevronRight,
  ChevronDown,
  RotateCcw,
  Flame,
  Award,
  ChevronLeft,
  Lock,
  Unlock,
  Search,
  Menu,
  X,
  Target,
  BarChart3,
  Layers,
  Zap,
  Check,
  ShieldAlert,
  User,
  ArrowRight,
  Pencil,
  PenTool
} from 'lucide-react';
import { dbAdapter } from '@/lib/db-adapter';
import {
  Subject,
  SyllabusTopic,
  TopicStudyPillars,
  Question,
  TestHubLevel
} from '@/types';
import { MathView } from '@/components/MathView';
import { MatchQuestionView } from '@/components/MatchQuestionView';
import { DiagramLightbox } from '@/components/DiagramLightbox';
import { QuestionPaperOverlay, type PaperStroke } from '@/components/QuestionPaperOverlay';
import { ProPassModal } from '@/components/ProPassModal';
import { ReportIssueModal } from '@/components/ReportIssueModal';
import { SearchModal } from '@/components/SearchModal';
import { PyqCompareModal } from '@/components/PyqCompareModal';
import { AiDoubtDrawer } from '@/components/AiDoubtDrawer';
import { ContentShield } from '@/components/security/ContentShield';
import { decryptPayload, generateRequestSignature } from '@/lib/payload-crypto';
import {
  getCachedTopic,
  setCachedTopic,
  getCachedQuestions,
  setCachedQuestions,
  recordMistakeToRevisionQueue
} from '@/lib/cache/indexed-db';
import { AuthService } from '@/lib/auth';

import { TopNavbar, DisplayLangMode } from '@/components/TopNavbar';
import { FontLoader } from '@/components/FontLoader';
import { AuthModal } from '@/components/AuthModal';
import { ScratchpadModal } from '@/components/scratchpad/ScratchpadModal';
import { MobileBottomNav } from '@/components/navigation/MobileBottomNav';
import { ProtectedBookViewer } from '@/components/ProtectedBookViewer';

const SUBJECT_ICONS: Record<string, React.ReactNode> = {
  'general-tamil': <BookOpen className="w-4 h-4" />,
  'general-science': <Atom className="w-4 h-4" />,
  'geography': <Globe2 className="w-4 h-4" />,
  'inm': <Flag className="w-4 h-4" />,
  'polity': <Scale className="w-4 h-4" />,
  'tn-admin': <Landmark className="w-4 h-4" />,
  'economics': <TrendingUp className="w-4 h-4" />,
  'tn-culture': <Sparkles className="w-4 h-4" />,
  'tn-history': <Hourglass className="w-4 h-4" />,
  'aptitude': <Calculator className="w-4 h-4" />,
  'reasoning': <Brain className="w-4 h-4" />
};

const PHASE_1_SUBJECT_SLUGS = ['polity'];
const ENABLE_PHASE_2_FEATURES = false; // Payment (Pro Pass) & AI Doubt Mentor deferred to Phase 2

export default function W3PrepMainPage({ initialTopicSlug }: { initialTopicSlug?: string } = {}) {
  // Global & Layout States
  const [isAuthenticated, setIsAuthenticated] = useState<boolean>(false);
  const [langMode, setLangMode] = useState<DisplayLangMode>('en'); // English-First Default
  const [isProUnlocked, setIsProUnlocked] = useState<boolean>(false);
  const [isProModalOpen, setIsProModalOpen] = useState<boolean>(false);
  const [isAuthModalOpen, setIsAuthModalOpen] = useState<boolean>(false);
  const [authModalTab, setAuthModalTab] = useState<'signin' | 'signup'>('signin');
  const [isProgressOpen, setIsProgressOpen] = useState<boolean>(false);
  const progressDropdownRef = useRef<HTMLDivElement>(null);

  // Close progress dropdown on click outside
  useEffect(() => {
    function handleClickOutside(e: MouseEvent) {
      if (progressDropdownRef.current && !progressDropdownRef.current.contains(e.target as Node)) {
        setIsProgressOpen(false);
      }
    }
    document.addEventListener('mousedown', handleClickOutside);
    return () => document.removeEventListener('mousedown', handleClickOutside);
  }, []);

  // Data States (Phase 1: Indian Polity only) — loaded via API (P1b: no client seed)
  const [subjects, setSubjects] = useState<Subject[]>([]);
  const [selectedSubject, setSelectedSubject] = useState<string>('polity');
  const [topics, setTopics] = useState<SyllabusTopic[]>([]);
  const [selectedTopic, setSelectedTopic] = useState<string>(initialTopicSlug || 'polity-preamble');
  const [pillarsTa, setPillarsTa] = useState<TopicStudyPillars | null>(null);
  const [pillarsEn, setPillarsEn] = useState<TopicStudyPillars | null>(null);

  // Sync topics when selectedSubject changes (via API, P1b)
  useEffect(() => {
    let cancelled = false;
    (async () => {
      try {
        const res = await fetch(`/api/subjects/${selectedSubject}/topics`);
        const json = await res.json();
        if (cancelled || !json.success || !json.data) return;
        const filtered = json.data as SyllabusTopic[];
        setTopics(filtered);
        if (filtered.length > 0 && !filtered.some(t => t.topic_slug === selectedTopic)) {
          setSelectedTopic(filtered[0].topic_slug);
        }
      } catch {
        // Keep previous topics on failure.
      }
    })();
    return () => { cancelled = true; };
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [selectedSubject]);

  // Support initialTopicSlug from dynamic route (via API, P1b)
  useEffect(() => {
    if (!initialTopicSlug) return;
    let cancelled = false;
    (async () => {
      try {
        const res = await fetch(`/api/topics/${initialTopicSlug}`);
        const json = await res.json();
        if (cancelled || !json.success) return;
        const topic = json.data?.topic as SyllabusTopic | undefined;
        if (topic) {
          const subj = subjects.find(s => s.id === topic.subject_id);
          if (subj) setSelectedSubject(subj.slug);
        }
        setSelectedTopic(initialTopicSlug);
      } catch {
        // ignore
      }
    })();
    return () => { cancelled = true; };
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [initialTopicSlug, subjects]);

  // 5 Pillars active section state (Default to 'approach' or 'notes')
  const [activePillarTab, setActivePillarTab] = useState<'notes' | 'approach' | 'sources' | 'concepts' | 'practice'>('approach');
  const [testLevelFilter, setTestLevelFilter] = useState<TestHubLevel | 'all'>('all');

  // Question & Attempt States
  // Questions load via /api/topics/[slug]/questions + IndexedDB cache (P1b)
  const [questions, setQuestions] = useState<Question[]>([]);
  const [activeQuestionIdx, setActiveQuestionIdx] = useState<number>(0);
  // P3b: real time-on-question (was hard-coded 18500ms for every answer)
  const questionShownAtRef = useRef<number>(Date.now());
  useEffect(() => {
    questionShownAtRef.current = Date.now();
  }, [activeQuestionIdx, selectedTopic]);
  const [pendingOption, setPendingOption] = useState<'A' | 'B' | 'C' | 'D' | 'E' | null>(null);
  const [selectedOption, setSelectedOption] = useState<'A' | 'B' | 'C' | 'D' | 'E' | null>(null);
  const [showExplanation, setShowExplanation] = useState<boolean>(false);
  const [explanationMode, setExplanationMode] = useState<'steps' | 'shortcut'>('steps');
  const [attemptDiagnosis, setAttemptDiagnosis] = useState<any>(null);
  const [bookmarks, setBookmarks] = useState<string[]>([]);
  const [isReportModalOpen, setIsReportModalOpen] = useState<boolean>(false);
  const [isSearchModalOpen, setIsSearchModalOpen] = useState<boolean>(false);
  const [isCompareModalOpen, setIsCompareModalOpen] = useState<boolean>(false);
  const [isAiDoubtDrawerOpen, setIsAiDoubtDrawerOpen] = useState<boolean>(false);
  const [isScratchpadOpen, setIsScratchpadOpen] = useState<boolean>(false);
  const [isPaperPenActive, setIsPaperPenActive] = useState<boolean>(false);
  const [paperStrokesMap, setPaperStrokesMap] = useState<Record<string, PaperStroke[]>>({});

  // User Telemetry (P3b: starts at real zeros; filled from the signed-in
  // user's server profile — guests never see fake numbers)
  const [telemetry, setTelemetry] = useState({
    solved: 0,
    accuracy: 0,
    streak: 0,
    trapsAvoided: 0,
    trapsFallen: 0
  });

  // 1. Initial Load: Auth Session, Preferred Language, Subjects & Bookmarks
  useEffect(() => {
    const session = AuthService.getClientSession();
    setIsAuthenticated(Boolean(session && session.user));
    // P0: Pro state derives from the signed-in user's real entitlement only.
    setIsProUnlocked(Boolean(
      session?.user &&
      (session.user.role === 'admin' ||
        session.user.role === 'student_pro' ||
        session.user.subscription_tier === 'pro')
    ));

    // P3b: explicit in-app language choice wins; then profile preference.
    const storedLang =
      typeof window !== 'undefined'
        ? (localStorage.getItem('aspirant_default_lang') as 'en' | 'ta' | 'both' | null)
        : null;
    const savedLang = storedLang || session?.user?.preferred_language || null;
    if (savedLang === 'ta' || savedLang === 'en' || savedLang === 'both') {
      setLangMode(savedLang);
    }

    async function loadInitial() {
      try {
        const res = await fetch('/api/subjects', {
          headers: {
            'X-Aspirant-Sig': generateRequestSignature()
          }
        });
        const json = await res.json();
        if (json.success && json.data) {
          const phase1Subjects = (json.data as Subject[]).filter(s => PHASE_1_SUBJECT_SLUGS.includes(s.slug));
          if (phase1Subjects.length > 0) setSubjects(phase1Subjects);
          if (json.user_streak !== undefined && json.user_solved !== undefined) {
            setTelemetry(prev => ({
              ...prev,
              streak: json.user_streak ?? 0,
              solved: json.user_solved ?? 0,
              accuracy: json.user_accuracy ?? 0
            }));
          }
        } else {
          const direct = (await dbAdapter.getSubjects()).filter(s => PHASE_1_SUBJECT_SLUGS.includes(s.slug));
          if (direct.length > 0) setSubjects(direct);
        }
      } catch {
        const direct = (await dbAdapter.getSubjects()).filter(s => PHASE_1_SUBJECT_SLUGS.includes(s.slug));
        if (direct.length > 0) setSubjects(direct);
      }

      const bms = await dbAdapter.getUserBookmarks();
      setBookmarks(bms);
    }
    loadInitial();
  }, []);

  // Global Ctrl+K / Cmd+K Search Palette listener
  useEffect(() => {
    const handleGlobalKeyDown = (e: KeyboardEvent) => {
      if ((e.ctrlKey || e.metaKey) && e.key.toLowerCase() === 'k') {
        e.preventDefault();
        setIsSearchModalOpen(prev => !prev);
      }
      if (e.key.toLowerCase() === 's' && !['INPUT', 'TEXTAREA'].includes((e.target as HTMLElement)?.tagName)) {
        e.preventDefault();
        if (!AuthService.getClientSession()) {
          setIsAuthModalOpen(true);
          return;
        }
        setIsScratchpadOpen(prev => !prev);
      }
      if (e.key.toLowerCase() === 'p' && !['INPUT', 'TEXTAREA'].includes((e.target as HTMLElement)?.tagName)) {
        e.preventDefault();
        if (!AuthService.getClientSession()) {
          setIsAuthModalOpen(true);
          return;
        }
        setIsPaperPenActive(prev => !prev);
      }
    };
    window.addEventListener('keydown', handleGlobalKeyDown);
    return () => window.removeEventListener('keydown', handleGlobalKeyDown);
  }, []);

  // 2. Load Topic Study Pillars & Questions when topic changes
  useEffect(() => {
    let isCurrent = true;
    async function fetchTopicDetails() {
      if (!selectedTopic) return;
      setActiveQuestionIdx(0);
      setSelectedOption(null);
      setShowExplanation(false);
      setAttemptDiagnosis(null);

      // Instant Local-First Cache Hit (<15ms)
      const cached = await getCachedTopic(selectedTopic);
      if (!isCurrent) return;
      if (cached?.pillars) {
        setPillarsTa(cached.pillars.ta || null);
        setPillarsEn(cached.pillars.en || null);
      } else {
        setPillarsTa(null);
        setPillarsEn(null);
      }

      try {
        const res = await fetch(`/api/topics/${selectedTopic}`, {
          headers: {
            'X-Aspirant-Sig': generateRequestSignature()
          }
        });
        const json = await res.json();
        if (!isCurrent) return;
        if (json.success && json.data?.pillars) {
          setPillarsTa(json.data.pillars.ta || null);
          setPillarsEn(json.data.pillars.en || null);
          await setCachedTopic(selectedTopic, json.data);
        } else if (!cached) {
          const [ta, en] = await Promise.all([
            dbAdapter.getStudyPillars(selectedTopic, 'ta'),
            dbAdapter.getStudyPillars(selectedTopic, 'en')
          ]);
          if (!isCurrent) return;
          setPillarsTa(ta || null);
          setPillarsEn(en || null);
        }
      } catch {
        if (!cached) {
          const [ta, en] = await Promise.all([
            dbAdapter.getStudyPillars(selectedTopic, 'ta'),
            dbAdapter.getStudyPillars(selectedTopic, 'en')
          ]);
          if (!isCurrent) return;
          setPillarsTa(ta || null);
          setPillarsEn(en || null);
        }
      }

      // Fetch questions with level filter
      const qParams = new URLSearchParams();
      if (testLevelFilter !== 'all') qParams.set('level', String(testLevelFilter));

      const qCacheKey = `${selectedTopic}:level_${testLevelFilter}:${isProUnlocked ? 'pro' : 'free'}`;
      const cachedQ = await getCachedQuestions(qCacheKey);
      if (!isCurrent) return;
      if (cachedQ && cachedQ.length > 0) {
        setQuestions(cachedQ);
      }

      try {
        const sig = generateRequestSignature();
        const headers: Record<string, string> = {
          'X-Aspirant-Sig': sig
        };
        // Entitlement is carried by the httpOnly signed session cookie (P0).

        const qRes = await fetch(`/api/topics/${selectedTopic}/questions?${qParams.toString()}`, {
          headers
        });
        const qJson = await qRes.json();
        if (!isCurrent) return;
        let fetchedQuestions: Question[] = [];

        if (qJson.success) {
          if (qJson.encrypted && qJson.payload) {
            fetchedQuestions = decryptPayload<Question[]>(qJson);
          } else if (qJson.data) {
            fetchedQuestions = qJson.data;
          }
        }

        const hasSession = Boolean(AuthService.getClientSession());
        const withGuestGate = (arr: Question[]): Question[] => {
          if (hasSession || arr.length <= 3) return arr;
          const preview = arr.slice(0, 3);
          const lockedPlaceholders: Question[] = arr.slice(3).map((q, idx) => ({
            ...q,
            id: `locked-q${idx + 4}-preview`,
            question_number: idx + 4,
            question_stem_en: 'Sign in to continue practicing all official TNPSC Polity questions.',
            question_stem_ta: 'அனைத்து TNPSC வினாக்களையும் தொடர உள்நுழையவும்.',
            has_diagram: false,
            diagram_url: undefined,
            step_by_step_explanation_en: '',
            step_by_step_explanation_ta: '',
            shortcut_explanation_en: '',
            shortcut_explanation_ta: ''
          }));
          return [...preview, ...lockedPlaceholders];
        };

        if (fetchedQuestions.length > 0) {
          const gated = withGuestGate(fetchedQuestions);
          setQuestions(gated);
          await setCachedQuestions(qCacheKey, gated);
        } else if (!cachedQ) {
          const fallback = await dbAdapter.getQuestions({
            topicSlug: selectedTopic,
            level: testLevelFilter === 'all' ? undefined : testLevelFilter
          });
          const usable = fallback.length > 0 ? fallback : await dbAdapter.getQuestions({ limit: 10 });
          if (!isCurrent) return;
          setQuestions(withGuestGate(usable));
        }
      } catch {
        if (!cachedQ) {
          const hasSession = Boolean(AuthService.getClientSession());
          const fallback = await dbAdapter.getQuestions({
            topicSlug: selectedTopic,
            level: testLevelFilter === 'all' ? undefined : testLevelFilter
          });
          const usable = fallback.length > 0 ? fallback : await dbAdapter.getQuestions({ limit: 10 });
          if (!isCurrent) return;
          if (hasSession || usable.length <= 3) {
            setQuestions(usable);
          } else {
            setQuestions([...usable.slice(0, 3), { ...usable[3], id: 'locked-q4-preview', question_number: 4 }]);
          }
        }
      }

      if (!isCurrent) return;
    }
    fetchTopicDetails();
    return () => {
      isCurrent = false;
    };
  }, [selectedTopic, testLevelFilter, isProUnlocked]);

  const currentQ = useMemo(() => questions[activeQuestionIdx] || null, [questions, activeQuestionIdx]);

  // Pick Option (before submitting)
  const handleSelectOption = (letter: 'A' | 'B' | 'C' | 'D' | 'E') => {
    if (selectedOption !== null || !currentQ) return;
    setPendingOption(letter);
  };

  // Submit Answer (reveals official key, explanations & saves wrong answers to Revision Queue)
  const handleSubmitAnswer = async () => {
    if (selectedOption !== null || !pendingOption || !currentQ) return;
    const letter = pendingOption;
    setSelectedOption(letter);
    setShowExplanation(true);

    const localIsCorrect = letter === currentQ.correct_answer;

    try {
      const session = AuthService.getClientSession();
      const currentUserId = session?.user?.id || 'local-aspirant-user';

      const res = await fetch('/api/attempts', {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json',
          'X-Aspirant-Sig': generateRequestSignature()
        },
        body: JSON.stringify({
          question_id: currentQ.id,
          selected_option: letter,
          user_id: currentUserId,
          time_spent_ms: Math.max(0, Date.now() - questionShownAtRef.current)
        })
      });
      const json = await res.json();
      if (json.success) {
        setAttemptDiagnosis(json.data.mistake_diagnosis);
        if (json.data.user_telemetry) {
          const ut = json.data.user_telemetry;
          setTelemetry(prev => ({
            ...prev,
            solved: ut.questions_solved,
            accuracy: ut.accuracy_percentage,
            streak: ut.streak_days ?? prev.streak,
            // P3b: server trap totals when available, else local increment.
            trapsAvoided: ut.traps_avoided > 0 ? ut.traps_avoided : (json.data.is_correct ? prev.trapsAvoided + 1 : prev.trapsAvoided),
            trapsFallen: ut.traps_fallen > 0 ? ut.traps_fallen : (!json.data.is_correct && json.data.fell_for_trap ? prev.trapsFallen + 1 : prev.trapsFallen)
          }));
        }
        if (!json.data.is_correct && currentQ) {
          await recordMistakeToRevisionQueue({
            question_id: currentQ.id,
            question_number: currentQ.question_number,
            exam_name: currentQ.exam_name,
            question_stem_ta: currentQ.question_stem_ta,
            question_stem_en: currentQ.question_stem_en,
            correct_answer: currentQ.correct_answer,
            selected_wrong_option: letter,
            trap_type: json.data.mistake_diagnosis?.trap_type || 'Common Distractor',
            mistake_explanation_ta: json.data.mistake_diagnosis?.explanation_ta || '',
            mistake_explanation_en: json.data.mistake_diagnosis?.explanation_en || ''
          });
        }
        return;
      }
    } catch {
      // Local fallback execution below
    }

    const optObj = currentQ.options.find(o => o.letter === letter);
    setAttemptDiagnosis(!localIsCorrect && optObj?.distractor_trap_ta ? {
      fell_for_trap: true,
      trap_type: optObj.trap_type || 'Trap Alert',
      explanation_ta: optObj.distractor_trap_ta,
      explanation_en: optObj.distractor_trap_en
    } : null);

    if (!localIsCorrect) {
      await recordMistakeToRevisionQueue({
        question_id: currentQ.id,
        question_number: currentQ.question_number,
        exam_name: currentQ.exam_name,
        question_stem_ta: currentQ.question_stem_ta,
        question_stem_en: currentQ.question_stem_en,
        correct_answer: currentQ.correct_answer,
        selected_wrong_option: letter,
        trap_type: optObj?.trap_type || 'Common Distractor',
        mistake_explanation_ta: optObj?.distractor_trap_ta || '',
        mistake_explanation_en: optObj?.distractor_trap_en || ''
      });
    }
  };

  const handleToggleBookmark = async () => {
    if (!currentQ) return;
    await dbAdapter.toggleBookmark(currentQ.id);
    const bms = await dbAdapter.getUserBookmarks();
    setBookmarks(bms);
  };

  const isCurrentBookmarked = currentQ ? bookmarks.includes(currentQ.id) : false;

  // Filtered topics based on search or subject
  const filteredTopics = useMemo(() => {
    return topics;
  }, [topics]);

  // Pillar text resolver based on global language mode
  const currentPillarContent = (taText?: string, enText?: string) => {
    if (langMode === 'ta') return taText || enText || '';
    if (langMode === 'en') return enText || taText || '';
    if (taText && enText && taText !== enText) {
      return `${taText}\n\n---\n\n### In English:\n${enText}`;
    }
    return taText || enText || '';
  };

  const activeTopicObj = topics.find(t => t.topic_slug === selectedTopic);

  // Empty notes detection
  const isNotesEmpty = useMemo(() => {
    const hasNotes = Boolean(
      (pillarsTa?.pillar_2_notes_md && pillarsTa.pillar_2_notes_md.trim().length > 0) ||
      (pillarsEn?.pillar_2_notes_md && pillarsEn.pillar_2_notes_md.trim().length > 0) ||
      (pillarsTa?.pillar_1_approach_md && pillarsTa.pillar_1_approach_md.trim().length > 0) ||
      (pillarsEn?.pillar_1_approach_md && pillarsEn.pillar_1_approach_md.trim().length > 0)
    );
    return !hasNotes;
  }, [pillarsTa, pillarsEn]);

  // Resolve a topic's subject via API (P1b: no client seed lookup)
  const resolveTopicSubject = async (slug: string) => {
    try {
      const res = await fetch(`/api/topics/${slug}`);
      const json = await res.json();
      const topic = json?.data?.topic;
      const subj = topic ? subjects.find(s => s.id === topic.subject_id) : undefined;
      if (subj) setSelectedSubject(subj.slug);
    } catch {
      // ignore
    }
  };

  // Helper to handle pillar tab selection
  const handleTabClick = (tabId: 'notes' | 'approach' | 'sources' | 'concepts' | 'practice') => {
    setActivePillarTab(tabId);
  };

  return (
    <div className="min-h-screen bg-[#f8fafc] text-[#0f172a] flex flex-col font-sans pb-20 sm:pb-12">
      {/* 4G Lazy Tamil Font Loader */}
      <FontLoader needsTamil={langMode === 'ta' || langMode === 'both' || selectedSubject === 'general-tamil'} />

      {/* ---------------------------------------------------------------------- */}
      {/* 1. TOP NAVBAR (Pale Green Header + Subject Ribbon)                     */}
      {/* ---------------------------------------------------------------------- */}
      <TopNavbar
        subjects={subjects}
        selectedSubject={selectedSubject}
        onSelectSubject={(slug) => {
          setSelectedSubject(slug);
          setPillarsTa(null);
          setPillarsEn(null);
        }}
        topics={filteredTopics}
        selectedTopic={selectedTopic}
        onSelectTopic={(slug) => {
          setSelectedTopic(slug);
          setActiveQuestionIdx(0);
          setPendingOption(null);
          setSelectedOption(null);
          setShowExplanation(false);
          setAttemptDiagnosis(null);
        }}
        masteryStats={{
          solved: telemetry.solved,
          trapsFallen: telemetry.trapsFallen,
          streak: telemetry.streak,
          bookmarksCount: bookmarks.length
        }}
        langMode={langMode}
        onSelectLangMode={(mode) => {
          setLangMode(mode);
          // P3b: persist the choice so reloads keep it (incl. 'both')
          try { localStorage.setItem('aspirant_default_lang', mode); } catch {}
        }}
        sidebarOpen={false}
        onOpenSearch={() => setIsSearchModalOpen(true)}
        onOpenProModal={() => setIsProModalOpen(true)}
        onOpenAuthModal={(tab) => {
          setAuthModalTab(tab || 'signin');
          setIsAuthModalOpen(true);
        }}
        onOpenScratchpad={() => setIsScratchpadOpen(true)}
        isProUnlocked={isProUnlocked}
      />

      {/* ---------------------------------------------------------------------- */}
      {/* 2. MAIN SPACIOUS CANVAS (Subtopics & Mastery moved into TopNavbar)     */}
      {/* ---------------------------------------------------------------------- */}
      <main className="flex-1 w-full max-w-6xl mx-auto px-4 sm:px-6 lg:px-8 py-6 sm:py-8 space-y-6 sm:space-y-8">

        {/* TOPIC HEADER CARD (Title + Mastery Near Title + ^ Toggle to Show Details) */}
        <div className="bg-white rounded-2xl border border-slate-200/90 p-5 sm:p-6 shadow-xs space-y-3">
          <div className="flex items-start justify-between gap-3">
            <div className="min-w-0 flex-1 space-y-1.5">
              <div className="flex flex-wrap items-center gap-2.5">
                <h1 className="text-xl sm:text-2xl font-bold text-slate-900 tracking-tight leading-snug">
                  {langMode === 'ta' ? activeTopicObj?.title_ta : activeTopicObj?.title_en}
                </h1>
                {/* Mastery Pill near the Topic Title (Telemetry hidden for Guests) */}
                {isAuthenticated ? (
                  <button
                    type="button"
                    id="mastery-progress-dropdown-btn"
                    onClick={() => setIsProgressOpen(!isProgressOpen)}
                    className="inline-flex items-center gap-1.5 px-2.5 py-1 rounded-full bg-emerald-50 hover:bg-emerald-100/80 border border-emerald-200 text-emerald-900 text-xs font-medium transition-colors cursor-pointer"
                    title="Topic Mastery & Details"
                  >
                    <Target className="w-3.5 h-3.5 text-emerald-600" />
                    <span className="font-semibold">75% Mastery</span>
                    <span className="text-emerald-700">• {telemetry.solved} Solved</span>
                  </button>
                ) : (
                  <button
                    type="button"
                    id="mastery-login-prompt-btn"
                    onClick={() => {
                      setAuthModalTab('signin');
                      setIsAuthModalOpen(true);
                    }}
                    className="inline-flex items-center gap-1.5 px-2.5 py-1 rounded-full bg-slate-100 hover:bg-emerald-50 border border-slate-200 hover:border-emerald-300 text-slate-700 hover:text-emerald-900 text-xs font-medium transition-colors cursor-pointer"
                    title="Sign in to track your mastery and solved stats"
                  >
                    <Lock className="w-3 h-3 text-slate-500" />
                    <span>Sign In to Track Mastery</span>
                  </button>
                )}
              </div>
            </div>

            {/* ^ Symbol Toggle near Title to Expand/Collapse Topic Details */}
            <button
              type="button"
              id="topic-details-toggle-btn"
              data-testid="topic-details-toggle-btn"
              onClick={() => setIsProgressOpen(!isProgressOpen)}
              aria-expanded={isProgressOpen}
              title={isProgressOpen ? 'Hide topic details' : 'Show topic details'}
              className="w-8 h-8 rounded-xl border border-slate-200 hover:border-emerald-300 bg-slate-50 hover:bg-emerald-50 text-slate-600 hover:text-emerald-800 flex items-center justify-center shrink-0 transition-all cursor-pointer"
            >
              <ChevronDown className={`w-4 h-4 transition-transform ${isProgressOpen ? 'rotate-0' : 'rotate-180'}`} />
            </button>
          </div>

          {/* Expandable Details (Shown when ^ is clicked) */}
          {isProgressOpen && (
            <div className="pt-3 border-t border-slate-100 space-y-3.5 animate-fadeIn">
              <div className="flex flex-wrap items-center justify-between gap-2">
                <span className="text-[11px] font-medium px-3 py-1 rounded-full bg-emerald-50 text-emerald-800 border border-emerald-200">
                  {langMode === 'ta' ? 'சமச்சீர் கல்வி 6–12' : 'Samacheer Kalvi 6–12'}
                </span>
                <div className="flex items-center gap-2 text-xs">
                  <span className="inline-flex items-center gap-1 px-3 py-1 rounded-full bg-amber-50 text-amber-800 font-medium border border-amber-200">
                    <TrendingUp className="w-3.5 h-3.5 text-amber-600" />
                    <span>Weightage: 3-4 Qs</span>
                  </span>
                  <span className="inline-flex items-center gap-1 px-3 py-1 rounded-full bg-emerald-700 text-white font-medium shadow-2xs">
                    <Sparkles className="w-3.5 h-3.5 text-amber-300" />
                    <span>High Yield</span>
                  </span>
                </div>
              </div>

              <p className="text-sm text-slate-500 italic leading-relaxed">
                {langMode === 'ta'
                  ? '“அரசியலமைப்பின் அடையாள அட்டை” — வழக்கறிஞர் நானி பல்கிவாலா'
                  : '“Identity Card of the Constitution” — Eminent Jurist N.A. Palkhivala'}
              </p>

              {isAuthenticated ? (
                <div className="grid grid-cols-2 sm:grid-cols-4 gap-2 text-xs">
                  <div className="p-2.5 rounded-xl bg-emerald-50 border border-emerald-100 flex items-center gap-1.5 text-emerald-900 font-medium">
                    <CheckCircle2 className="w-3.5 h-3.5 text-emerald-600" />
                    <span>{telemetry.solved} Solved</span>
                  </div>
                  <div className="p-2.5 rounded-xl bg-amber-50 border border-amber-100 flex items-center gap-1.5 text-amber-900 font-medium">
                    <Bookmark className="w-3.5 h-3.5 text-amber-600 fill-amber-500" />
                    <span>{bookmarks.length} Bookmarked</span>
                  </div>
                  <div className="p-2.5 rounded-xl bg-rose-50 border border-rose-100 flex items-center gap-1.5 text-rose-900 font-medium">
                    <AlertTriangle className="w-3.5 h-3.5 text-rose-600" />
                    <span>{telemetry.trapsFallen} Trap Met</span>
                  </div>
                  <Link
                    href="/analytics"
                    className="p-2.5 rounded-xl bg-slate-50 hover:bg-emerald-50 border border-slate-200 flex items-center justify-between text-emerald-800 font-medium transition-colors"
                  >
                    <span>Revision & Stats</span>
                    <ArrowRight className="w-3.5 h-3.5" />
                  </Link>
                </div>
              ) : (
                <div className="p-3 rounded-xl bg-slate-50 border border-slate-200 flex items-center justify-between gap-3 text-xs">
                  <span className="text-slate-600">Sign in to unlock personal mastery telemetry, bookmarks, and revision tracking.</span>
                  <button
                    type="button"
                    onClick={() => {
                      setAuthModalTab('signin');
                      setIsAuthModalOpen(true);
                    }}
                    className="px-3 py-1.5 rounded-lg bg-[#005d42] text-white font-semibold shrink-0 cursor-pointer"
                  >
                    Sign In
                  </button>
                </div>
              )}
            </div>
          )}
        </div>

        {/* VERTICAL 5-PILLARS TAB LAYOUT (Left Vertical Rail + Right Active Content) */}
        <div className="grid grid-cols-1 md:grid-cols-[225px_1fr] gap-5 sm:gap-6 items-start">
          <aside className="md:sticky md:top-36 z-20 bg-white rounded-2xl border border-slate-200/90 p-2 shadow-xs w-full select-none">
            <div className="flex flex-col gap-1 w-full">
              {[
                {
                  id: 'approach',
                  icon: <BarChart3 className="w-4 h-4 shrink-0" />,
                  labelEn: 'Weightage',
                  labelTa: 'மதிப்பெண்',
                  fullEn: '1. Strategy & Weightage',
                  fullTa: '1. தேர்வு அணுகுமுறை'
                },
                {
                  id: 'notes',
                  icon: <BookOpen className="w-4 h-4 shrink-0" />,
                  labelEn: 'Notes',
                  labelTa: 'குறிப்புகள்',
                  fullEn: '2. Smart Notes',
                  fullTa: '2. சமச்சீர் குறிப்புகள்'
                },
                {
                  id: 'sources',
                  icon: <Layers className="w-4 h-4 shrink-0" />,
                  labelEn: 'Sources',
                  labelTa: 'ஆதாரங்கள்',
                  fullEn: '3. Samacheer Sources',
                  fullTa: '3. புத்தக ஆதாரங்கள்'
                },
                {
                  id: 'concepts',
                  icon: <Zap className="w-4 h-4 shrink-0" />,
                  labelEn: 'Key Facts',
                  labelTa: 'சூத்திரங்கள்',
                  fullEn: '4. Shortcuts & Keys',
                  fullTa: '4. 10s சூத்திரங்கள்'
                },
                {
                  id: 'practice',
                  icon: <CheckCircle2 className="w-4 h-4 shrink-0" />,
                  labelEn: 'Practice',
                  labelTa: 'பயிற்சி',
                  fullEn: `5. Practice Arena (${questions.length} PYQs)`,
                  fullTa: `5. பயிற்சி அரங்கம் (${questions.length} PYQs)`
                }
              ].map((tab, idx) => (
                <button
                  type="button"
                  key={tab.id}
                  id={`pillar-tab-${tab.id}`}
                  data-testid={`pillar-tab-${tab.id}`}
                  onClick={(e) => {
                    e.preventDefault();
                    handleTabClick(tab.id as any);
                  }}
                  className={`w-full flex items-center justify-between gap-2.5 py-2.5 px-3.5 rounded-xl text-left transition-all cursor-pointer ${activePillarTab === tab.id
                    ? 'bg-[#005d42] text-white shadow-xs font-semibold'
                    : 'text-slate-600 hover:text-slate-900 hover:bg-slate-50 font-medium'
                    }`}
                  title={langMode === 'ta' ? tab.fullTa : tab.fullEn}
                >
                  <span className="flex items-center gap-2.5 min-w-0">
                    {tab.icon}
                    <span className="text-xs sm:text-sm tracking-tight truncate">
                      {idx + 1}. {langMode === 'ta' ? tab.labelTa : tab.labelEn}
                    </span>
                  </span>
                  <ChevronRight className={`w-3.5 h-3.5 shrink-0 ${activePillarTab === tab.id ? 'text-emerald-200' : 'text-slate-300'}`} />
                </button>
              ))}
            </div>
          </aside>

          {/* Active Pillar Content Column */}
          <div className="min-w-0 w-full">

        {/* ================================================================== */}
        {/* PILLAR 1: APPROACH & WEIGHTAGE MATRIX                              */}
        {/* ================================================================== */}
        {activePillarTab === 'approach' && (
          <div id="section-approach" className="scroll-mt-28 sm:scroll-mt-32">
            <ContentShield watermarkMode="inline-honeypot">
              <div className="bg-white rounded-2xl border border-slate-200/90 p-6 sm:p-8 shadow-xs space-y-6">
                <div className="flex items-center justify-between pb-3 border-b border-slate-100">
                  <div className="flex items-center gap-2.5">
                    <div className="w-9 h-9 rounded-xl bg-emerald-100 text-emerald-800 flex items-center justify-center font-bold">
                      <BarChart3 className="w-5 h-5 text-emerald-700" />
                    </div>
                    <div>
                      <h3 className="text-base sm:text-lg font-semibold text-slate-900 tracking-tight">
                        {langMode === 'ta'
                          ? '1. அணுகுமுறை & தேர்வு எடைத்தரம் (Strategy & Weightage Matrix)'
                          : '1. Exam Strategy & Weightage Matrix'}
                      </h3>
                      <p className="text-xs sm:text-sm text-slate-500 mt-1 leading-relaxed">
                        {langMode === 'ta'
                          ? 'குரூப் 1, குரூப் 2, மற்றும் குரூப் 4 வினாத்தாள்களில் இந்த துணைத்தலைப்பின் முக்கியத்துவம்.'
                          : 'Historical frequency distribution across TNPSC Group 1, Group 2, and Group 4 exams.'}
                      </p>
                    </div>
                  </div>
                </div>

                {/* Subtopic Exam Weightage Table */}
                <div className="border border-slate-200 rounded-xl overflow-x-auto shadow-2xs">
                  <table className="w-full text-xs sm:text-sm text-left">
                    <thead className="bg-[#ecfdf5] text-emerald-950 font-bold border-b border-emerald-200">
                      <tr>
                        <th className="p-4">Official TNPSC Exam Cadre</th>
                        <th className="p-4">Weightage Level</th>
                        <th className="p-4">Typical Question Archetype</th>
                        <th className="p-4 text-right">Frequency (PYQ Matrix)</th>
                      </tr>
                    </thead>
                    <tbody className="divide-y divide-slate-100">
                      <tr className="hover:bg-slate-50">
                        <td className="p-4 font-medium text-slate-900">Group 4 & VAO (SSLC Standard)</td>
                        <td className="p-4">
                          <span className="px-2.5 py-0.5 rounded-full bg-emerald-100 text-emerald-800 text-[11px] font-medium">
                            High Priority
                          </span>
                        </td>
                        <td className="p-4 text-slate-600">Direct Article Match, 42nd Amendment Words</td>
                        <td className="p-4 text-right font-semibold text-slate-800">3-4 Questions</td>
                      </tr>
                      <tr className="hover:bg-slate-50">
                        <td className="p-4 font-medium text-slate-900">Group 2 & 2A (Degree Standard)</td>
                        <td className="p-4">
                          <span className="px-2.5 py-0.5 rounded-full bg-amber-100 text-amber-800 text-[11px] font-medium">
                            Moderate Priority
                          </span>
                        </td>
                        <td className="p-4 text-slate-600">Assertion & Reason, Landmark Case Laws (Berubari, Kesavananda)</td>
                        <td className="p-4 text-right font-semibold text-slate-800">2-3 Questions</td>
                      </tr>
                      <tr className="hover:bg-slate-50">
                        <td className="p-4 font-medium text-slate-900">Group 1 Services (Degree Standard)</td>
                        <td className="p-4">
                          <span className="px-2.5 py-0.5 rounded-full bg-purple-100 text-purple-800 text-[11px] font-medium">
                            Analytical
                          </span>
                        </td>
                        <td className="p-4 text-slate-600">Philosophical Foundation & Judicial Interpretation</td>
                        <td className="p-4 text-right font-semibold text-slate-800">1-2 Questions</td>
                      </tr>
                    </tbody>
                  </table>
                </div>
              </div>
            </ContentShield>
          </div>
        )}

        {/* ================================================================== */}
        {/* PILLAR 2: SMART NOTES                                              */}
        {/* ================================================================== */}
        {activePillarTab === 'notes' && (
          <div id="section-notes" className="scroll-mt-28 sm:scroll-mt-32">
            <ContentShield watermarkMode="inline-honeypot">
              <div className="bg-white rounded-2xl border border-slate-200/90 p-6 sm:p-8 shadow-xs space-y-5">
                <div className="flex items-center justify-between pb-3 border-b border-slate-100">
                  <div className="flex items-center gap-2.5">
                    <div className="w-9 h-9 rounded-xl bg-emerald-100 text-emerald-800 flex items-center justify-center font-bold">
                      <BookOpen className="w-5 h-5 text-emerald-700" />
                    </div>
                    <div>
                      <h3 className="text-base sm:text-lg font-semibold text-slate-900 tracking-tight">
                        {langMode === 'ta'
                          ? '2. சமச்சீர் கல்வி பாடக் குறிப்புகள் (Smart Notes)'
                          : '2. Curated Samacheer Smart Notes'}
                      </h3>
                      <p className="text-xs sm:text-sm text-slate-500 mt-1 leading-relaxed">
                        {langMode === 'ta'
                          ? 'பாடநூல் மையக் கருத்துகள் மற்றும் தேர்வுத் தேவைகள்'
                          : 'Core textbook highlights curated for high-yield retention'}
                      </p>
                    </div>
                  </div>
                </div>

                {currentPillarContent(pillarsTa?.pillar_2_notes_md, pillarsEn?.pillar_2_notes_md).trim() ? (
                  <div className="prose prose-slate max-w-none text-sm sm:text-[15px] leading-[1.8] text-slate-800 whitespace-pre-line">
                    <MathView
                      content={currentPillarContent(
                        pillarsTa?.pillar_2_notes_md,
                        pillarsEn?.pillar_2_notes_md
                      )}
                    />
                  </div>
                ) : (
                  <div className="py-8 text-center space-y-3">
                    <div className="w-12 h-12 rounded-full bg-amber-100 text-amber-700 flex items-center justify-center mx-auto">
                      <Sparkles className="w-6 h-6" />
                    </div>
                    <h3 className="font-bold text-slate-800 text-sm">
                      {langMode === 'ta'
                        ? 'பாடக் குறிப்புகள் விரைவில் பதிவேற்றப்படும்'
                        : 'Curated Concept Notes Uploading Soon'}
                    </h3>
                    <p className="text-xs text-slate-500 max-w-md mx-auto">
                      {langMode === 'ta'
                        ? 'சமச்சீர் கல்வி பாடப் பகுதிகள் ஆய்வு செய்யப்பட்டு வருகின்றன. இதற்கிடையில் இந்த துணைத்தலைப்பின் அதிகாரப்பூர்வ வினாக்களை கீழே பயிற்சி செய்க.'
                        : 'Samacheer Kalvi notes for this subtopic are being reviewed. Practice all official previous year questions below.'}
                    </p>
                    <button
                      onClick={() => {
                        setActivePillarTab('practice');
                        const el = document.getElementById('section-practice');
                        if (el) el.scrollIntoView({ behavior: 'smooth' });
                      }}
                      className="mt-3 px-4 py-2 rounded-xl bg-emerald-700 hover:bg-emerald-800 text-white font-bold text-xs transition-all shadow-xs cursor-pointer inline-flex items-center gap-1.5"
                    >
                      <span>{langMode === 'ta' ? 'அதிகாரப்பூர்வ வினாக்களை பயிற்சி செய்க' : 'Practice Official PYQs Now'}</span>
                      <ArrowRight className="w-3.5 h-3.5" />
                    </button>
                  </div>
                )}
              </div>
            </ContentShield>
          </div>
        )}

        {/* ================================================================== */}
        {/* PILLAR 3: SAMACHEER SOURCES                                        */}
        {/* ================================================================== */}
        {activePillarTab === 'sources' && (
          <div id="section-sources" className="scroll-mt-28 sm:scroll-mt-32">
            <ContentShield watermarkMode="inline-honeypot">
              <div className="bg-white rounded-2xl border border-slate-200/90 p-6 sm:p-8 shadow-xs space-y-5">
                <div className="flex items-center justify-between pb-3 border-b border-slate-100">
                  <div className="flex items-center gap-2.5">
                    <div className="w-9 h-9 rounded-xl bg-emerald-100 text-emerald-800 flex items-center justify-center font-bold">
                      <Layers className="w-5 h-5 text-emerald-700" />
                    </div>
                    <div>
                      <h3 className="text-base sm:text-lg font-semibold text-slate-900 tracking-tight">
                        {langMode === 'ta'
                          ? '3. அதிகாரப்பூர்வ சமச்சீர் கல்வி புத்தக ஆதாரங்கள் (Sources)'
                          : '3. Audited Samacheer Kalvi Sources & Page Citations'}
                      </h3>
                      <p className="text-xs sm:text-sm text-slate-500 mt-1 leading-relaxed">
                        {langMode === 'ta'
                          ? 'சமச்சீர் பாடப்புத்தகங்களில் கேட்கப்படும் வினாக்களின் ஆதாரப் பக்கங்கள்'
                          : 'Exact textbook editions, standards, and page references verified by subject experts'}
                      </p>
                    </div>
                  </div>
                </div>

                <ProtectedBookViewer
                  topicTitle={(langMode === 'ta' ? activeTopicObj?.title_ta : activeTopicObj?.title_en) || 'Samacheer Textbook'}
                  subjectSlug={selectedSubject}
                  sources={(pillarsTa?.pillar_3_sources_json || pillarsEn?.pillar_3_sources_json || []) as any}
                  notesMd={currentPillarContent(pillarsTa?.pillar_2_notes_md, pillarsEn?.pillar_2_notes_md)}
                  langMode={langMode}
                />

                <div className="grid gap-4 sm:gap-5 sm:grid-cols-2">
                  {(pillarsTa?.pillar_3_sources_json || pillarsEn?.pillar_3_sources_json || []).map((src, i) => (
                    <div key={i} className="p-5 sm:p-6 rounded-xl border border-slate-200 bg-slate-50/80 space-y-2.5">
                      <span className="text-[11px] font-semibold uppercase text-emerald-800 tracking-wider">
                        {src.standard} • {src.subject}
                      </span>
                      <h4 className="font-semibold text-slate-900 text-sm sm:text-base">{src.unit_title}</h4>
                      <p className="text-xs sm:text-sm text-slate-500 font-medium">{src.page_numbers}</p>
                      <p className="text-xs sm:text-sm text-slate-700 bg-white p-3.5 rounded-lg border border-slate-200 leading-relaxed">
                        {src.curated_reference}
                      </p>
                    </div>
                  ))}
                </div>
              </div>
            </ContentShield>
          </div>
        )}

        {/* ================================================================== */}
        {/* PILLAR 4: FORMULAS & SHORTCUTS                                     */}
        {/* ================================================================== */}
        {activePillarTab === 'concepts' && (
          <div id="section-concepts" className="scroll-mt-28 sm:scroll-mt-32">
            <ContentShield watermarkMode="inline-honeypot">
              <div className="bg-white rounded-2xl border border-slate-200/90 p-6 sm:p-8 shadow-xs space-y-5">
                <div className="flex items-center justify-between pb-3 border-b border-slate-100">
                  <div className="flex items-center gap-2.5">
                    <div className="w-9 h-9 rounded-xl bg-emerald-100 text-emerald-800 flex items-center justify-center font-bold">
                      <Zap className="w-5 h-5 text-emerald-700" />
                    </div>
                    <div>
                      <h3 className="text-base sm:text-lg font-semibold text-slate-900 tracking-tight">
                        {langMode === 'ta'
                          ? '4. சூத்திரங்கள், முக்கிய உண்மைகள் & குறுக்குவழிகள் (Shortcuts)'
                          : '4. Formulas, Key Facts & Shortcuts'}
                      </h3>
                      <p className="text-xs sm:text-sm text-slate-500 mt-1 leading-relaxed">
                        {langMode === 'ta'
                          ? 'வினாக்களுக்கு 10 வினாடிகளில் விடையளிக்க உதவும் சூத்திரங்கள்'
                          : '10-second recall rules, mnemonic anchors, and formula cards'}
                      </p>
                    </div>
                  </div>
                </div>

                <div className="prose prose-slate max-w-none text-sm sm:text-[15px] leading-[1.8] text-slate-800 whitespace-pre-line">
                  <MathView
                    content={currentPillarContent(
                      pillarsTa?.pillar_4_essential_concepts_md,
                      pillarsEn?.pillar_4_essential_concepts_md
                    )}
                  />
                </div>
              </div>
            </ContentShield>
          </div>
        )}

        {/* ================================================================== */}
        {/* PILLAR 5: PRACTICE ARENA (2-COLUMN MATCH QUESTIONS + CLEAN LEVELS) */}
        {/* ================================================================== */}
        {activePillarTab === 'practice' && (
          <div id="section-practice" className="scroll-mt-28 sm:scroll-mt-32 space-y-5">
            <ContentShield watermarkMode="inline-honeypot">
              <div className="space-y-4">
                {/* Header Banner */}
                <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-3 bg-white p-5 sm:p-6 rounded-2xl border border-slate-200/90 shadow-xs">
                  <div className="flex items-center gap-3">
                    <div className="w-10 h-10 rounded-xl bg-emerald-100 text-emerald-800 flex items-center justify-center font-bold">
                      <Target className="w-5 h-5 text-emerald-700" />
                    </div>
                    <div>
                      <h2 className="font-semibold text-base sm:text-lg text-slate-900">
                        {langMode === 'ta' ? '5. அதிகாரப்பூர்வ TNPSC வினா அரங்கம்' : '5. Official TNPSC Practice Arena'}
                      </h2>
                      <p className="text-xs sm:text-sm text-slate-500 mt-0.5">
                        {langMode === 'ta'
                          ? 'அதிகாரப்பூர்வ விடைக்குறிப்புகள் & AI குழப்பத்தெரிவு பகுப்பாய்வு'
                          : 'Commission Answer Keys & AI Trap Diagnostics'}
                      </p>
                    </div>
                  </div>
                  <div className="flex items-center gap-1.5 px-3 py-1 rounded-full bg-emerald-50 border border-emerald-200 text-emerald-800 text-xs font-medium shrink-0 self-start sm:self-auto">
                    <CheckCircle2 className="w-3.5 h-3.5 text-emerald-600" />
                    <span>Verified PYQ Bank</span>
                  </div>
                </div>

                {/* QUESTION LEVEL FILTERS (Simplified: All Levels | PYQ L1 | Book-Back L2) */}
                <div className="bg-white rounded-2xl border border-slate-200/90 p-3 sm:p-4 shadow-xs flex flex-wrap items-center justify-between gap-3">
                  <div className="flex items-center gap-2 overflow-x-auto scrollbar-none py-1">
                    <span className="text-xs font-medium text-slate-500 mr-1">
                      {langMode === 'ta' ? 'வடிகட்டி:' : 'Filter:'}
                    </span>
                    <button
                      onClick={() => setTestLevelFilter('all')}
                      className={`px-3.5 py-1.5 rounded-xl text-xs whitespace-nowrap transition-all cursor-pointer ${testLevelFilter === 'all'
                        ? 'bg-[#005d42] text-white shadow-xs font-semibold'
                        : 'bg-slate-50 border border-slate-200 text-slate-700 hover:bg-slate-100 font-medium'
                        }`}
                    >
                      {langMode === 'ta' ? 'அனைத்து வினாக்கள்' : 'All Levels'}
                    </button>
                    <button
                      onClick={() => setTestLevelFilter(1)}
                      className={`px-3.5 py-1.5 rounded-xl text-xs whitespace-nowrap transition-all cursor-pointer ${testLevelFilter === 1
                        ? 'bg-[#005d42] text-white shadow-xs font-semibold'
                        : 'bg-slate-50 border border-slate-200 text-slate-700 hover:bg-slate-100 font-medium'
                        }`}
                    >
                      {langMode === 'ta' ? 'அதிகாரப்பூர்வ PYQ (L1)' : 'Official PYQs (L1)'}
                    </button>
                    <button
                      onClick={() => setTestLevelFilter(2)}
                      className={`px-3.5 py-1.5 rounded-xl text-xs whitespace-nowrap transition-all cursor-pointer ${testLevelFilter === 2
                        ? 'bg-[#005d42] text-white shadow-xs font-semibold'
                        : 'bg-slate-50 border border-slate-200 text-slate-700 hover:bg-slate-100 font-medium'
                        }`}
                    >
                      {langMode === 'ta' ? 'பாடநூல் வினாக்கள் (Book-Back L2)' : 'Samacheer Book-Back (L2)'}
                    </button>
                  </div>

                  <span className="text-xs font-medium text-slate-600 bg-slate-100 px-3 py-1 rounded-full">
                    {questions.length} Questions
                  </span>
                </div>

                {/* Question Palette Carousel */}
                {questions.length > 1 && (
                  <div className="bg-white rounded-2xl border border-slate-200/90 p-3 sm:p-4 shadow-xs">
                    <div className="flex items-center justify-between text-xs font-medium text-slate-500 mb-2 px-0.5">
                      <span>{langMode === 'ta' ? 'வினா வரிசை (Question Palette):' : 'Question Palette:'}</span>
                      <span className="text-emerald-700 font-semibold">{activeQuestionIdx + 1} of {questions.length}</span>
                    </div>
                    <div className="flex items-center gap-1.5 overflow-x-auto scrollbar-none py-1 -mx-0.5 px-0.5">
                      {questions.map((q, idx) => {
                        const isActive = activeQuestionIdx === idx;
                        return (
                          <button
                            key={q.id || idx}
                            onClick={() => {
                              setActiveQuestionIdx(idx);
                              setPendingOption(null);
                              setSelectedOption(null);
                              setShowExplanation(false);
                              setAttemptDiagnosis(null);
                            }}
                            className={`w-8 h-8 sm:w-9 sm:h-9 rounded-xl text-xs shrink-0 flex items-center justify-center transition-all cursor-pointer ${isActive
                              ? 'bg-emerald-700 text-white font-semibold shadow-xs ring-2 ring-emerald-500/40 scale-105'
                              : 'bg-slate-100 hover:bg-slate-200 text-slate-700 font-medium'
                              }`}
                            title={`Question #${idx + 1}`}
                          >
                            {idx + 1}
                          </button>
                        );
                      })}
                    </div>
                  </div>
                )}

                {/* ACTIVE QUESTION CARD */}
                {currentQ ? (
                  <div className="relative bg-white rounded-2xl border border-slate-200/90 p-6 sm:p-8 shadow-xs space-y-5 overflow-hidden">
                    {/* Blurred Q4+ Gate Overlay for Guests */}
                    {!isAuthenticated && activeQuestionIdx >= 3 && (
                      <div
                        id="guest-blur-gate-overlay"
                        data-testid="guest-blur-gate-overlay"
                        className="absolute inset-0 z-30 backdrop-blur-md bg-white/75 flex flex-col items-center justify-center p-6 text-center space-y-4 animate-fadeIn"
                      >
                        <div className="w-12 h-12 rounded-2xl bg-[#ecfdf5] border border-emerald-200 text-emerald-700 flex items-center justify-center shadow-xs">
                          <Lock className="w-5 h-5" />
                        </div>
                        <div className="space-y-1 max-w-sm">
                          <h3 className="text-base sm:text-lg font-bold text-slate-900">
                            {langMode === 'ta' ? 'தொடர உள்நுழையவும்' : 'Sign in to continue'}
                          </h3>
                          <p className="text-xs sm:text-sm text-slate-600 leading-relaxed">
                            {langMode === 'ta'
                              ? 'அனைத்து TNPSC வினாக்கள், விளக்கங்கள் மற்றும் மாதிரித் தேர்வுகளை இலவசமாகப் பெற உள்நுழையவும்.'
                              : 'You have completed the 3 free preview questions. Sign in free with Google or Mobile OTP to unlock all Polity PYQs.'}
                          </p>
                        </div>
                        <div className="flex flex-wrap items-center justify-center gap-2.5">
                          <button
                            type="button"
                            id="blur-gate-signin-btn"
                            onClick={() => {
                              setAuthModalTab('signin');
                              setIsAuthModalOpen(true);
                            }}
                            className="px-5 py-2.5 rounded-xl bg-[#005d42] hover:bg-[#004a34] text-white text-xs sm:text-sm font-semibold shadow-xs transition-all cursor-pointer"
                          >
                            {langMode === 'ta' ? 'உள்நுழையவும்' : 'Sign in to continue'}
                          </button>
                          <button
                            type="button"
                            onClick={() => {
                              setActiveQuestionIdx(2);
                            }}
                            className="px-4 py-2.5 rounded-xl border border-slate-200 bg-white hover:bg-slate-50 text-slate-700 text-xs font-medium cursor-pointer transition-colors"
                          >
                            {langMode === 'ta' ? '← முந்தைய வினா' : '← Back to Q3'}
                          </button>
                        </div>
                      </div>
                    )}
                    {/* Metadata Header */}
                    <div className="flex items-center justify-between gap-2 pb-3 border-b border-slate-100">
                      <div className="flex items-center gap-2">
                        <span className="text-xs font-semibold px-3 py-1 rounded-full bg-emerald-800 text-white">
                          Q {activeQuestionIdx + 1} of {questions.length}
                        </span>
                        <span className="text-xs font-medium text-slate-500 truncate max-w-[160px] sm:max-w-none">
                          {currentQ.exam_name || 'TNPSC Group 4 (2024)'}
                        </span>
                      </div>
                      <div className="flex items-center gap-1 sm:gap-2">
                        <button
                          type="button"
                          id="question-paper-pen-btn"
                          onClick={() => {
                            if (!isAuthenticated) {
                              setAuthModalTab('signin');
                              setIsAuthModalOpen(true);
                              return;
                            }
                            setIsPaperPenActive(!isPaperPenActive);
                          }}
                          className={`px-3 py-1.5 rounded-xl border text-xs font-bold transition-all flex items-center gap-1.5 cursor-pointer shadow-2xs ${
                            isPaperPenActive
                              ? 'bg-[#005d42] border-[#005d42] text-white ring-2 ring-emerald-500/30'
                              : 'border-slate-200 hover:border-emerald-500 bg-slate-50 hover:bg-emerald-50 text-slate-700 hover:text-emerald-800'
                          }`}
                          title={isAuthenticated ? "Write or Draw directly on Question Paper (Press 'P')" : "Sign in to use Write on Paper"}
                        >
                          <PenTool className={`w-3.5 h-3.5 ${isPaperPenActive ? 'text-white' : 'text-emerald-600'}`} />
                          <span className="hidden xs:inline">
                            {langMode === 'ta'
                              ? (isPaperPenActive ? 'தாளில் எழுது (இயங்குகிறது)' : 'தாளில் எழுது')
                              : (isPaperPenActive ? 'Pen Mode (ON)' : 'Write on Paper')}
                          </span>
                        </button>
                        <button
                          type="button"
                          id="question-scratchpad-btn"
                          onClick={() => {
                            if (!isAuthenticated) {
                              setAuthModalTab('signin');
                              setIsAuthModalOpen(true);
                              return;
                            }
                            setIsScratchpadOpen(true);
                          }}
                          className="px-3 py-1.5 rounded-xl border border-slate-200 hover:border-emerald-500 bg-slate-50 hover:bg-emerald-50 text-slate-700 hover:text-emerald-800 text-xs font-bold transition-all flex items-center gap-1.5 cursor-pointer shadow-2xs"
                          title={isAuthenticated ? "Open Scratchpad (Press 'S')" : "Sign in to use Scratchpad"}
                        >
                          <Pencil className="w-3.5 h-3.5 text-emerald-600" />
                          <span className="hidden xs:inline">{langMode === 'ta' ? 'வரைபலகை' : 'Scratchpad'}</span>
                        </button>
                        <button
                          onClick={() => setIsReportModalOpen(true)}
                          className="p-1.5 rounded-xl border border-slate-200 text-slate-400 hover:text-rose-600 hover:border-rose-300 transition-colors cursor-pointer"
                          title="Report Mistake"
                        >
                          <Flag className="w-4 h-4" />
                        </button>
                        <button
                          onClick={handleToggleBookmark}
                          className={`p-1.5 rounded-xl border transition-colors cursor-pointer ${isCurrentBookmarked
                            ? 'bg-amber-50 border-amber-300 text-amber-600'
                            : 'border-slate-200 text-slate-400 hover:text-slate-700'
                            }`}
                          title="Bookmark Question"
                        >
                          <Bookmark className="w-4 h-4 fill-current" />
                        </button>
                      </div>
                    </div>

                    {/* Repeated PYQ Banner */}
                    {((currentQ.asked_count && currentQ.asked_count > 1) || (currentQ.repeated_in && currentQ.repeated_in.length > 1) || Boolean(currentQ.duplicate_cluster_id)) && (
                      <div
                        className="flex flex-wrap items-center justify-between gap-2 p-3 bg-gradient-to-r from-amber-50 via-orange-50 to-amber-50 border border-orange-300 rounded-xl text-xs text-orange-950 shadow-2xs animate-fadeIn"
                        id="repeated-pyq-banner"
                      >
                        <div className="flex items-center gap-2">
                          <Flame className="w-4 h-4 fill-orange-500 text-orange-600 shrink-0" />
                          <span className="font-extrabold">
                            🔥 Repeated PYQ — Asked in {(currentQ.repeated_in || currentQ.duplicate_exam_names || []).join(', ') || 'Previous TNPSC Exams'}
                          </span>
                        </div>
                        <button
                          onClick={() => setIsCompareModalOpen(true)}
                          id="compare-pyq-button"
                          className="px-3 py-1 rounded-lg bg-orange-600 hover:bg-orange-700 text-white font-black text-[11px] shadow-2xs transition-all flex items-center gap-1 cursor-pointer"
                        >
                          <span>Compare (ஒப்பிடுக)</span>
                          <ArrowRight className="w-3.5 h-3.5" />
                        </button>
                      </div>
                    )}

                    {/* DIRECT PAPER OVERLAY: WRITE ON QUESTION STEM, DIAGRAMS & OPTIONS */}
                    <QuestionPaperOverlay
                      questionId={currentQ.id}
                      langMode={langMode}
                      strokesCache={paperStrokesMap}
                      onStrokesChange={(qId, strokes) => {
                        setPaperStrokesMap(prev => ({ ...prev, [qId]: strokes }));
                      }}
                      isPenActive={isPaperPenActive}
                      onTogglePen={() => setIsPaperPenActive(!isPaperPenActive)}
                    >
                      {/* Question Stem: Uses MatchQuestionView (Two Columns for Match Questions!) */}
                      <div className="text-slate-800 font-medium text-[15px] sm:text-[17px] leading-[1.85]">
                        <MatchQuestionView
                          stem={
                            langMode === 'ta'
                              ? currentQ.question_stem_ta
                              : langMode === 'en'
                                ? currentQ.question_stem_en
                                : `${currentQ.question_stem_ta}\n\n${currentQ.question_stem_en}`
                          }
                          langMode={langMode === 'both' ? 'ta' : langMode}
                        />
                      </div>

                      {/* Diagram Lightbox */}
                      {currentQ.has_diagram && currentQ.diagram_url && (
                        <div className="my-2 p-3 bg-slate-50 rounded-xl border border-slate-200 flex justify-center">
                          <DiagramLightbox
                            src={currentQ.diagram_url}
                            alt={`Diagram for Question ${currentQ.question_number}`}
                            caption={`TNPSC Official Diagram — Question #${currentQ.question_number}`}
                          />
                        </div>
                      )}

                      {/* Options A - E List */}
                      <div className="space-y-3.5 pt-3">
                        {currentQ.options.map((opt) => {
                          const isPicked = pendingOption === opt.letter;
                          const isSelected = selectedOption === opt.letter;
                          const isRevealed = selectedOption !== null;
                          const isCorrect = opt.letter === currentQ.correct_answer;

                          let btnStyle = isPicked && !isRevealed
                            ? 'bg-emerald-50/70 border-emerald-600 text-emerald-950 ring-2 ring-emerald-500/25'
                            : 'bg-white border-slate-200 text-slate-800 hover:border-emerald-500 hover:bg-emerald-50/30';
                          if (isRevealed) {
                            if (isCorrect) {
                              btnStyle = 'bg-emerald-50/80 border-emerald-500 text-emerald-950 ring-2 ring-emerald-500/30';
                            } else if (isSelected) {
                              btnStyle = 'bg-rose-50/80 border-rose-500 text-rose-950 ring-2 ring-rose-500/30';
                            } else {
                              btnStyle = 'bg-slate-50/60 border-slate-200 text-slate-400 opacity-60';
                            }
                          }

                          return (
                            <div key={opt.letter} className="flex flex-col gap-1.5">
                              <button
                                id={`option-btn-${opt.letter}`}
                                data-testid={`option-${opt.letter}`}
                                data-option={opt.letter}
                                onClick={() => handleSelectOption(opt.letter)}
                                disabled={selectedOption !== null}
                                className={`w-full text-left p-4 sm:p-5 min-h-[54px] rounded-2xl border text-sm sm:text-[15px] font-normal transition-all flex items-start gap-3.5 active:scale-[0.99] cursor-pointer ${btnStyle}`}
                              >
                                <span
                                  className={`w-7 h-7 sm:w-8 sm:h-8 rounded-lg flex items-center justify-center text-xs font-semibold shrink-0 ${isRevealed && isCorrect
                                    ? 'bg-emerald-600 text-white'
                                    : isRevealed && isSelected && !isCorrect
                                      ? 'bg-rose-600 text-white'
                                      : isPicked && !isRevealed
                                        ? 'bg-emerald-700 text-white'
                                        : 'bg-slate-100 text-slate-700'
                                    }`}
                                >
                                  {opt.letter}
                                </span>
                                <div className="flex-1 min-w-0 pt-0.5">
                                  <span className="leading-relaxed block">
                                    <MathView
                                      content={
                                        langMode === 'ta'
                                          ? opt.text_ta
                                          : langMode === 'en'
                                            ? opt.text_en
                                            : `${opt.text_ta} / ${opt.text_en}`
                                      }
                                    />
                                  </span>
                                  {isRevealed && isCorrect && (
                                    <span className="inline-flex items-center gap-1 text-[11px] font-medium text-emerald-800 bg-emerald-100/80 px-2.5 py-0.5 rounded-full mt-1.5 shadow-2xs">
                                      <CheckCircle2 className="w-3 h-3 text-emerald-600" />
                                      <span>Official Key Match ✓</span>
                                    </span>
                                  )}
                                  {isRevealed && isSelected && !isCorrect && (
                                    <span className="inline-flex items-center gap-1 text-[11px] font-medium text-rose-800 bg-rose-100/80 px-2.5 py-0.5 rounded-full mt-1.5 shadow-2xs">
                                      <XCircle className="w-3 h-3 text-rose-600" />
                                      <span>Your Answer</span>
                                    </span>
                                  )}
                                </div>
                                {isRevealed && isCorrect && <CheckCircle2 className="w-5 h-5 text-emerald-600 shrink-0 mt-0.5" />}
                                {isRevealed && isSelected && !isCorrect && <XCircle className="w-5 h-5 text-rose-600 shrink-0 mt-0.5" />}
                              </button>

                              {/* Trap Alert + Saved to Revision */}
                              {isRevealed && isSelected && !isCorrect && (
                                <div className="p-3.5 bg-amber-50 border border-amber-300 rounded-xl text-xs text-amber-950 flex flex-col gap-2 animate-fadeIn">
                                  <div className="flex items-start gap-2.5">
                                    <AlertTriangle className="w-4 h-4 text-amber-600 shrink-0 mt-0.5" />
                                    <div>
                                      <span className="font-semibold uppercase tracking-wide text-amber-900">
                                        {attemptDiagnosis?.trap_type || opt.trap_type || 'AI Mistake Trap Alert'}:{' '}
                                      </span>
                                      <span>
                                        {langMode === 'ta'
                                          ? (attemptDiagnosis?.explanation_ta || opt.distractor_trap_ta)
                                          : (attemptDiagnosis?.explanation_en || opt.distractor_trap_en)}
                                      </span>
                                    </div>
                                  </div>
                                  <div className="flex items-center justify-between pt-1.5 border-t border-amber-200/70 text-[11px]">
                                    <span className="text-amber-800 font-medium">
                                      ✓ {langMode === 'ta' ? 'திருப்புதல் பட்டியலில் சேர்க்கப்பட்டது' : 'Added to your Revision Queue for later'}
                                    </span>
                                    <Link href="/analytics" className="font-semibold text-emerald-800 hover:underline">
                                      {langMode === 'ta' ? 'திருப்புதல் பார்க்க →' : 'Open Revision →'}
                                    </Link>
                                  </div>
                                </div>
                              )}
                            </div>
                          );
                        })}

                        {/* Submit Answer Button (Answer only reveals after submitting) */}
                        {selectedOption === null && (
                          <div className="pt-2 flex items-center justify-between gap-3">
                            <span className="text-xs text-slate-500">
                              {pendingOption
                                ? (langMode === 'ta' ? `தேர்வு: ${pendingOption} — சமர்ப்பிக்கவும்` : `Selected Option ${pendingOption} — click Submit to check`)
                                : (langMode === 'ta' ? 'ஒரு விடையைத் தேர்ந்தெடுக்கவும்' : 'Select an option above, then submit')}
                            </span>
                            <button
                              type="button"
                              id="submit-answer-btn"
                              data-testid="submit-answer-btn"
                              onClick={handleSubmitAnswer}
                              disabled={!pendingOption}
                              className="px-5 py-2.5 rounded-xl bg-[#005d42] hover:bg-[#004a34] text-white text-xs sm:text-sm font-semibold shadow-xs disabled:opacity-40 disabled:cursor-not-allowed transition-all cursor-pointer shrink-0"
                            >
                              {langMode === 'ta' ? 'விடையைச் சமர்ப்பி' : 'Submit Answer'}
                            </button>
                          </div>
                        )}
                      </div>
                    </QuestionPaperOverlay>

                    {/* Step-by-Step Explanations & AI Doubt Drawer */}
                    {showExplanation && (
                      <div className="mt-4 pt-4 border-t border-slate-100 space-y-4 animate-fadeIn">
                        <div className="flex items-center justify-between flex-wrap gap-2">
                          <div className="flex items-center gap-1 p-1 bg-slate-100 rounded-xl text-xs font-bold">
                            <button
                              id="explanation-steps-btn"
                              onClick={() => setExplanationMode('steps')}
                              className={`px-3 py-1 rounded-lg transition-all ${explanationMode === 'steps' ? 'bg-white text-slate-900 shadow-xs' : 'text-slate-600'
                                }`}
                            >
                              Step-by-Step
                            </button>
                            <button
                              id="explanation-shortcut-btn"
                              onClick={() => setExplanationMode('shortcut')}
                              className={`px-3 py-1 rounded-lg transition-all ${explanationMode === 'shortcut' ? 'bg-white text-slate-900 shadow-xs' : 'text-slate-600'
                                }`}
                            >
                              10s Shortcut
                            </button>
                          </div>

                          {ENABLE_PHASE_2_FEATURES && (
                            <div className="flex items-center gap-2">
                              <button
                                id="ask-ai-mentor-btn"
                                onClick={() => setIsAiDoubtDrawerOpen(true)}
                                className="px-3.5 py-1.5 rounded-xl bg-gradient-to-r from-emerald-700 to-teal-800 hover:from-emerald-800 hover:to-teal-900 text-white font-semibold text-xs shadow-xs transition-all flex items-center gap-1.5 cursor-pointer"
                              >
                                <Sparkles className="w-3.5 h-3.5 text-amber-300" />
                                <span>{langMode === 'ta' ? '✨ சந்தேகம் கேள் (Ask AI)' : '✨ Ask AI Mentor'}</span>
                              </button>
                            </div>
                          )}
                        </div>

                        <div className="p-5 sm:p-6 rounded-2xl bg-slate-50/90 border border-slate-200 text-sm sm:text-[15px] leading-[1.85] text-slate-700 space-y-2.5">
                          <div className="font-semibold text-xs sm:text-sm text-emerald-800 flex items-center justify-between gap-2 flex-wrap">
                            <span className="flex items-center gap-1.5">
                              <CheckCircle2 className="w-4 h-4 text-emerald-600" />
                              <span>{langMode === 'ta' ? 'அதிகாரப்பூர்வ தீர்வு விளக்கம்' : 'Official Verified Solution'}</span>
                            </span>
                            <span className="text-[11px] font-medium text-emerald-700 bg-emerald-100/70 px-2.5 py-0.5 rounded-full">
                              {selectedOption === currentQ.correct_answer
                                ? (langMode === 'ta' ? 'சரியான தேர்வு — நன்று!' : 'Spot on — building real exam instinct')
                                : (langMode === 'ta' ? 'தவறுகளிலிருந்து கற்போம்' : 'Reviewed now = marks saved on exam day')}
                            </span>
                          </div>
                          {explanationMode === 'shortcut' && (
                            <div className="text-[11px] font-bold text-amber-700 mb-1">Shortcut Trick</div>
                          )}
                          <MathView
                            content={
                              explanationMode === 'steps'
                                ? langMode === 'ta'
                                  ? (currentQ.step_by_step_explanation_ta || 'விளக்கம் தயாராக உள்ளது.')
                                  : (currentQ.step_by_step_explanation_en || 'Explanation mapped to textbook syllabus.')
                                : langMode === 'ta'
                                  ? (currentQ.shortcut_explanation_ta || '10 வினாடி நினைவுக் குறிப்பு.')
                                  : (currentQ.shortcut_explanation_en || '10s memory shortcut anchor.')
                            }
                          />
                        </div>
                      </div>
                    )}

                    {/* Navigation Buttons */}
                    <div className="flex items-center justify-between pt-4 border-t border-slate-100">
                      <button
                        onClick={() => {
                          if (activeQuestionIdx > 0) {
                            setActiveQuestionIdx(activeQuestionIdx - 1);
                            setPendingOption(null);
                            setSelectedOption(null);
                            setShowExplanation(false);
                            setAttemptDiagnosis(null);
                          }
                        }}
                        disabled={activeQuestionIdx === 0}
                        className="px-4 py-2 rounded-xl border border-slate-200 hover:bg-slate-50 text-xs font-medium text-slate-700 disabled:opacity-40 disabled:cursor-not-allowed flex items-center gap-1 cursor-pointer"
                      >
                        <ChevronLeft className="w-4 h-4" />
                        <span>Previous</span>
                      </button>

                      <button
                        onClick={() => {
                          if (activeQuestionIdx < questions.length - 1) {
                            setActiveQuestionIdx(activeQuestionIdx + 1);
                            setPendingOption(null);
                            setSelectedOption(null);
                            setShowExplanation(false);
                            setAttemptDiagnosis(null);
                          }
                        }}
                        disabled={activeQuestionIdx >= questions.length - 1}
                        className="px-5 py-2 rounded-xl bg-[#005d42] hover:bg-[#004a34] text-white text-xs font-semibold shadow-xs disabled:opacity-40 disabled:cursor-not-allowed flex items-center gap-1.5 cursor-pointer"
                      >
                        <span>Next Question</span>
                        <ChevronRight className="w-4 h-4" />
                      </button>
                    </div>

                    {/* Guest Preview Gate Banner */}
                    {!isAuthenticated && (
                      <div
                        id="guest-unlock-banner"
                        className="mt-4 p-4 rounded-2xl bg-[#ecfdf5] border border-emerald-200 flex flex-col sm:flex-row sm:items-center justify-between gap-3 text-xs"
                      >
                        <div className="space-y-0.5">
                          <p className="font-semibold text-emerald-950">
                            {langMode === 'ta'
                              ? 'முன்னோட்டப் பயன்முறை (3 வினாக்கள் மட்டும்)'
                              : 'Guest Preview Mode (3 Sample Questions)'}
                          </p>
                          <p className="text-emerald-800/80">
                            {langMode === 'ta'
                              ? 'அனைத்து வினாக்கள், மாதிரித் தேர்வுகள் & வரைபலகையைத் திறக்க இலவசமாக உள்நுழையவும்.'
                              : 'Sign in free with Google or Mobile OTP to unlock all Polity PYQs, OMR Mocks, Scratchpad & Mastery tracking.'}
                          </p>
                        </div>
                        <button
                          type="button"
                          onClick={() => {
                            setAuthModalTab('signin');
                            setIsAuthModalOpen(true);
                          }}
                          className="px-4 py-2 rounded-xl bg-[#005d42] hover:bg-[#004a34] text-white font-semibold shrink-0 cursor-pointer transition-colors"
                        >
                          {langMode === 'ta' ? 'இலவசமாக உள்நுழைக' : 'Sign In Free'}
                        </button>
                      </div>
                    )}
                  </div>
                ) : (
                  <div className="bg-white rounded-2xl border border-slate-200/90 p-8 text-center text-slate-500 text-xs">
                    {langMode === 'ta' ? 'இந்த வடிகட்டிக்கு வினாக்கள் இல்லை.' : 'No questions found for this filter.'}
                  </div>
                )}
              </div>
            </ContentShield>
          </div>
        )}
          </div>
        </div>
      </main>

      {/* MODALS & PANELS */}
      {ENABLE_PHASE_2_FEATURES && (
        <ProPassModal
          isOpen={isProModalOpen}
          onClose={() => setIsProModalOpen(false)}
          onUnlockDemoPro={() => setIsProUnlocked(!isProUnlocked)}
          isUnlocked={isProUnlocked}
        />
      )}

      {currentQ && (
        <ReportIssueModal
          question={currentQ}
          isOpen={isReportModalOpen}
          onClose={() => setIsReportModalOpen(false)}
          lang={langMode === 'both' ? 'ta' : langMode}
        />
      )}

      <SearchModal
        isOpen={isSearchModalOpen}
        onClose={() => setIsSearchModalOpen(false)}
        langMode={langMode}
        onSelectTopic={(slug) => {
          void resolveTopicSubject(slug);
          setSelectedTopic(slug);
          setActivePillarTab('approach');
        }}
        onSelectQuestion={(slug, qId) => {
          void resolveTopicSubject(slug);
          setSelectedTopic(slug);
          setActivePillarTab('practice');
          const idx = questions.findIndex(q => q.id === qId);
          if (idx >= 0) {
            setActiveQuestionIdx(idx);
          }
        }}
        onSelectConcept={(slug) => {
          void resolveTopicSubject(slug);
          setSelectedTopic(slug);
          setActivePillarTab('concepts');
        }}
      />

      {currentQ && (
        <PyqCompareModal
          isOpen={isCompareModalOpen}
          onClose={() => setIsCompareModalOpen(false)}
          currentQuestion={currentQ}
        />
      )}

      {currentQ && (
        <AiDoubtDrawer
          isOpen={isAiDoubtDrawerOpen}
          onClose={() => setIsAiDoubtDrawerOpen(false)}
          question={currentQ}
          langMode={langMode}
        />
      )}

      <AuthModal
        isOpen={isAuthModalOpen}
        onClose={() => setIsAuthModalOpen(false)}
        initialTab={authModalTab}
        onSuccess={() => {
          setIsAuthenticated(true);
          window.location.reload();
        }}
      />

      <ScratchpadModal
        isOpen={isScratchpadOpen}
        onClose={() => setIsScratchpadOpen(false)}
        questionContext={{
          questionNumber: currentQ?.question_number,
          examName: currentQ?.exam_name,
          stem: currentQ?.question_stem_ta
        }}
        langMode={langMode}
      />

      {/* MOBILE BOTTOM NAVIGATION */}
      <MobileBottomNav
        onOpenScratchpad={() => setIsScratchpadOpen(true)}
        onOpenAuthModal={() => {
          setAuthModalTab('signin');
          setIsAuthModalOpen(true);
        }}
        langMode={langMode}
      />
    </div>
  );
}
