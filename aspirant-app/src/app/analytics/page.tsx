'use client';

import React, { useState, useEffect } from 'react';
import Link from 'next/link';
import { useRouter } from 'next/navigation';
import {
  Flame,
  Award,
  ArrowLeft,
  AlertTriangle,
  RotateCcw,
  CheckCircle2,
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
  ShieldAlert,
  Zap,
  Target,
  Pencil
} from 'lucide-react';
import {
  getAllRevisionItems,
  markQuestionMastered,
  RevisionQueueItem
} from '@/lib/cache/indexed-db';
import { dbAdapter } from '@/lib/db-adapter';
import { Subject, Question } from '@/types';
import { MathView } from '@/components/MathView';
import { BrandLogo } from '@/components/BrandLogo';
import { MobileBottomNav } from '@/components/navigation/MobileBottomNav';
import { AuthService } from '@/lib/auth';

const SUBJECT_ICONS: Record<string, React.ReactNode> = {
  'general-tamil': <BookOpen className="w-4 h-4 text-emerald-600" />,
  'general-science': <Atom className="w-4 h-4 text-blue-600" />,
  'geography': <Globe2 className="w-4 h-4 text-cyan-600" />,
  'inm': <Flag className="w-4 h-4 text-amber-600" />,
  'polity': <Scale className="w-4 h-4 text-indigo-600" />,
  'tn-admin': <Landmark className="w-4 h-4 text-purple-600" />,
  'economics': <TrendingUp className="w-4 h-4 text-green-600" />,
  'tn-culture': <Sparkles className="w-4 h-4 text-rose-600" />,
  'tn-history': <Hourglass className="w-4 h-4 text-orange-600" />,
  'aptitude': <Calculator className="w-4 h-4 text-teal-600" />,
  'reasoning': <Brain className="w-4 h-4 text-pink-600" />
};

