'use client';

import React, { useState } from 'react';
import { useRouter } from 'next/navigation';
import {
  Target,
  Flame,
  Check,
  ArrowRight,
  Sparkles,
  Zap,
  Calendar,
  Award
} from 'lucide-react';
import { AuthService } from '@/lib/auth';

export default function OnboardingPage() {
  const router = useRouter();

  const [dailyGoal, setDailyGoal] = useState<25 | 50 | 100>(50);
  const [studyPace, setStudyPace] = useState<'casual' | 'regular' | 'intensive'>('regular');
  const [targetDate, setTargetDate] = useState('2026-06-15');
  const [loading, setLoading] = useState(false);

  const handleFinishOnboarding = async () => {
    setLoading(true);
    await AuthService.completeOnboarding({
      daily_goal_questions: dailyGoal,
      study_pace: studyPace,
      target_exam_date: targetDate
    });
    router.push('/');
  };

  return (
    <div className="min-h-screen bg-[#f3f6f4] flex flex-col justify-center py-12 px-4 sm:px-6 lg:px-8 font-sans">
      <div className="sm:mx-auto sm:w-full sm:max-w-xl">
        <div className="text-center mb-6">
          <span className="bg-emerald-100 text-emerald-800 text-[11px] font-black uppercase px-3 py-1 rounded-full border border-emerald-300">
            படி 2 / 2: தனிப்பயன் இலக்கு நிர்ணயம் (Goal Setup)
          </span>
          <h2 className="text-2xl font-black text-slate-900 tracking-tight mt-2">
            உங்கள் தினசரி TNPSC பயிற்சி இலக்கு என்ன?
          </h2>
          <p className="mt-1 text-xs text-slate-500">
            தினசரி சிறிய இலக்குகளே மாநில அளவிலான முதல் 1% தரவரிசையை உறுதி செய்யும்.
          </p>
        </div>

        <div className="bg-white py-8 px-6 shadow-xl rounded-2xl border border-slate-200 sm:px-8 space-y-6">
          {/* Daily Goal Options */}
          <div className="space-y-3">
            <label className="block text-xs font-black uppercase tracking-wider text-slate-500">
              தினசரி தீர்க்க வேண்டிய வினாக்கள் எண்ணிக்கை (Daily Target)
            </label>

            <div className="grid grid-cols-1 sm:grid-cols-3 gap-3">
              {[
                {
                  count: 25 as const,
                  pace: 'casual' as const,
                  title: '25 வினாக்கள்',
                  sub: 'மிதமான பயிற்சி',
                  time: '~15 நிமிடம் / நாள்',
                  badge: 'வேலைக்குச் செல்வோர்'
                },
                {
                  count: 50 as const,
                  pace: 'regular' as const,
                  title: '50 வினாக்கள்',
                  sub: 'பரிந்துரைக்கப்படும் இலக்கு',
                  time: '~30 நிமிடம் / நாள்',
                  badge: 'சிறந்த சமநிலை',
                  recommended: true
                },
                {
                  count: 100 as const,
                  pace: 'intensive' as const,
                  title: '100 வினாக்கள்',
                  sub: 'தீவிர பயிற்சி (Ranker)',
                  time: '~60 நிமிடம் / நாள்',
                  badge: 'Top 1% State Merit'
                }
              ].map((opt) => {
                const isSelected = dailyGoal === opt.count;
                return (
                  <button
                    key={opt.count}
                    type="button"
                    onClick={() => {
                      setDailyGoal(opt.count);
                      setStudyPace(opt.pace);
                    }}
                    className={`p-4 rounded-xl border text-left transition-all relative flex flex-col justify-between ${
                      isSelected
                        ? 'border-emerald-600 bg-emerald-50/80 ring-2 ring-emerald-600 shadow-sm'
                        : 'border-slate-200 bg-white hover:bg-slate-50'
                    }`}
                  >
                    {opt.recommended && (
                      <span className="absolute -top-2.5 right-3 bg-emerald-600 text-white text-[9px] font-black uppercase px-2 py-0.5 rounded-full shadow-xs">
                        Recommended
                      </span>
                    )}
                    <div>
                      <span className="text-[10px] font-bold text-emerald-800 bg-emerald-100/60 px-1.5 py-0.5 rounded">
                        {opt.badge}
                      </span>
                      <h4 className="text-lg font-black text-slate-900 mt-2">{opt.title}</h4>
                      <p className="text-xs text-slate-600 font-semibold">{opt.sub}</p>
                    </div>
                    <p className="text-[11px] text-slate-400 mt-3 pt-2 border-t border-slate-100">
                      {opt.time}
                    </p>
                  </button>
                );
              })}
            </div>
          </div>

          {/* Target Exam Date Countdown */}
          <div className="p-4 rounded-xl bg-slate-50 border border-slate-200 space-y-2">
            <div className="flex items-center justify-between">
              <span className="text-xs font-bold text-slate-800 flex items-center gap-1.5">
                <Calendar className="w-4 h-4 text-emerald-700" />
                எதிர்பார்க்கப்படும் தேர்வுத் தேதி (Target Exam Date)
              </span>
              <span className="text-xs font-black text-emerald-800 bg-emerald-100 px-2 py-0.5 rounded">
                TNPSC 2026 Cycle
              </span>
            </div>
            <input
              type="date"
              value={targetDate}
              onChange={(e) => setTargetDate(e.target.value)}
              className="w-full px-3 py-2 border border-slate-300 rounded-lg text-xs bg-white focus:outline-none focus:border-emerald-600"
            />
          </div>

          {/* Finish Button */}
          <button
            onClick={handleFinishOnboarding}
            disabled={loading}
            className="w-full py-3 bg-emerald-700 hover:bg-emerald-800 text-white font-bold text-sm rounded-xl shadow-md transition-all flex items-center justify-center gap-2 cursor-pointer"
          >
            <span>இலக்கை உறுதி செய்து பயிற்சியைத் தொடங்குக (Start Practicing Now)</span>
            <ArrowRight className="w-4 h-4" />
          </button>
        </div>
      </div>
    </div>
  );
}

