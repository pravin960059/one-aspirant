'use client';

import React, { useState, useEffect } from 'react';
import Link from 'next/link';
import { useRouter } from 'next/navigation';
import { ArrowLeft, BookOpen, Sparkles, Pencil } from 'lucide-react';
import { ScratchpadCanvas } from '@/components/scratchpad/ScratchpadCanvas';
import { MobileBottomNav } from '@/components/navigation/MobileBottomNav';
import { BrandLogo } from '@/components/BrandLogo';
import { AuthService } from '@/lib/auth';

export default function ScratchpadPage() {
  const router = useRouter();
  const [langMode, setLangMode] = useState<'ta' | 'en' | 'both'>('en');
  const [authChecked, setAuthChecked] = useState(false);

  useEffect(() => {
    const session = AuthService.getClientSession();
    if (!session || !session.user) {
      router.replace('/login?redirect=/scratchpad&error=auth_required');
      return;
    }
    setAuthChecked(true);
  }, [router]);

  if (!authChecked) {
    return (
      <div className="min-h-screen bg-[#f3f6f4] flex items-center justify-center text-xs font-medium text-slate-500">
        Checking login session...
      </div>
    );
  }

  return (
    <div className="flex flex-col min-h-screen bg-[#ecfef2] text-slate-900 pb-16 sm:pb-0">
      {/* Header */}
      <header className="sticky top-0 z-30 bg-[#ecfdf5] text-slate-900 px-3 sm:px-6 py-2 sm:py-2.5 flex items-center justify-between border-b border-emerald-200/90 shadow-2xs">
        <div className="flex items-center gap-2 sm:gap-3">
          <Link
            href="/"
            className="p-1.5 rounded-lg bg-white text-emerald-800 hover:text-emerald-950 border border-emerald-200 hover:border-emerald-400 shadow-2xs flex items-center justify-center transition-colors cursor-pointer"
            title="Return to Practice Arena"
          >
            <ArrowLeft className="w-4 h-4" />
          </Link>
          <div className="flex items-center gap-2 sm:gap-2.5">
            <BrandLogo size="sm" showTagline={false} variant="light" />
            <div className="h-4 w-px bg-emerald-300 hidden sm:block" />
            <span className="text-xs sm:text-sm font-extrabold text-slate-900 tracking-tight flex items-center gap-1.5">
              <Pencil className="w-3.5 h-3.5 text-emerald-600" />
              <span>Digital Scratchpad</span>
            </span>
          </div>
        </div>

        <div className="flex items-center gap-2">
          <div className="flex items-center bg-emerald-100/70 border border-emerald-200/90 rounded-lg p-0.5 text-xs font-semibold">
            <button
              onClick={() => setLangMode('en')}
              className={`px-2 py-0.5 rounded text-xs transition-all ${langMode === 'en' ? 'bg-emerald-700 text-white font-bold' : 'text-emerald-900/80 hover:text-emerald-950'}`}
            >
              EN
            </button>
            <button
              onClick={() => setLangMode('ta')}
              className={`px-2 py-0.5 rounded text-xs transition-all ${langMode === 'ta' ? 'bg-emerald-700 text-white font-bold' : 'text-emerald-900/80 hover:text-emerald-950'}`}
            >
              தமிழ்
            </button>
          </div>
        </div>
      </header>

      {/* Main Canvas Canvas Shell */}
      <main className="flex-1 flex flex-col p-2 sm:p-4 pb-20 sm:pb-4 max-w-6xl w-full mx-auto">
        <div className="flex-1 bg-white rounded-2xl shadow-sm border border-slate-200/80 overflow-hidden flex flex-col min-h-[75vh]">
          <ScratchpadCanvas
            initialQuestionStem="Universal TNPSC Practice Canvas — Aptitude & Mental Ability"
            className="flex-1 w-full h-full"
          />
        </div>
      </main>

      {/* Mobile Bottom Navigation */}
      <MobileBottomNav langMode={langMode} />
    </div>
  );
}