export default function AnalyticsDashboardPage() {
  const router = useRouter();
  const [authChecked, setAuthChecked] = useState(false);
  const [subjects, setSubjects] = useState<Subject[]>([]);
  const [revisionItems, setRevisionItems] = useState<RevisionQueueItem[]>([]);
  const [activeDeckIdx, setActiveDeckIdx] = useState<number>(0);
  const [deckSelectedOpt, setDeckSelectedOpt] = useState<string | null>(null);
  const [deckFeedback, setDeckFeedback] = useState<{ isCorrect: boolean; msg: string } | null>(null);
  const [questionsMap, setQuestionsMap] = useState<Map<string, Question>>(new Map());
  // P3b: real stats (session profile + subjects API), zero-initialized
  const [stats, setStats] = useState({ solved: 0, accuracy: 0, streak: 0, traps: 0 });

  // Mistake Radar categories — computed from real revision items (P3b)
  const [mistakeCategories, setMistakeCategories] = useState<any[]>([]);

  useEffect(() => {
    const session = AuthService.getClientSession();
    if (!session || !session.user) {
      router.replace('/login?redirect=/analytics&error=auth_required');
      return;
    }
    setAuthChecked(true);
    // P3b: real stats from the signed-in profile (zeros until loaded)
    setStats({
      solved: session.user.questions_solved_count ?? 0,
      accuracy: session.user.accuracy_percentage ?? 0,
      streak: session.user.current_streak_days ?? 0,
      traps: 0,
    });

    async function loadData() {
      // 1. Subjects + real mastery/telemetry via API
      try {
        const res = await fetch('/api/subjects');
        const json = await res.json();
        if (json.success && json.data) {
          setSubjects(json.data);
          if (json.user_solved !== undefined) {
            setStats(prev => ({
              ...prev,
              solved: json.user_solved ?? prev.solved,
              accuracy: json.user_accuracy ?? prev.accuracy,
              streak: json.user_streak ?? prev.streak,
            }));
          }
        } else {
          setSubjects(await dbAdapter.getSubjects());
        }
      } catch {
        setSubjects(await dbAdapter.getSubjects());
      }

      // 2. Revision items: server SM-2 due queue merged with device-local queue.
      //    (P3b: no more invented sample mistakes.)
      let serverItems: RevisionQueueItem[] = [];
      try {
        const rRes = await fetch('/api/revision');
        const rJson = await rRes.json();
        if (rJson.success && Array.isArray(rJson.data)) serverItems = rJson.data;
      } catch {
        // offline: local only
      }
      const localItems = await getAllRevisionItems();
      const serverIds = new Set(serverItems.map(i => i.question_id));
      const items = [...serverItems, ...localItems.filter(i => !serverIds.has(i.question_id))];
      setRevisionItems(items);

      // Trap total from real mistake history
      setStats(prev => ({
        ...prev,
        traps: items.reduce((sum, i) => sum + (i.times_mistaken || 0), 0),
      }));

      // Mistake radar from real trap_type counts
      const trapCounts = new Map<string, number>();
      items.forEach(i => {
        const key = i.trap_type || 'General';
        trapCounts.set(key, (trapCounts.get(key) || 0) + (i.times_mistaken || 1));
      });
      const totalTraps = Array.from(trapCounts.values()).reduce((a, b) => a + b, 0);
      const colors = ['bg-teal-500', 'bg-indigo-500', 'bg-rose-500', 'bg-amber-500', 'bg-emerald-500'];
      setMistakeCategories(
        Array.from(trapCounts.entries())
          .sort((a, b) => b[1] - a[1])
          .slice(0, 5)
          .map(([trap, count], idx) => ({
            id: trap,
            title_ta: trap,
            title_en: trap,
            count,
            pct: totalTraps > 0 ? Math.round((count / totalTraps) * 100) : 0,
            description: `${count} mistake(s) recorded for this trap type.`,
            color: colors[idx % colors.length],
          }))
      );

      // 3. Load question objects for option choices (best effort; items already carry stems)
      const qm = new Map<string, Question>();
      const qPromises = items.map(async (item) => {
        const q = await dbAdapter.getQuestionById(item.question_id);
        if (q) qm.set(q.id, q);
      });
      await Promise.all(qPromises);
      setQuestionsMap(qm);
    }
    loadData();
  }, []);

  const unmasteredDeck = revisionItems.filter(i => !i.mastered);
  const currentDeckItem = unmasteredDeck[activeDeckIdx] || null;

  const handleDeckAnswer = (opt: string) => {
    if (!currentDeckItem) return;
    setDeckSelectedOpt(opt);
    const isCorrect = opt === currentDeckItem.correct_answer;
    if (isCorrect) {
      setDeckFeedback({
        isCorrect: true,
        msg: 'மிக நன்று! சரியான விடை. தவறு திருத்தப்பட்டது (Mastered).'
      });
      markQuestionMastered(currentDeckItem.question_id);
      // P3b: also persist mastery server-side (SM-2 queue)
      fetch('/api/revision', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ action: 'mastered', question_id: currentDeckItem.question_id }),
      }).catch(() => {});
      setRevisionItems(prev =>
        prev.map(i => (i.question_id === currentDeckItem.question_id ? { ...i, mastered: true } : i))
      );
    } else {
      setDeckFeedback({
        isCorrect: false,
        msg: currentDeckItem.mistake_explanation_ta || 'மீண்டும் அதே தவறான தெரிவு. குறிப்புகளைப் படித்து மீண்டும் முயற்சி செய்க.'
      });
    }
  };

  const handleNextDeck = () => {
    setDeckSelectedOpt(null);
    setDeckFeedback(null);
    if (activeDeckIdx < unmasteredDeck.length - 1) {
      setActiveDeckIdx(activeDeckIdx + 1);
    } else {
      setActiveDeckIdx(0);
    }
  };

  if (!authChecked) {
    return (
      <div className="min-h-screen bg-[#f3f6f4] flex items-center justify-center text-xs font-medium text-slate-500">
        Checking login session...
      </div>
    );
  }

  return (
    <div className="min-h-screen bg-[#f3f6f4] text-slate-900 flex flex-col font-sans">
      {/* Top Header */}
      <header className="sticky top-0 z-40 bg-[#ecfdf5] text-slate-900 border-b border-emerald-200/90 shadow-2xs">
        <div className="max-w-[1440px] mx-auto px-3 sm:px-4 py-2.5 sm:py-3 flex items-center justify-between gap-3">
          <div className="flex items-center gap-2 sm:gap-3">
            <Link
              href="/"
              className="p-1.5 rounded-lg bg-white text-emerald-800 hover:text-emerald-950 border border-emerald-200 hover:border-emerald-400 shadow-2xs flex items-center justify-center transition-colors cursor-pointer"
              title="Return to Practice Arena"
            >
              <ArrowLeft className="w-4 h-4" />
            </Link>
            <BrandLogo size="sm" showTagline={false} variant="light" />
            <div className="h-4 w-px bg-emerald-300 hidden sm:block" />
            <span className="text-xs sm:text-sm font-extrabold text-slate-900 tracking-tight flex items-center gap-1.5">
              <ShieldAlert className="w-4 h-4 text-amber-500" />
              <span>Mistake Radar & Analytics</span>
            </span>
          </div>

          <div className="flex items-center gap-2">
            <div className="flex items-center gap-1.5 bg-white border border-emerald-200 px-2 py-1 rounded-lg text-xs font-bold text-amber-700 shadow-2xs">
              <Flame className="w-3.5 h-3.5 fill-amber-500 text-amber-500" />
              <span>{stats.streak}</span>
            </div>
          </div>
        </div>
      </header>

      {/* Main Analytics Canvas */}
      <main className="flex-1 max-w-[1440px] w-full mx-auto px-4 sm:px-6 lg:px-8 py-6 sm:py-8 space-y-6 sm:space-y-8 pb-24 sm:pb-10">
        {/* Row 1: KPI Stat Cards */}
        <div className="grid grid-cols-2 md:grid-cols-4 gap-3 md:gap-4">
          <div className="bg-white p-4 rounded-2xl border border-slate-200 shadow-xs">
            <span className="text-[11px] font-black uppercase tracking-wider text-slate-400">Total Solved</span>
            <p className="text-2xl font-black text-slate-900 mt-1">{stats.solved} Qs</p>
            <p className="text-xs text-emerald-600 font-semibold mt-1">Your recorded attempts</p>
          </div>
          <div className="bg-white p-4 rounded-2xl border border-slate-200 shadow-xs">
            <span className="text-[11px] font-black uppercase tracking-wider text-slate-400">Overall Accuracy</span>
            <p className="text-2xl font-black text-emerald-700 mt-1">{stats.accuracy}%</p>
            <p className="text-xs text-slate-500 font-semibold mt-1">From your attempts</p>
          </div>
          <div className="bg-white p-4 rounded-2xl border border-slate-200 shadow-xs">
            <span className="text-[11px] font-black uppercase tracking-wider text-slate-400">Traps Overcome</span>
            <p className="text-2xl font-black text-amber-600 mt-1">{stats.traps}</p>
            <p className="text-xs text-slate-500 font-semibold mt-1">Identified Distractors</p>
          </div>
          <div className="bg-white p-4 rounded-2xl border border-slate-200 shadow-xs">
            <span className="text-[11px] font-black uppercase tracking-wider text-slate-400">Revision Deck Queue</span>
            <p className="text-2xl font-black text-rose-600 mt-1">{unmasteredDeck.length}</p>
            <p className="text-xs text-rose-600 font-semibold mt-1">Needs Mistake Fix</p>
          </div>
        </div>

        {/* Row 2: 2-Column Section (Root-Cause Mistake Radar + Interactive Mistake Deck) */}
        <div className="grid grid-cols-1 lg:grid-cols-12 gap-6">
          {/* Left: Root-Cause Mistake Radar (5 cols) */}
          <div className="lg:col-span-5 bg-white p-5 md:p-6 rounded-2xl border border-slate-200 shadow-xs space-y-4">
            <div className="flex items-center justify-between pb-2 border-b border-slate-100">
              <div>
                <h3 className="font-black text-slate-900 text-base">Root-Cause Mistake Radar</h3>
                <p className="text-xs text-slate-500">பிழை காரண வகைப்பாடு (Where you lose marks)</p>
              </div>
              <Target className="w-5 h-5 text-indigo-600" />
            </div>

            <div className="space-y-3.5 pt-2">
              {mistakeCategories.map((cat) => (
                <div key={cat.id} className="p-3 rounded-xl bg-slate-50 border border-slate-200/80 space-y-1.5">
                  <div className="flex justify-between text-xs font-bold text-slate-800">
                    <span className="flex items-center gap-1.5">
                      <span className={`w-2.5 h-2.5 rounded-full ${cat.color}`} />
                      <span>{cat.title_ta}</span>
                      <span className="text-slate-400 font-normal">({cat.title_en})</span>
                    </span>
                    <span className="font-extrabold">{cat.pct}% ({cat.count})</span>
                  </div>
                  <div className="w-full h-1.5 rounded-full bg-slate-200 overflow-hidden">
                    <div className={`h-full ${cat.color} rounded-full`} style={{ width: `${cat.pct}%` }} />
                  </div>
                  <p className="text-[11px] text-slate-500 leading-snug">{cat.description}</p>
                </div>
              ))}
            </div>
          </div>

          {/* Right: "Today's Mistake Fixer" Interactive Spaced Repetition Arena (7 cols) */}
          <div className="lg:col-span-7 bg-white p-5 md:p-6 rounded-2xl border border-slate-200 shadow-xs space-y-4 flex flex-col justify-between">
            <div>
              <div className="flex items-center justify-between pb-3 border-b border-slate-100">
                <div className="flex items-center gap-2">
                  <Zap className="w-5 h-5 text-amber-500 fill-amber-400" />
                  <div>
                    <h3 className="font-black text-slate-900 text-base">Today&apos;s Mistake Fixer Deck</h3>
                    <p className="text-xs text-slate-500">தவறு செய்த வினாக்களை மீண்டும் பயிற்சி செய்க</p>
                  </div>
                </div>
                {unmasteredDeck.length > 0 && (
                  <span className="text-xs font-bold bg-rose-50 text-rose-700 px-2.5 py-1 rounded-full border border-rose-200">
                    Item {activeDeckIdx + 1} of {unmasteredDeck.length}
                  </span>
                )}
              </div>

              {currentDeckItem ? (
                <div className="space-y-4 pt-3">
                  {/* Stem */}
                  <div className="p-4 rounded-xl bg-slate-50 border border-slate-200">
                    <span className="text-[10px] font-bold uppercase tracking-wider text-slate-500 block mb-1">
                      {currentDeckItem.exam_name} • Q #{currentDeckItem.question_number} • Trap: {currentDeckItem.trap_type}
                    </span>
                    <p className="font-bold text-slate-900 text-sm leading-relaxed">
                      {currentDeckItem.question_stem_ta}
                    </p>
                    <p className="text-xs text-slate-600 mt-1">
                      {currentDeckItem.question_stem_en}
                    </p>
                  </div>

                  {/* Previous Mistake Warning */}
                  <div className="p-3 rounded-lg bg-amber-50 border border-amber-200 text-xs text-amber-900 flex items-start gap-2">
                    <AlertTriangle className="w-4 h-4 text-amber-600 shrink-0 mt-0.5" />
                    <div>
                      <span className="font-bold">கடந்த முறை நீங்கள் செய்த தவறு: </span>
                      <span>{currentDeckItem.mistake_explanation_ta}</span>
                    </div>
                  </div>

                  {/* Option Choices */}
                  <div className="grid grid-cols-1 sm:grid-cols-2 gap-2.5">
                    {['A', 'B', 'C', 'D'].map((opt) => {
                      const matchedQ = currentDeckItem ? questionsMap.get(currentDeckItem.question_id) : null;
                      const optObj = matchedQ?.options?.find(o => o.letter === opt);
                      const isChosen = deckSelectedOpt === opt;
                      const isCorrect = opt === currentDeckItem.correct_answer;
                      let style = 'border-slate-200 bg-white hover:bg-slate-50 text-slate-800';

                      if (deckSelectedOpt !== null) {
                        if (isCorrect) style = 'border-emerald-500 bg-emerald-50 text-emerald-950 font-bold';
                        else if (isChosen) style = 'border-rose-500 bg-rose-50 text-rose-950 font-bold';
                        else style = 'border-slate-200 bg-slate-50 text-slate-400 opacity-60';
                      }

                      if (!authChecked) {
    return (
      <div className="min-h-screen bg-[#f3f6f4] flex items-center justify-center text-xs font-medium text-slate-500">
        Checking login session...
      </div>
    );
  }

  return (
                        <button
                          key={opt}
                          disabled={deckSelectedOpt !== null}
                          onClick={() => handleDeckAnswer(opt)}
                          className={`p-3 rounded-xl border text-xs font-bold transition-all text-left flex items-center justify-between gap-2 ${style}`}
                        >
                          <div className="flex-1 min-w-0">
                            <span className="font-extrabold text-slate-900 mr-1.5">({opt})</span>
                            <span className="font-medium text-slate-700">
                              {optObj ? (optObj.text_ta || optObj.text_en) : `தெரிவு ${opt}`}
                            </span>
                          </div>
                          {deckSelectedOpt !== null && isCorrect && <CheckCircle2 className="w-4 h-4 text-emerald-600 shrink-0" />}
                        </button>
                      );
                    })}
                  </div>

                  {/* Feedback Message */}
                  {deckFeedback && (
                    <div className={`p-3.5 rounded-xl border text-xs font-semibold animate-fadeIn ${deckFeedback.isCorrect
                        ? 'bg-emerald-50 border-emerald-300 text-emerald-950'
                        : 'bg-rose-50 border-rose-300 text-rose-950'
                      }`}>
                      {deckFeedback.msg}
                    </div>
                  )}
                </div>
              ) : (
                <div className="p-8 text-center space-y-2">
                  <div className="w-12 h-12 bg-emerald-100 text-emerald-700 rounded-full flex items-center justify-center mx-auto">
                    <CheckCircle2 className="w-6 h-6 stroke-[3]" />
                  </div>
                  <h4 className="font-bold text-slate-900">அனைத்து தவறுகளும் திருத்தப்பட்டன!</h4>
                  <p className="text-xs text-slate-500">
                    You have mastered all flagged questions in today&apos;s deck.
                  </p>
                </div>
              )}
            </div>

            {/* Bottom Deck Actions */}
            {currentDeckItem && (
              <div className="pt-4 border-t border-slate-100 flex items-center justify-between">
                <button
                  onClick={() => {
                    setDeckSelectedOpt(null);
                    setDeckFeedback(null);
                  }}
                  className="text-xs text-slate-500 hover:text-slate-800 font-semibold flex items-center gap-1"
                >
                  <RotateCcw className="w-3.5 h-3.5" />
                  <span>மீண்டும் முயற்சி</span>
                </button>
                <button
                  onClick={handleNextDeck}
                  className="px-4 py-1.5 rounded-lg bg-emerald-700 text-white text-xs font-bold hover:bg-emerald-800 transition-all shadow-xs cursor-pointer"
                >
                  அடுத்த வினா (Next in Deck) →
                </button>
              </div>
            )}
          </div>
        </div>

        {/* Row 3: Subject Accuracy Mastery Breakdown */}
        <div className="bg-white p-5 md:p-6 rounded-2xl border border-slate-200 shadow-xs space-y-4">
          <div className="flex items-center justify-between pb-2 border-b border-slate-100">
            <div>
              <h3 className="font-black text-slate-900 text-base">
                Subject Accuracy & Mastery Breakdown
              </h3>
              <p className="text-xs text-slate-500">
                10 Master Civil Service Subjects + General Tamil
              </p>
            </div>
            <Award className="w-5 h-5 text-emerald-600" />
          </div>

          <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-3">
            {subjects.map((s, idx) => {
              const subjectMastery = Math.min(100, Math.max(0, Number((s as any).mastery_percentage ?? 0)));
              if (!authChecked) {
    return (
      <div className="min-h-screen bg-[#f3f6f4] flex items-center justify-center text-xs font-medium text-slate-500">
        Checking login session...
      </div>
    );
  }

  return (
                <div key={s.slug} className="p-3.5 rounded-xl border border-slate-200/80 bg-slate-50/60 space-y-2">
                  <div className="flex items-center justify-between">
                    <div className="flex items-center gap-2">
                      {SUBJECT_ICONS[s.slug] || <BookOpen className="w-4 h-4 text-emerald-600" />}
                      <span className="font-bold text-xs text-slate-900 truncate max-w-[140px]">
                        {s.name_ta}
                      </span>
                    </div>
                    <span className="text-xs font-black text-emerald-700">{subjectMastery}%</span>
                  </div>
                  <div className="w-full h-2 rounded-full bg-slate-200 overflow-hidden">
                    <div
                      className="h-full bg-emerald-600 rounded-full transition-all duration-500"
                      style={{ width: `${subjectMastery}%` }}
                    />
                  </div>
                  <div className="flex justify-between text-[10px] text-slate-400 font-medium">
                    <span>{s.name_en}</span>
                    <span>{s.topic_count || 8} Topics</span>
                  </div>
                </div>
              );
            })}
          </div>
        </div>
      </main>

      {/* Mobile Bottom Navigation */}
      <MobileBottomNav />
    </div>
  );
}

