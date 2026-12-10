'use client';

import React, { useState, useEffect } from 'react';
import Link from 'next/link';
import { useRouter } from 'next/navigation';
import {
  Clock,
  Award,
  CheckCircle2,
  AlertCircle,
  Play,
  ArrowRight,
  BookOpen,
  Filter,
  Flame,
  Shield,
  Layers,
  ArrowLeft,
  Info,
  X,
  Pencil
} from 'lucide-react';
import { dbAdapter } from '@/lib/db-adapter';
import { MockExamMeta } from '@/types';
import { MobileBottomNav } from '@/components/navigation/MobileBottomNav';
import { BrandLogo } from '@/components/BrandLogo';
import { AuthService } from '@/lib/auth';

export default function MockExamsCatalogPage() {
  const router = useRouter();
  const [authChecked, setAuthChecked] = useState(false);
  const [exams, setExams] = useState<MockExamMeta[]>([]);
  const [categoryFilter, setCategoryFilter] = useState<string>('all');
  const [instructionsModalOpen, setInstructionsModalOpen] = useState<boolean>(false);
  const [selectedExamForModal, setSelectedExamForModal] = useState<MockExamMeta | null>(null);

  useEffect(() => {
    const session = AuthService.getClientSession();
    if (!session || !session.user) {
      router.replace('/login?redirect=/mock-exams&error=auth_required');
      return;
    }
    setAuthChecked(true);
    async function loadExams() {
      const examList = await dbAdapter.getMockExams();
      setExams(examList);
    }
    loadExams();
  }, [router]);

  if (!authChecked) {
    return (
      <div className="min-h-screen bg-[#f3f6f4] flex items-center justify-center text-xs font-medium text-slate-500">
        Checking login session...
      </div>
    );
  }

  const filteredExams = exams.filter(e => {
    if (categoryFilter !== 'all' && e.category !== categoryFilter) return false;
    return true;
  });

  const openInstructions = (exam: MockExamMeta) => {
    setSelectedExamForModal(exam);
    setInstructionsModalOpen(true);
  };

  return (
    <div className="min-h-screen bg-[#f3f6f4] text-slate-900 flex flex-col font-sans">
      {/* Top Header */}
      <header className="sticky top-0 z-40 bg-[#ecfdf5] text-slate-900 border-b border-emerald-200/90 shadow-2xs">
        <div className="max-w-[1440px] mx-auto px-3 sm:px-4 py-2.5 sm:py-3 flex items-center justify-between">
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
            <span className="text-xs sm:text-sm font-extrabold text-slate-900 tracking-tight">
              Mock Exam Simulator
            </span>
          </div>

          <div className="flex items-center gap-2">
            <div
              className="flex items-center gap-1 px-2 py-1 rounded-lg bg-white border border-emerald-200 text-xs font-black text-amber-700 shadow-2xs"
              title="14 Day Consecutive Study Streak!"
            >
              <Flame className="w-3.5 h-3.5 text-amber-500 fill-amber-500" />
              <span>14</span>
            </div>
          </div>
        </div>
      </header>

      {/* Main Content */}
      <main className="flex-1 max-w-[1440px] w-full mx-auto px-4 sm:px-6 lg:px-8 py-6 sm:py-8 space-y-6 sm:space-y-8 pb-24 sm:pb-10">
        {/* Banner Card */}
        <div className="bg-gradient-to-br from-[#ecfdf5] via-emerald-50/60 to-white text-slate-900 rounded-3xl p-6 sm:p-8 shadow-xs border border-emerald-200/90 flex flex-col md:flex-row md:items-center justify-between gap-6">
          <div className="space-y-2.5 max-w-2xl">
            <span className="inline-block px-3 py-1 rounded-full text-[11px] font-semibold uppercase tracking-wider bg-emerald-600 text-white shadow-2xs">
              Official TNPSC Standard Simulation
            </span>
            <h2 className="text-2xl sm:text-3xl font-bold text-slate-900 tracking-tight leading-tight">
              3-மணி நேர மாதிரித் தேர்வுகள் & மாநிலத் தரவரிசை
            </h2>
            <p className="text-sm sm:text-[15px] text-slate-600 leading-relaxed">
              அதிகாரப்பூர்வ TNPSC குரூப் 4 மற்றும் குரூப் 2 வினாத்தாள் வடிவில் 200 வினாக்கள், 180 நிமிடங்கள், OMR விடைப் பலகை மற்றும் "விடை தெரியவில்லை (Option E)" விதிகளுடன் உண்மையான தேர்வு அனுபவம்.
            </p>
          </div>

          <div className="bg-white/95 border border-emerald-200 p-4 rounded-2xl flex flex-col gap-2 shrink-0 md:w-64 text-xs shadow-xs">
            <div className="flex items-center justify-between text-slate-600">
              <span>Negative Marking:</span>
              <strong className="text-emerald-700 font-bold">0 (Zero)</strong>
            </div>
            <div className="flex items-center justify-between text-slate-600">
              <span>Marks per Question:</span>
              <strong className="text-amber-600 font-bold">1.5 Marks</strong>
            </div>
            <div className="flex items-center justify-between text-slate-600">
              <span>Option E Requirement:</span>
              <strong className="text-amber-600 font-bold">Mandatory</strong>
            </div>
            <div className="flex items-center justify-between text-slate-600">
              <span>Total Full Marks:</span>
              <strong className="text-emerald-700 font-bold">300 Marks</strong>
            </div>
          </div>
        </div>

        {/* Filter Toolbar */}
        <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-3 bg-white p-3 sm:p-3.5 rounded-2xl border border-slate-200 shadow-xs max-w-full overflow-hidden">
          <div className="flex items-center gap-2 max-w-full overflow-x-auto no-scrollbar py-0.5">
            <span className="text-xs font-bold text-slate-400 flex items-center gap-1 shrink-0">
              <Filter className="w-3.5 h-3.5" /> Filter:
            </span>
            <div className="flex bg-slate-100 p-0.5 rounded-lg border border-slate-200 text-xs font-bold shrink-0">
              {[
                { id: 'all', label: 'All Exams' },
                { id: 'Full Mock', label: '200 Qs Full Mocks' },
                { id: 'Mini Drill', label: 'Speed Drills (25)' },
                { id: 'Subject Booster', label: 'Tamil Boosters (50)' }
              ].map(cat => (
                <button
                  key={cat.id}
                  onClick={() => setCategoryFilter(cat.id)}
                  className={`px-2.5 sm:px-3 py-1 rounded-md transition-all whitespace-nowrap ${
                    categoryFilter === cat.id
                      ? 'bg-emerald-700 text-white shadow-2xs'
                      : 'text-slate-600 hover:text-slate-900'
                  }`}
                >
                  {cat.label}
                </button>
              ))}
            </div>
          </div>

          <span className="text-xs font-bold text-slate-500 shrink-0 hidden sm:inline">
            {filteredExams.length} Exams Available
          </span>
        </div>

        {/* Exam Cards Grid */}
        <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-5">
          {filteredExams.map(exam => {
            const isFull = exam.is_full_length;

            return (
              <div
                key={exam.id}
                className="bg-white rounded-2xl border border-slate-200 shadow-xs hover:border-emerald-500 transition-all flex flex-col justify-between overflow-hidden group"
              >
                {/* Header */}
                <div className="p-5 space-y-3">
                  <div className="flex items-center justify-between">
                    <span
                      className={`text-[10px] font-black px-2.5 py-0.5 rounded-full uppercase tracking-wider ${
                        isFull
                          ? 'bg-rose-100 text-rose-800 border border-rose-200'
                          : exam.category === 'Mini Drill'
                          ? 'bg-amber-100 text-amber-900 border border-amber-200'
                          : 'bg-indigo-100 text-indigo-900 border border-indigo-200'
                      }`}
                    >
                      {exam.category}
                    </span>
                    <span className="text-[11px] font-mono font-bold text-slate-400">
                      {exam.exam_code}
                    </span>
                  </div>

                  <div>
                    <h3 className="font-black text-slate-900 text-base group-hover:text-emerald-700 transition-colors leading-snug">
                      {exam.title_ta}
                    </h3>
                    <p className="text-xs text-slate-500 mt-1 line-clamp-1">
                      {exam.title_en}
                    </p>
                  </div>

                  <p className="text-xs text-slate-600 leading-relaxed line-clamp-2">
                    {exam.description_ta}
                  </p>

                  {/* Section Breakdown Mini Badges */}
                  <div className="pt-2 border-t border-slate-100 space-y-1.5">
                    {exam.sections.map(sec => (
                      <div
                        key={sec.id}
                        className="flex items-center justify-between text-[11px] font-medium text-slate-600 bg-slate-50 px-2.5 py-1 rounded-lg"
                      >
                        <span className="line-clamp-1">{sec.name_ta}</span>
                        <strong className="text-slate-800 shrink-0 ml-2">
                          {sec.question_count} Qs
                        </strong>
                      </div>
                    ))}
                  </div>
                </div>

                {/* Footer with Metadata & Actions */}
                <div className="p-4 bg-slate-50 border-t border-slate-100 flex items-center justify-between">
                  <div className="flex items-center gap-3 text-xs font-bold text-slate-600">
                    <span className="flex items-center gap-1 text-slate-700">
                      <Clock className="w-3.5 h-3.5 text-emerald-600" />
                      <span>{exam.duration_minutes} Mins</span>
                    </span>
                    <span>•</span>
                    <span className="text-amber-700">{exam.total_marks} Marks</span>
                  </div>

                  <div className="flex items-center gap-2">
                    <button
                      type="button"
                      onClick={() => openInstructions(exam)}
                      className="p-1.5 rounded-lg border border-slate-300 text-slate-600 hover:bg-slate-200 text-xs font-bold"
                      title="View Exam Instructions"
                    >
                      <Info className="w-4 h-4" />
                    </button>
                    <Link
                      href={`/mock-exams/${exam.id}`}
                      className="flex items-center gap-1.5 px-4 py-2 rounded-xl bg-emerald-700 hover:bg-emerald-800 text-white font-bold text-xs shadow-xs transition-all hover:scale-105"
                    >
                      <Play className="w-3.5 h-3.5 fill-white" />
                      <span>Start Test</span>
                    </Link>
                  </div>
                </div>
              </div>
            );
          })}
        </div>
      </main>

      {/* Instructions Modal */}
      {instructionsModalOpen && selectedExamForModal && (
        <div className="fixed inset-0 z-50 flex items-center justify-center p-4 bg-slate-950/70 backdrop-blur-xs font-sans">
          <div className="relative w-full max-w-xl bg-white rounded-3xl shadow-2xl border border-slate-200 overflow-hidden text-xs">
            {/* Modal Header */}
            <div className="bg-[#ecfdf5] text-slate-900 p-5 flex items-center justify-between border-b border-emerald-200">
              <div className="flex items-center gap-3">
                <div className="w-9 h-9 rounded-xl bg-emerald-600 text-white flex items-center justify-center font-black">
                  <Award className="w-5 h-5" />
                </div>
                <div>
                  <h3 className="text-sm font-bold text-slate-900">
                    {selectedExamForModal.title_ta}
                  </h3>
                  <p className="text-[11px] text-emerald-800">
                    TNPSC Official Examination Instructions
                  </p>
                </div>
              </div>
              <button
                onClick={() => setInstructionsModalOpen(false)}
                className="p-1 rounded-lg text-emerald-800 hover:text-emerald-950 hover:bg-emerald-100 transition-colors cursor-pointer"
              >
                <X className="w-5 h-5" />
              </button>
            </div>

            {/* Modal Body */}
            <div className="p-6 space-y-4 max-h-[70vh] overflow-y-auto">
              <div className="grid grid-cols-3 gap-3 p-3 bg-slate-50 rounded-2xl border border-slate-200 text-center">
                <div>
                  <span className="text-[10px] font-bold uppercase text-slate-400 block">Questions</span>
                  <span className="text-base font-black text-slate-900">{selectedExamForModal.total_questions}</span>
                </div>
                <div>
                  <span className="text-[10px] font-bold uppercase text-slate-400 block">Duration</span>
                  <span className="text-base font-black text-slate-900">{selectedExamForModal.duration_minutes} Mins</span>
                </div>
                <div>
                  <span className="text-[10px] font-bold uppercase text-slate-400 block">Total Marks</span>
                  <span className="text-base font-black text-slate-900">{selectedExamForModal.total_marks}</span>
                </div>
              </div>

              <div className="space-y-2">
                <h4 className="font-black text-slate-900 text-xs uppercase tracking-wider">
                  முக்கிய தேர்வு விதிமுறைகள் (Important Exam Rules):
                </h4>
                <ul className="space-y-1.5 text-slate-700 leading-relaxed list-disc list-inside">
                  <li>ஒவ்வொரு சரியான விடைக்கும் <strong>1.5 மதிப்பெண்கள்</strong> வழங்கப்படும்.</li>
                  <li>TNPSC தேர்வுகளில் தவறான விடைகளுக்கு <strong>எதிர்மறை மதிப்பெண்கள் இல்லை (Zero Negative Marks)</strong>.</li>
                  <li><strong>தெரிவு E (விடை தெரியவில்லை):</strong> விடை தெரியாத பட்சத்தில் தெரிவு 'E'-ஐ கட்டாயம் தேர்வு செய்ய வேண்டும். விடையளிக்காமல் விடுவது தவிர்க்கப்பட வேண்டும்.</li>
                  <li>OMR பலகையில் வினாக்களை <strong>'Mark for Review'</strong> செய்து பின்னர் மீள்பார்வையிடலாம்.</li>
                  <li>நேரம் முடிந்தவுடன் தேர்வு தானாகவே முடிவுக்கு வந்து <strong>மாநிலத் தரவரிசை அட்டை (Rank Scorecard)</strong> வெளியாகும்.</li>
                </ul>
              </div>

              <div className="p-3 bg-amber-50 rounded-xl border border-amber-200 text-amber-900 font-medium">
                💡 தேர்வின் போது இணைய இணைப்பு துண்டிக்கப்பட்டாலும், உங்கள் விடைகள் பிரவுசரில் பாதுகாப்பாக சேமிக்கப்படும் (Offline-Resilient Autosave).
              </div>
            </div>

            {/* Modal Footer */}
            <div className="p-4 bg-slate-50 border-t border-slate-100 flex items-center justify-end gap-2">
              <button
                type="button"
                onClick={() => setInstructionsModalOpen(false)}
                className="px-4 py-2 rounded-xl border border-slate-300 font-bold text-slate-600 hover:bg-slate-100"
              >
                Close
              </button>
              <Link
                href={`/mock-exams/${selectedExamForModal.id}`}
                className="px-5 py-2 rounded-xl bg-emerald-700 hover:bg-emerald-800 text-white font-black shadow-xs flex items-center gap-1.5"
              >
                <Play className="w-3.5 h-3.5 fill-white" />
                <span>Agree & Begin Test</span>
              </Link>
            </div>
          </div>
        </div>
      )}

      {/* Mobile Bottom Navigation */}
      <MobileBottomNav />
    </div>
  );
}

