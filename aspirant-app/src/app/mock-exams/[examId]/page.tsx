'use client';

import React, { useState, useEffect, useMemo, useRef, Suspense } from 'react';
import Link from 'next/link';
import { useParams, useRouter } from 'next/navigation';
import {
  Clock,
  Award,
  CheckCircle2,
  XCircle,
  AlertTriangle,
  Bookmark,
  Flag,
  ChevronLeft,
  ChevronRight,
  RotateCcw,
  ShieldAlert,
  ArrowLeft,
  Check,
  X,
  Layers,
  Sparkles,
  Info,
  Maximize2,
  Pencil
} from 'lucide-react';
import { dbAdapter } from '@/lib/db-adapter';
import {
  Question,
  MockExamMeta,
  OMRQuestionStatus,
  ExamQuestionState,
  ExamResultSummary,
  ExamSectionScore
} from '@/types';
import { MathView } from '@/components/MathView';
import { ContentShield } from '@/components/security/ContentShield';
import { ReportIssueModal } from '@/components/ReportIssueModal';
import { ScratchpadModal } from '@/components/scratchpad/ScratchpadModal';

function LiveMockExamSimulatorContent() {
  const params = useParams();
  const router = useRouter();
  const examId = params.examId as string;

  // Data states
  const [exam, setExam] = useState<MockExamMeta | null>(null);
  const [questions, setQuestions] = useState<Question[]>([]);
  const [loading, setLoading] = useState<boolean>(true);

  // Exam session states
  const [currentIndex, setCurrentIndex] = useState<number>(0);
  const [answers, setAnswers] = useState<Record<number, 'A' | 'B' | 'C' | 'D' | 'E' | null>>({});
  const [statuses, setStatuses] = useState<Record<number, OMRQuestionStatus>>({});
  const [langMode, setLangMode] = useState<'ta' | 'en' | 'both'>('en');

  // P3b: adopt the persisted language choice after mount.
  useEffect(() => {
    try {
      const stored = localStorage.getItem('aspirant_default_lang');
      if (stored === 'ta' || stored === 'en' || stored === 'both') setLangMode(stored);
    } catch {}
  }, []);
  const [timeRemaining, setTimeRemaining] = useState<number>(180 * 60);
  const [isExamSubmitted, setIsExamSubmitted] = useState<boolean>(false);
  const [examResult, setExamResult] = useState<ExamResultSummary | null>(null);

  // Modals & UI states
  const [isSubmitModalOpen, setIsSubmitModalOpen] = useState<boolean>(false);
  const [isReportModalOpen, setIsReportModalOpen] = useState<boolean>(false);
  const [isScratchpadOpen, setIsScratchpadOpen] = useState<boolean>(false);
  const [reviewFilter, setReviewFilter] = useState<'all' | 'mistakes' | 'correct' | 'option_e'>('all');
  const [activeSectionId, setActiveSectionId] = useState<string>('');

  // Timer interval ref
  const timerRef = useRef<NodeJS.Timeout | null>(null);

  // 1. Load Exam Meta & Questions
  useEffect(() => {
    async function loadExam() {
      setLoading(true);
      // P1b: papers are served by the server API (seed no longer ships to clients)
      let meta = null;
      let qList: any[] = [];
      try {
        const res = await fetch(`/api/mock-exams/${examId}/questions`);
        const json = await res.json();
        if (json.success && json.data) {
          meta = json.data.meta;
          qList = json.data.questions || [];
        }
      } catch {
        // fall through to local adapter below
      }
      if (!meta) {
        [meta, qList] = await Promise.all([
          dbAdapter.getMockExamById(examId),
          dbAdapter.getMockExamQuestions(examId)
        ]);
      }

      if (meta) {
        setExam(meta);
        setTimeRemaining(meta.duration_minutes * 60);
        if (meta.sections.length > 0) {
          setActiveSectionId(meta.sections[0].id);
        }
      }
      setQuestions(qList);

      // Initialize statuses
      const initialStatuses: Record<number, OMRQuestionStatus> = {};
      const initialAnswers: Record<number, 'A' | 'B' | 'C' | 'D' | 'E' | null> = {};
      qList.forEach((_, idx) => {
        initialStatuses[idx] = 'not_visited';
        initialAnswers[idx] = null;
      });

      // Restore saved progress if available
      if (typeof window !== 'undefined') {
        try {
          const savedProgress = localStorage.getItem(`mock_exam_${examId}_progress`);
          if (savedProgress) {
            const parsed = JSON.parse(savedProgress);
            if (parsed.answers) Object.assign(initialAnswers, parsed.answers);
            if (parsed.statuses) Object.assign(initialStatuses, parsed.statuses);
            if (parsed.timeRemaining) setTimeRemaining(parsed.timeRemaining);
          }
        } catch {
          // ignore
        }
      }

      // Mark first question as not_answered if unvisited
      if (initialStatuses[0] === 'not_visited') {
        initialStatuses[0] = 'not_answered';
      }

      setAnswers(initialAnswers);
      setStatuses(initialStatuses);
      setLoading(false);
    }
    loadExam();
  }, [examId]);

  // 2. Timer Countdown Engine
  useEffect(() => {
    if (loading || isExamSubmitted || timeRemaining <= 0) return;

    timerRef.current = setInterval(() => {
      setTimeRemaining(prev => {
        if (prev <= 1) {
          clearInterval(timerRef.current!);
          handleAutoSubmit();
          return 0;
        }
        return prev - 1;
      });
    }, 1000);

    return () => {
      if (timerRef.current) clearInterval(timerRef.current);
    };
  }, [loading, isExamSubmitted, timeRemaining]);

  // 3. Save progress to localStorage periodically
  useEffect(() => {
    if (loading || isExamSubmitted) return;
    if (typeof window !== 'undefined') {
      try {
        localStorage.setItem(
          `mock_exam_${examId}_progress`,
          JSON.stringify({
            answers,
            statuses,
            timeRemaining
          })
        );
      } catch {
        // ignore
      }
    }
  }, [answers, statuses, timeRemaining, loading, isExamSubmitted, examId]);

  // Global Keyboard Shortcuts (Alt+S or S for Scratchpad)
  useEffect(() => {
    const handleKeyDown = (e: KeyboardEvent) => {
      if (e.target instanceof HTMLInputElement || e.target instanceof HTMLTextAreaElement) return;
      if ((e.altKey && (e.key === 's' || e.key === 'S')) || e.key.toLowerCase() === 's') {
        if (!isSubmitModalOpen && !isReportModalOpen) {
          setIsScratchpadOpen(prev => !prev);
        }
      }
    };
    window.addEventListener('keydown', handleKeyDown);
    return () => window.removeEventListener('keydown', handleKeyDown);
  }, [isSubmitModalOpen, isReportModalOpen]);

  // Auto-submit when time expires
  const handleAutoSubmit = () => {
    finalizeSubmission();
  };

  // Helper to format time
  const formatTime = (seconds: number) => {
    const h = Math.floor(seconds / 3600);
    const m = Math.floor((seconds % 3600) / 60);
    const s = seconds % 60;
    if (h > 0) {
      return `${h.toString().padStart(2, '0')}:${m.toString().padStart(2, '0')}:${s.toString().padStart(2, '0')}`;
    }
    return `${m.toString().padStart(2, '0')}:${s.toString().padStart(2, '0')}`;
  };

  // Active question
  const currentQuestion = questions[currentIndex];

  // Option selection
  const handleSelectOption = (letter: 'A' | 'B' | 'C' | 'D' | 'E') => {
    setAnswers(prev => ({ ...prev, [currentIndex]: letter }));
    setStatuses(prev => {
      const currentStatus = prev[currentIndex];
      const newStatus =
        currentStatus === 'marked_review' || currentStatus === 'answered_marked_review'
          ? 'answered_marked_review'
          : 'answered';
      return { ...prev, [currentIndex]: newStatus };
    });
  };

  // Clear current response
  const handleClearResponse = () => {
    setAnswers(prev => ({ ...prev, [currentIndex]: null }));
    setStatuses(prev => {
      const currentStatus = prev[currentIndex];
      const newStatus =
        currentStatus === 'answered_marked_review' || currentStatus === 'marked_review'
          ? 'marked_review'
          : 'not_answered';
      return { ...prev, [currentIndex]: newStatus };
    });
  };

  // Mark for review & next
  const handleMarkForReviewAndNext = () => {
    setStatuses(prev => {
      const hasAnswer = answers[currentIndex] !== null && answers[currentIndex] !== undefined;
      return {
        ...prev,
        [currentIndex]: hasAnswer ? 'answered_marked_review' : 'marked_review'
      };
    });
    goToNextQuestion();
  };

  // Save & next
  const handleSaveAndNext = () => {
    setStatuses(prev => {
      const hasAnswer = answers[currentIndex] !== null && answers[currentIndex] !== undefined;
      return {
        ...prev,
        [currentIndex]: hasAnswer ? 'answered' : 'not_answered'
      };
    });
    goToNextQuestion();
  };

  const goToNextQuestion = () => {
    if (currentIndex < questions.length - 1) {
      const nextIdx = currentIndex + 1;
      setCurrentIndex(nextIdx);
      setStatuses(prev => {
        if (prev[nextIdx] === 'not_visited') {
          return { ...prev, [nextIdx]: 'not_answered' };
        }
        return prev;
      });
    }
  };

  const goToPrevQuestion = () => {
    if (currentIndex > 0) {
      setCurrentIndex(currentIndex - 1);
    }
  };

  const jumpToQuestion = (idx: number) => {
    setCurrentIndex(idx);
    setStatuses(prev => {
      if (prev[idx] === 'not_visited') {
        return { ...prev, [idx]: 'not_answered' };
      }
      return prev;
    });
  };

  // Counters
  const answeredCount = useMemo(() => {
    return Object.values(statuses).filter(
      s => s === 'answered' || s === 'answered_marked_review'
    ).length;
  }, [statuses]);

  const markedReviewCount = useMemo(() => {
    return Object.values(statuses).filter(
      s => s === 'marked_review' || s === 'answered_marked_review'
    ).length;
  }, [statuses]);

  const notVisitedCount = useMemo(() => {
    return Object.values(statuses).filter(s => s === 'not_visited').length;
  }, [statuses]);

  const notAnsweredCount = useMemo(() => {
    return Object.values(statuses).filter(s => s === 'not_answered').length;
  }, [statuses]);

  // Finalize Submission & Compute Scorecard
  const finalizeSubmission = () => {
    if (timerRef.current) clearInterval(timerRef.current);
    setIsSubmitModalOpen(false);

    let totalScore = 0;
    let correctCount = 0;
    let incorrectCount = 0;
    let optionECount = 0;

    const questionResults = questions.map((q, idx) => {
      const selected = answers[idx] || null;
      const isCorrect = selected === q.correct_answer;
      const fellForTrap = !isCorrect && selected !== null && selected !== 'E';

      if (selected === 'E') {
        optionECount++;
      } else if (isCorrect) {
        correctCount++;
        totalScore += 1.5;
      } else if (selected !== null) {
        incorrectCount++;
      }

      return {
        question: q,
        selected_option: selected,
        is_correct: isCorrect,
        fell_for_trap: fellForTrap
      };
    });

    const maxScore = (exam?.total_marks) || questions.length * 1.5;
    const accuracy =
      answeredCount > 0 ? Number(((correctCount / answeredCount) * 100).toFixed(1)) : 0;
    const timeTaken = (exam?.duration_minutes || 180) * 60 - timeRemaining;

    // Simulated statewide rank calculation:
    // TNPSC Top 1% threshold is typically ~88% score.
    const scorePct = totalScore / maxScore;
    const totalAspirants = 12480;
    let simulatedRank = Math.max(
      1,
      Math.round(totalAspirants * (1 - Math.pow(scorePct, 2.5)) + 12)
    );
    if (scorePct >= 0.9) simulatedRank = Math.min(simulatedRank, 42);

    const percentile = Number(((1 - simulatedRank / totalAspirants) * 100).toFixed(2));

    // Section breakdown
    const sectionBreakdown: ExamSectionScore[] = (exam?.sections || []).map(sec => {
      const secQuestions = questions.slice(sec.start_idx - 1, sec.end_idx);
      let secCorrect = 0;
      let secIncorrect = 0;
      let secOptE = 0;

      secQuestions.forEach((q, sIdx) => {
        const globalIdx = sec.start_idx - 1 + sIdx;
        const sel = answers[globalIdx];
        if (sel === q.correct_answer) secCorrect++;
        else if (sel === 'E') secOptE++;
        else if (sel !== null) secIncorrect++;
      });

      const secScore = secCorrect * sec.marks_per_question;
      const secMax = secQuestions.length * sec.marks_per_question;
      const secAcc =
        secCorrect + secIncorrect > 0
          ? Number(((secCorrect / (secCorrect + secIncorrect)) * 100).toFixed(1))
          : 0;

      return {
        section_name: sec.name_ta,
        score: secScore,
        max_score: secMax,
        total_questions: secQuestions.length,
        correct_count: secCorrect,
        incorrect_count: secIncorrect,
        option_e_count: secOptE,
        accuracy: secAcc
      };
    });

    const summary: ExamResultSummary = {
      exam_id: examId,
      exam_title_ta: exam?.title_ta || 'TNPSC Mock Exam',
      exam_title_en: exam?.title_en || 'TNPSC Mock Exam',
      total_score: Number(totalScore.toFixed(1)),
      max_score: maxScore,
      total_questions: questions.length,
      answered_count: answeredCount,
      correct_count: correctCount,
      incorrect_count: incorrectCount,
      option_e_count: optionECount,
      accuracy_percentage: accuracy,
      time_taken_seconds: timeTaken,
      estimated_rank: simulatedRank,
      total_aspirants_simulated: totalAspirants,
      percentile: Math.max(1, percentile),
      cutoff_threshold: 165,
      is_qualified: totalScore >= 165,
      section_breakdown: sectionBreakdown,
      question_results: questionResults
    };

    setExamResult(summary);
    setIsExamSubmitted(true);

    // Clear progress from localStorage
    if (typeof window !== 'undefined') {
      try {
        localStorage.removeItem(`mock_exam_${examId}_progress`);
      } catch {
        // ignore
      }
    }
  };

  // Status Color Helper
  const getStatusBadge = (status: OMRQuestionStatus) => {
    switch (status) {
      case 'answered':
        return 'bg-emerald-600 text-white';
      case 'not_answered':
        return 'bg-rose-600 text-white';
      case 'marked_review':
        return 'bg-purple-600 text-white';
      case 'answered_marked_review':
        return 'bg-amber-500 text-slate-950 font-black';
      case 'not_visited':
      default:
        return 'bg-slate-100 text-slate-700 border border-slate-300';
    }
  };

  if (loading) {
    return (
      <div className="min-h-screen bg-[#f3f6f4] flex flex-col items-center justify-center font-sans space-y-3">
        <div className="animate-spin rounded-full h-10 w-10 border-b-2 border-emerald-600" />
        <p className="text-xs font-bold text-slate-600">Loading Official TNPSC Mock Exam Simulator...</p>
      </div>
    );
  }

  // =========================================================================
  // VIEW 1: POST-EXAM DETAILED SCORECARD & STATE RANK (If Submitted)
  // =========================================================================
  if (isExamSubmitted && examResult) {
    const filteredReview = examResult.question_results.filter(r => {
      if (reviewFilter === 'mistakes') return !r.is_correct && r.selected_option !== 'E' && r.selected_option !== null;
      if (reviewFilter === 'correct') return r.is_correct;
      if (reviewFilter === 'option_e') return r.selected_option === 'E';
      return true;
    });

    return (
      <div className="min-h-screen bg-[#f3f6f4] text-slate-900 flex flex-col font-sans">
        {/* Top Header */}
        <header className="bg-[#ecfdf5] text-slate-900 p-3 sm:p-4 border-b border-emerald-200/90 shadow-2xs w-full max-w-full overflow-hidden">
          <div className="max-w-[1440px] mx-auto flex items-center justify-between gap-2">
            <div className="flex items-center gap-2 sm:gap-3 min-w-0">
              <Link
                href="/mock-exams"
                className="p-1.5 rounded-lg bg-white text-emerald-800 hover:text-emerald-950 border border-emerald-200 hover:border-emerald-400 shadow-2xs flex items-center gap-1 text-xs font-bold shrink-0"
              >
                <ArrowLeft className="w-4 h-4" />
                <span className="hidden sm:inline">Mock Catalog</span>
              </Link>
              <div className="h-4 w-px bg-emerald-300 hidden sm:block shrink-0" />
              <h1 className="text-xs sm:text-sm font-extrabold text-slate-900 flex items-center gap-1.5 truncate">
                <Award className="w-4 h-4 text-amber-500 shrink-0" />
                <span className="truncate">TNPSC Mock Exam Result & Detailed Scorecard</span>
              </h1>
            </div>

            <button
              onClick={() => {
                setIsExamSubmitted(false);
                setAnswers({});
                setTimeRemaining((exam?.duration_minutes || 180) * 60);
                setCurrentIndex(0);
              }}
              className="px-3 sm:px-3.5 py-1.5 rounded-xl bg-amber-400 hover:bg-amber-300 text-slate-950 font-black text-xs transition-colors flex items-center gap-1.5 shadow-xs shrink-0"
            >
              <RotateCcw className="w-3.5 h-3.5" />
              <span>Retake Exam</span>
            </button>
          </div>
        </header>

        <main className="flex-1 max-w-[1440px] w-full mx-auto p-4 md:p-6 space-y-6">
          {/* Hero Rank & Summary Card */}
          <div className="bg-gradient-to-br from-[#ecfdf5] via-emerald-50/60 to-white text-slate-900 rounded-3xl p-6 md:p-8 shadow-xs border border-emerald-200/90 grid grid-cols-1 md:grid-cols-4 gap-6 items-center">
            {/* Score Pill */}
            <div className="text-center md:text-left space-y-1">
              <span className="text-[11px] font-bold uppercase tracking-wider text-emerald-700">
                Total Score
              </span>
              <p className="text-3xl md:text-4xl font-black text-slate-900">
                {examResult.total_score} <span className="text-base text-emerald-700 font-normal">/ {examResult.max_score}</span>
              </p>
              <p className="text-xs text-slate-600">
                Accuracy: <strong className="text-emerald-800">{examResult.accuracy_percentage}%</strong>
              </p>
            </div>

            {/* Simulated Rank */}
            <div className="text-center md:text-left space-y-1">
              <span className="text-[11px] font-bold uppercase tracking-wider text-amber-700">
                Statewide Projected Rank
              </span>
              <p className="text-3xl md:text-4xl font-black text-amber-600">
                #{examResult.estimated_rank}
              </p>
              <p className="text-xs text-slate-600">
                Top <strong className="text-slate-900">{examResult.percentile}%</strong> Percentile ({examResult.total_aspirants_simulated.toLocaleString()} Aspirants)
              </p>
            </div>

            {/* Cutoff Status */}
            <div className="text-center md:text-left space-y-1">
              <span className="text-[11px] font-bold uppercase tracking-wider text-emerald-300">
                Expected Cutoff Status
              </span>
              <div className="inline-flex items-center gap-1.5 px-3 py-1 rounded-full bg-emerald-500/20 border border-emerald-400 text-emerald-300 font-black text-xs mt-1">
                <CheckCircle2 className="w-4 h-4 text-emerald-400" />
                <span>{examResult.is_qualified ? 'SAFE ZONE (QUALIFIED)' : 'BORDERLINE (REVIEW WEAK UNITS)'}</span>
              </div>
              <p className="text-[11px] text-emerald-200/80 mt-1">
                Threshold: ~165 Marks
              </p>
            </div>

            {/* Speed & Time Taken */}
            <div className="text-center md:text-left space-y-1">
              <span className="text-[11px] font-bold uppercase tracking-wider text-slate-300">
                Time Spent & Speed
              </span>
              <p className="text-2xl font-black text-white">
                {Math.floor(examResult.time_taken_seconds / 60)} Mins
              </p>
              <p className="text-xs text-slate-300">
                Avg: <strong>{examResult.answered_count ? Math.round(examResult.time_taken_seconds / examResult.answered_count) : 0}s</strong> per question
              </p>
            </div>
          </div>

          {/* Section-Wise Breakdown Table */}
          <div className="bg-white p-5 rounded-2xl border border-slate-200 shadow-xs space-y-3">
            <h3 className="font-black text-sm text-slate-900 flex items-center gap-2 border-b border-slate-100 pb-2">
              <Layers className="w-4 h-4 text-emerald-600" />
              Sectional Performance Breakdown (Part A & Part B)
            </h3>

            <div className="grid grid-cols-1 md:grid-cols-3 gap-3 text-xs">
              {examResult.section_breakdown.map((sec, i) => (
                <div key={i} className="p-3.5 rounded-xl border border-slate-200 bg-slate-50 space-y-2">
                  <div className="flex items-center justify-between font-bold text-slate-900">
                    <span className="line-clamp-1">{sec.section_name}</span>
                    <span className="text-emerald-700">{sec.score} / {sec.max_score}</span>
                  </div>
                  <div className="flex items-center justify-between text-[11px] text-slate-500 font-medium">
                    <span className="text-emerald-600 font-bold">{sec.correct_count} Correct</span>
                    <span className="text-rose-600 font-bold">{sec.incorrect_count} Wrong</span>
                    <span className="text-amber-600 font-bold">{sec.option_e_count} Option E</span>
                  </div>
                  <div className="h-1.5 w-full bg-slate-200 rounded-full overflow-hidden">
                    <div
                      className="h-full bg-emerald-500 rounded-full"
                      style={{ width: `${sec.accuracy}%` }}
                    />
                  </div>
                </div>
              ))}
            </div>
          </div>

          {/* Granular Question-by-Question Review Hub */}
          <div className="bg-white p-5 rounded-2xl border border-slate-200 shadow-xs space-y-4">
            <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-3 border-b border-slate-100 pb-3">
              <div>
                <h3 className="font-black text-sm text-slate-900 flex items-center gap-2">
                  <ShieldAlert className="w-4 h-4 text-rose-600" />
                  Detailed Question Review & Distractor Mistake Diagnosis
                </h3>
                <p className="text-xs text-slate-500">
                  Analyze every question, understand why you fell for distractor traps, and review official shortcuts.
                </p>
              </div>

              {/* Review Filter Pills */}
              <div className="flex bg-slate-100 p-0.5 rounded-lg border border-slate-200 text-xs font-bold">
                {[
                  { id: 'all', label: `All (${examResult.total_questions})` },
                  { id: 'mistakes', label: `Wrong Answers (${examResult.incorrect_count})` },
                  { id: 'correct', label: `Correct (${examResult.correct_count})` },
                  { id: 'option_e', label: `Option E (${examResult.option_e_count})` }
                ].map(tab => (
                  <button
                    key={tab.id}
                    onClick={() => setReviewFilter(tab.id as any)}
                    className={`px-3 py-1 rounded-md transition-all ${reviewFilter === tab.id
                      ? 'bg-emerald-700 text-white shadow-2xs'
                      : 'text-slate-600 hover:text-slate-900'
                      }`}
                  >
                    {tab.label}
                  </button>
                ))}
              </div>
            </div>

            {/* Question Review Cards */}
            <div className="space-y-4">
              {filteredReview.map((res, i) => {
                const q = res.question;
                const selected = res.selected_option;
                const correct = q.correct_answer;

                return (
                  <div
                    key={q.id}
                    className={`p-4 rounded-2xl border text-xs space-y-3 transition-all ${res.is_correct
                      ? 'bg-emerald-50/30 border-emerald-200'
                      : selected === 'E'
                        ? 'bg-amber-50/30 border-amber-200'
                        : 'bg-rose-50/30 border-rose-200'
                      }`}
                  >
                    {/* Header */}
                    <div className="flex items-center justify-between">
                      <div className="flex items-center gap-2">
                        <span className="font-black text-slate-900 text-sm">
                          Q#{q.question_number}
                        </span>
                        <span className="text-[10px] font-bold px-2 py-0.5 rounded-full bg-slate-100 text-slate-700 font-mono">
                          {q.topic_slug}
                        </span>
                      </div>

                      <div className="flex items-center gap-2">
                        {res.is_correct ? (
                          <span className="flex items-center gap-1 font-bold text-emerald-700 bg-emerald-100 px-2 py-0.5 rounded-md">
                            <CheckCircle2 className="w-3.5 h-3.5" /> Correct (+1.5)
                          </span>
                        ) : selected === 'E' ? (
                          <span className="flex items-center gap-1 font-bold text-amber-800 bg-amber-100 px-2 py-0.5 rounded-md">
                            Option E (Answer Not Known)
                          </span>
                        ) : (
                          <span className="flex items-center gap-1 font-bold text-rose-700 bg-rose-100 px-2 py-0.5 rounded-md">
                            <XCircle className="w-3.5 h-3.5" /> Incorrect (0 Marks)
                          </span>
                        )}
                      </div>
                    </div>

                    {/* Question Stem */}
                    <div className="font-bold text-slate-900 text-sm leading-relaxed">
                      <MathView content={q.question_stem_ta} />
                    </div>

                    {/* Options list */}
                    <div className="grid grid-cols-1 sm:grid-cols-2 gap-2 pt-1">
                      {q.options.map(opt => {
                        const isOfficial = opt.letter === correct;
                        const isSelected = opt.letter === selected;

                        let style = 'bg-white border-slate-200 text-slate-700';
                        if (isOfficial) {
                          style = 'bg-emerald-100/70 border-emerald-500 font-bold text-emerald-950';
                        } else if (isSelected && !isOfficial) {
                          style = 'bg-rose-100/70 border-rose-400 font-bold text-rose-950 line-through';
                        }

                        return (
                          <div
                            key={opt.letter}
                            className={`p-2 rounded-xl border flex items-center justify-between text-xs ${style}`}
                          >
                            <div className="flex items-center gap-2">
                              <span className="w-5 h-5 rounded-full bg-black/10 flex items-center justify-center font-bold text-[11px]">
                                {opt.letter}
                              </span>
                              <span>{opt.text_ta}</span>
                            </div>
                            {isOfficial && (
                              <span className="text-[9px] uppercase font-bold text-emerald-800 bg-white px-1.5 py-0.5 rounded">
                                Official Key
                              </span>
                            )}
                            {isSelected && !isOfficial && (
                              <span className="text-[9px] uppercase font-bold text-rose-800 bg-white px-1.5 py-0.5 rounded">
                                Your Pick
                              </span>
                            )}
                          </div>
                        );
                      })}
                    </div>

                    {/* Distractor Trap Alert if candidate made a mistake */}
                    {res.fell_for_trap && (
                      <div className="p-3 rounded-xl bg-amber-50 border border-amber-200 text-xs text-amber-950 space-y-1">
                        <strong className="flex items-center gap-1.5 text-amber-900">
                          <AlertTriangle className="w-4 h-4 text-amber-600" />
                          <span>AI Distractor Mistake Diagnosis:</span>
                        </strong>
                        <p>
                          நீங்கள் தேர்வு செய்த தெரிவு '{selected}' ஒரு திட்டமிட்ட குழப்பத் தெரிவாகும் (Conceptual Distractor Trap). தயாரிப்பில்லாத பெரும்பாலான மாணவர்கள் இத்தெரிவை தேர்வு செய்வர்.
                        </p>
                      </div>
                    )}

                    {/* Step-by-Step Solution & Shortcut */}
                    <div className="p-3 bg-white rounded-xl border border-slate-200 text-xs space-y-2">
                      <div>
                        <strong className="text-emerald-800 text-[11px] block">அதிகாரப்பூர்வ தீர்வு விளக்கம் (Solution):</strong>
                        <p className="text-slate-700 mt-0.5 whitespace-pre-line leading-relaxed">
                          <MathView content={q.step_by_step_explanation_ta || 'சமச்சீர் கல்வி பாடநூல் அடிப்படையில் தீர்வு.'} />
                        </p>
                      </div>
                      {q.shortcut_explanation_ta && (
                        <div className="pt-1 border-t border-slate-100">
                          <strong className="text-indigo-800 text-[11px] block">10-வினாடி சுருக்குவழி (Shortcut Trick):</strong>
                          <p className="text-slate-700 mt-0.5">
                            <MathView content={q.shortcut_explanation_ta} />
                          </p>
                        </div>
                      )}
                    </div>
                  </div>
                );
              })}
            </div>
          </div>
        </main>
      </div>
    );
  }

  // =========================================================================
  // VIEW 2: LIVE SIMULATOR ENGINE (Active Test In-Progress)
  // =========================================================================
  const timeUrgent = timeRemaining < 15 * 60; // Less than 15 mins

  return (
    <div className="min-h-screen bg-[#f3f6f4] text-slate-900 flex flex-col font-sans select-none">
      {/* Top Simulator Bar */}
      <header className="sticky top-0 z-40 bg-[#ecfdf5] text-slate-900 border-b border-emerald-200/90 shadow-2xs w-full max-w-full overflow-hidden">
        <div className="max-w-[1536px] mx-auto px-2 sm:px-4 py-2 sm:py-2.5 flex items-center justify-between gap-1.5 sm:gap-3">
          {/* Left: Exam Title & Section Indicator */}
          <div className="flex items-center gap-1.5 sm:gap-3 shrink-0 min-w-0">
            <Link
              href="/mock-exams"
              className="p-1 sm:p-1.5 rounded-lg bg-white text-emerald-800 hover:text-emerald-950 border border-emerald-200 text-xs font-bold shrink-0 shadow-2xs"
              title="Exit Test and Return to Catalog"
            >
              Exit
            </Link>
            <div className="h-4 w-px bg-emerald-300 shrink-0" />
            <div className="min-w-0 max-w-[80px] sm:max-w-xs">
              <h2 className="text-xs font-extrabold text-slate-900 truncate">
                {exam?.title_ta || 'TNPSC Mock Exam'}
              </h2>
              <span className="text-[10px] text-emerald-800 font-mono block truncate font-bold">
                Q {currentIndex + 1}/{questions.length}
              </span>
            </div>
          </div>

          {/* Center: Real-time Countdown Timer */}
          <div
            className={`flex items-center gap-1 sm:gap-2 px-2 sm:px-3 py-1 rounded-xl border font-mono font-black text-xs sm:text-sm shadow-xs shrink-0 ${timeUrgent
              ? 'bg-rose-50 text-rose-700 border-rose-300 animate-pulse'
              : 'bg-white text-emerald-900 border-emerald-200 shadow-2xs'
              }`}
          >
            <Clock className="w-3.5 h-3.5 sm:w-4 sm:h-4 text-emerald-700 shrink-0" />
            <span>{formatTime(timeRemaining)}</span>
          </div>

          {/* Right: Language Toggle, Rough Work & Submit Button */}
          <div className="flex items-center gap-1 sm:gap-2 shrink-0">
            {/* Rough Work / Scratchpad Toggle */}
            <button
              type="button"
              id="exam-scratchpad-btn"
              onClick={() => setIsScratchpadOpen(true)}
              className="flex items-center gap-1 sm:gap-1.5 px-2 sm:px-3 py-1.5 rounded-xl bg-white hover:bg-emerald-50 border border-emerald-200 text-emerald-900 text-xs font-bold transition-all shadow-2xs cursor-pointer"
              title="Open Digital Scratchpad (Rough Work) [Shortcut: S]"
            >
              <Pencil className="w-3.5 h-3.5 text-emerald-700 stroke-[2.2]" />
              <span className="hidden sm:inline">Rough Work</span>
              <span className="text-[10px] bg-emerald-100 px-1 py-0.2 rounded text-emerald-800 font-mono hidden sm:inline">S</span>
            </button>

            {/* Lang Switcher: Compact */}
            <div className="flex bg-emerald-100/70 p-0.5 rounded-lg border border-emerald-200 text-xs font-bold">
              <button
                type="button"
                onClick={() => setLangMode('ta')}
                className={`px-2 py-0.5 sm:px-2.5 sm:py-1 rounded-md transition-all ${langMode === 'ta' ? 'bg-emerald-700 text-white font-bold' : 'text-emerald-900/80 hover:text-emerald-950'
                  }`}
              >
                தமிழ்
              </button>
              <button
                type="button"
                onClick={() => setLangMode('en')}
                className={`px-2 py-0.5 sm:px-2.5 sm:py-1 rounded-md transition-all ${langMode === 'en' ? 'bg-emerald-700 text-white font-bold' : 'text-emerald-900/80 hover:text-emerald-950'
                  }`}
              >
                EN
              </button>
            </div>

            {/* Finish & Submit Button */}
            <button
              onClick={() => setIsSubmitModalOpen(true)}
              className="px-2.5 sm:px-4 py-1.5 rounded-xl bg-amber-400 hover:bg-amber-300 text-slate-950 font-black text-xs transition-colors shadow-xs shrink-0"
            >
              Submit Test
            </button>
          </div>
        </div>
      </header>

      {/* Main Simulator Grid */}
      <main className="flex-1 max-w-[1536px] w-full mx-auto p-3 sm:p-4 grid grid-cols-1 lg:grid-cols-12 gap-4">
        {/* ================================================================= */}
        {/* LEFT / CENTER: Active Question Canvas (8 cols)                    */}
        {/* ================================================================= */}
        <div className="lg:col-span-8 flex flex-col justify-between space-y-4">
          <ContentShield watermarkMode="inline-honeypot" className="flex-1 flex flex-col">
            <div className="bg-white p-5 rounded-2xl border border-slate-200 shadow-xs space-y-4 flex-1">
              {/* Question Top Info Bar */}
              <div className="flex items-center justify-between border-b border-slate-100 pb-3">
                <div className="flex items-center gap-2">
                  <span className="w-8 h-8 rounded-xl bg-emerald-700 text-white font-black text-sm flex items-center justify-center shadow-xs">
                    {currentIndex + 1}
                  </span>
                  <div>
                    <span className="font-mono text-[10px] text-slate-400 font-bold block">
                      {currentQuestion?.topic_slug || 'TNPSC Syllabus Unit'}
                    </span>
                    <span className="text-xs font-bold text-slate-700">
                      Question #{currentQuestion?.question_number}
                    </span>
                  </div>
                </div>

                <div className="flex items-center gap-2">
                  <span className="text-[11px] font-bold text-emerald-800 bg-emerald-50 px-2 py-0.5 rounded-md">
                    +1.5 Marks • Zero Negative
                  </span>
                  {/* Scratchpad In-Card Button */}
                  <button
                    type="button"
                    id="card-scratchpad-btn"
                    onClick={() => setIsScratchpadOpen(true)}
                    className="p-1.5 rounded-lg border border-slate-200 text-slate-500 hover:text-emerald-700 hover:border-emerald-300 transition-colors flex items-center gap-1 text-xs font-bold"
                    title="Open Scratchpad for Calculations"
                  >
                    <Pencil className="w-3.5 h-3.5 text-emerald-600" />
                    <span className="hidden sm:inline">Rough Work</span>
                  </button>
                  {/* Flag Report Button */}
                  <button
                    onClick={() => setIsReportModalOpen(true)}
                    className="p-1.5 rounded-lg border border-slate-200 text-slate-400 hover:text-rose-600 hover:border-rose-300 transition-colors"
                    title="Report Mistake / Typo on this Question"
                  >
                    <Flag className="w-4 h-4" />
                  </button>
                </div>
              </div>

              {/* Question Stem with KaTeX Math Rendering */}
              <div className="space-y-3">
                {langMode === 'both' ? (
                  <div className="space-y-2">
                    <div className="text-sm font-bold text-slate-900 leading-relaxed">
                      <MathView content={currentQuestion?.question_stem_ta} />
                    </div>
                    <div className="text-xs font-medium text-slate-600 leading-relaxed italic border-t border-slate-100 pt-2">
                      <MathView content={currentQuestion?.question_stem_en} />
                    </div>
                  </div>
                ) : (
                  <div className="text-sm font-bold text-slate-900 leading-relaxed">
                    <MathView
                      content={
                        langMode === 'en'
                          ? currentQuestion?.question_stem_en || currentQuestion?.question_stem_ta
                          : currentQuestion?.question_stem_ta || currentQuestion?.question_stem_en
                      }
                    />
                  </div>
                )}

                {/* Cropped Diagram Image if present */}
                {currentQuestion?.has_diagram && currentQuestion?.diagram_url && (
                  <div className="my-3 p-3 bg-slate-50 border border-slate-200 rounded-xl inline-block">
                    <img
                      src={currentQuestion.diagram_url}
                      alt={`Diagram for Question ${currentQuestion.question_number}`}
                      className="max-h-56 object-contain rounded"
                    />
                  </div>
                )}
              </div>

              {/* Options A - E (Including Mandatory Option E) */}
              <div className="space-y-2 pt-2 border-t border-slate-100">
                {currentQuestion?.options.map(opt => {
                  const isSelected = answers[currentIndex] === opt.letter;
                  const isOptionE = opt.letter === 'E';

                  return (
                    <button
                      key={opt.letter}
                      type="button"
                      onClick={() => handleSelectOption(opt.letter)}
                      className={`w-full p-3 rounded-xl border text-left flex items-center justify-between text-xs transition-all ${isSelected
                        ? isOptionE
                          ? 'bg-amber-100 border-amber-500 font-bold text-amber-950 shadow-2xs'
                          : 'bg-emerald-100/80 border-emerald-600 font-bold text-emerald-950 shadow-2xs scale-[1.005]'
                        : 'bg-slate-50/60 border-slate-200 text-slate-800 hover:border-slate-300 hover:bg-slate-50'
                        }`}
                    >
                      <div className="flex items-center gap-3">
                        <span
                          className={`w-6 h-6 rounded-full flex items-center justify-center font-black text-xs ${isSelected
                            ? isOptionE
                              ? 'bg-amber-500 text-slate-950'
                              : 'bg-emerald-700 text-white'
                            : 'bg-slate-200 text-slate-700'
                            }`}
                        >
                          {opt.letter}
                        </span>
                        <span>
                          {langMode === 'en'
                            ? opt.text_en || opt.text_ta
                            : opt.text_ta || opt.text_en}
                        </span>
                      </div>

                      {isOptionE && (
                        <span className="text-[10px] text-amber-800 font-bold bg-amber-200/60 px-2 py-0.5 rounded">
                          TNPSC Rule
                        </span>
                      )}
                    </button>
                  );
                })}
              </div>
            </div>
          </ContentShield>

          {/* Bottom Action Control Bar */}
          <div className="bg-white p-3 rounded-2xl border border-slate-200 shadow-xs flex flex-wrap items-center justify-between gap-2 text-xs">
            <div className="flex items-center gap-2">
              <button
                type="button"
                onClick={goToPrevQuestion}
                disabled={currentIndex === 0}
                className="px-3.5 py-2 rounded-xl border border-slate-300 font-bold text-slate-700 hover:bg-slate-100 disabled:opacity-40 flex items-center gap-1"
              >
                <ChevronLeft className="w-4 h-4" />
                <span>Previous</span>
              </button>

              <button
                type="button"
                onClick={handleClearResponse}
                disabled={answers[currentIndex] === null || answers[currentIndex] === undefined}
                className="px-3 py-2 rounded-xl border border-slate-200 text-slate-600 hover:bg-slate-100 font-semibold disabled:opacity-40"
              >
                Clear Response
              </button>
            </div>

            <div className="flex items-center gap-2">
              <button
                type="button"
                onClick={handleMarkForReviewAndNext}
                className="px-3.5 py-2 rounded-xl bg-purple-100 hover:bg-purple-200 text-purple-900 border border-purple-300 font-bold transition-colors"
              >
                Mark for Review & Next
              </button>

              <button
                type="button"
                onClick={handleSaveAndNext}
                className="px-5 py-2 rounded-xl bg-emerald-700 hover:bg-emerald-800 text-white font-black shadow-xs transition-colors flex items-center gap-1.5"
              >
                <span>Save & Next</span>
                <ChevronRight className="w-4 h-4" />
              </button>
            </div>
          </div>
        </div>

        {/* ================================================================= */}
        {/* RIGHT RAIL: Interactive OMR-Style Question Palette (4 cols)       */}
        {/* ================================================================= */}
        <div className="lg:col-span-4 bg-white p-4 rounded-2xl border border-slate-200 shadow-xs flex flex-col justify-between space-y-4">
          <div className="space-y-3">
            {/* OMR Header */}
            <div className="border-b border-slate-100 pb-2 flex items-center justify-between">
              <h3 className="font-black text-xs text-slate-900 uppercase tracking-wider">
                OMR Question Palette
              </h3>
              <span className="text-[10px] font-bold text-slate-400">
                {questions.length} Questions
              </span>
            </div>

            {/* Status Legend */}
            <div className="grid grid-cols-2 gap-2 text-[10px] font-bold bg-slate-50 p-2.5 rounded-xl border border-slate-200">
              <div className="flex items-center gap-1.5">
                <span className="w-3.5 h-3.5 rounded bg-emerald-600 shrink-0" />
                <span className="text-slate-700">Answered ({answeredCount})</span>
              </div>
              <div className="flex items-center gap-1.5">
                <span className="w-3.5 h-3.5 rounded bg-rose-600 shrink-0" />
                <span className="text-slate-700">Not Answered ({notAnsweredCount})</span>
              </div>
              <div className="flex items-center gap-1.5">
                <span className="w-3.5 h-3.5 rounded bg-purple-600 shrink-0" />
                <span className="text-slate-700">Review ({markedReviewCount})</span>
              </div>
              <div className="flex items-center gap-1.5">
                <span className="w-3.5 h-3.5 rounded bg-slate-200 border border-slate-300 shrink-0" />
                <span className="text-slate-700">Not Visited ({notVisitedCount})</span>
              </div>
            </div>

            {/* Questions Numbers Grid */}
            <div className="space-y-1">
              <span className="text-[10px] font-bold uppercase text-slate-400 block mb-1">
                Click any number to jump:
              </span>
              <div className="grid grid-cols-5 sm:grid-cols-6 md:grid-cols-8 lg:grid-cols-5 gap-1.5 max-h-[360px] overflow-y-auto p-1 border border-slate-100 rounded-xl">
                {questions.map((q, idx) => {
                  const status = statuses[idx] || 'not_visited';
                  const isCurrent = idx === currentIndex;
                  const badgeClass = getStatusBadge(status);

                  return (
                    <button
                      key={idx}
                      type="button"
                      onClick={() => jumpToQuestion(idx)}
                      className={`h-8 rounded-lg font-bold text-xs flex items-center justify-center transition-all ${badgeClass} ${isCurrent ? 'ring-2 ring-slate-950 scale-105 shadow-md' : 'hover:opacity-90'
                        }`}
                      title={`Question ${idx + 1}: ${status.replace('_', ' ')}`}
                    >
                      {idx + 1}
                    </button>
                  );
                })}
              </div>
            </div>
          </div>

          {/* Submit Test Trigger Card */}
          <div className="pt-3 border-t border-slate-100 space-y-2">
            <button
              type="button"
              onClick={() => setIsSubmitModalOpen(true)}
              className="w-full py-2.5 rounded-xl bg-slate-950 hover:bg-slate-900 text-white font-black text-xs shadow-md transition-all flex items-center justify-center gap-2"
            >
              <Award className="w-4 h-4 text-amber-400" />
              <span>Submit & Generate Rank Scorecard</span>
            </button>
          </div>
        </div>
      </main>

      {/* Submit Confirmation Modal */}
      {isSubmitModalOpen && (
        <div className="fixed inset-0 z-50 flex items-center justify-center p-4 bg-slate-950/75 backdrop-blur-xs font-sans">
          <div className="relative w-full max-w-md bg-white rounded-3xl shadow-2xl border border-slate-200 overflow-hidden text-xs">
            <div className="bg-[#ecfdf5] text-slate-900 p-4 flex items-center justify-between border-b border-emerald-200">
              <div className="flex items-center gap-2">
                <Award className="w-5 h-5 text-emerald-600" />
                <h3 className="font-bold text-sm">Submit Exam Confirmation</h3>
              </div>
              <button
                onClick={() => setIsSubmitModalOpen(false)}
                className="p-1 rounded-lg text-emerald-800 hover:text-emerald-950 hover:bg-emerald-100 transition-colors"
              >
                <X className="w-5 h-5" />
              </button>
            </div>

            <div className="p-5 space-y-3">
              <p className="text-slate-700 font-medium">
                Are you sure you want to finish and submit your exam? Here is your question attempt breakdown:
              </p>

              <div className="grid grid-cols-2 gap-2 p-3 bg-slate-50 rounded-xl border border-slate-200 text-center font-bold">
                <div className="p-2 bg-emerald-50 rounded-lg text-emerald-900">
                  <span className="text-[10px] text-emerald-600 uppercase block">Answered</span>
                  <span className="text-base font-black">{answeredCount}</span>
                </div>
                <div className="p-2 bg-purple-50 rounded-lg text-purple-900">
                  <span className="text-[10px] text-purple-600 uppercase block">Review Marked</span>
                  <span className="text-base font-black">{markedReviewCount}</span>
                </div>
                <div className="p-2 bg-rose-50 rounded-lg text-rose-900">
                  <span className="text-[10px] text-rose-600 uppercase block">Not Answered</span>
                  <span className="text-base font-black">{notAnsweredCount}</span>
                </div>
                <div className="p-2 bg-slate-100 rounded-lg text-slate-800">
                  <span className="text-[10px] text-slate-500 uppercase block">Not Visited</span>
                  <span className="text-base font-black">{notVisitedCount}</span>
                </div>
              </div>

              {notAnsweredCount + notVisitedCount > 0 && (
                <div className="p-3 bg-amber-50 rounded-xl border border-amber-200 text-amber-900">
                  <strong>TNPSC Rule Reminder:</strong> You have {notAnsweredCount + notVisitedCount} unattempted questions. With zero negative marking in TNPSC, selecting an educated guess or Option E (Answer not known) is mandatory.
                </div>
              )}
            </div>

            <div className="p-4 bg-slate-50 border-t border-slate-100 flex items-center justify-end gap-2">
              <button
                type="button"
                onClick={() => setIsSubmitModalOpen(false)}
                className="px-4 py-2 rounded-xl border border-slate-300 font-bold text-slate-600 hover:bg-slate-100"
              >
                Continue Exam
              </button>
              <button
                type="button"
                onClick={finalizeSubmission}
                className="px-5 py-2 rounded-xl bg-emerald-700 hover:bg-emerald-800 text-white font-black shadow-xs"
              >
                Yes, Submit Now
              </button>
            </div>
          </div>
        </div>
      )}

      {/* Question Error Report Modal */}
      {currentQuestion && (
        <ReportIssueModal
          question={currentQuestion}
          isOpen={isReportModalOpen}
          onClose={() => setIsReportModalOpen(false)}
          lang={langMode === 'en' ? 'en' : 'ta'}
        />
      )}

      {/* Floating Mobile Scratchpad Button */}
      <button
        type="button"
        id="mobile-floating-scratchpad"
        onClick={() => setIsScratchpadOpen(true)}
        className="fixed bottom-4 right-4 z-40 sm:hidden flex items-center gap-2 bg-emerald-700 text-white border border-emerald-600 px-4 py-2.5 rounded-full shadow-lg font-bold text-xs active:scale-95 transition-transform"
      >
        <Pencil className="w-4 h-4 text-amber-300" />
        <span>Rough Work</span>
      </button>

      {/* Universal Digital Scratchpad Modal */}
      <ScratchpadModal
        isOpen={isScratchpadOpen}
        onClose={() => setIsScratchpadOpen(false)}
        questionContext={{
          questionNumber: currentQuestion?.question_number,
          examName: exam?.title_en || exam?.title_ta,
          stem: langMode === 'en' ? currentQuestion?.question_stem_en : currentQuestion?.question_stem_ta
        }}
      />
    </div>
  );
}

export default function LiveMockExamSimulatorPage() {
  return (
    <Suspense
      fallback={
        <div className="min-h-screen bg-[#f3f6f4] flex flex-col items-center justify-center font-sans space-y-3">
          <div className="animate-spin rounded-full h-10 w-10 border-b-2 border-emerald-600" />
          <p className="text-xs font-bold text-slate-600">Initializing Exam Simulator & OMR Engine...</p>
        </div>
      }
    >
      <LiveMockExamSimulatorContent />
    </Suspense>
  );
}