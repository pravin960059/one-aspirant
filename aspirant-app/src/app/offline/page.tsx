'use client';

import React from 'react';
import Link from 'next/link';
import { WifiOff, RotateCcw, BookOpen, ShieldCheck, ArrowLeft } from 'lucide-react';

export default function OfflineFallbackPage() {
  const handleReload = () => {
    if (typeof window !== 'undefined') {
      window.location.reload();
    }
  };

  return (
    <div className="min-h-screen bg-[#0b2a20] text-white flex flex-col items-center justify-center p-4 font-sans select-none">
      <div className="max-w-md w-full bg-[#071f17] border border-[#1d4d3c] rounded-3xl p-6 md:p-8 shadow-2xl text-center space-y-6">
        {/* Offline Icon Emblem */}
        <div className="w-16 h-16 rounded-2xl bg-amber-400/20 border border-amber-400 flex items-center justify-center mx-auto text-amber-400 shadow-lg">
          <WifiOff className="w-8 h-8" />
        </div>

        {/* Bilingual Heading */}
        <div className="space-y-2">
          <span className="text-[11px] font-black uppercase tracking-wider px-3 py-1 rounded-full bg-emerald-900/60 text-emerald-300 border border-emerald-700">
            Offline Practice Mode • ஆஃப்லைன் பயிற்சி
          </span>
          <h1 className="text-xl md:text-2xl font-black text-white tracking-tight">
            இணைய இணைப்பு துண்டிக்கப்பட்டது
          </h1>
          <p className="text-sm font-semibold text-emerald-200">
            You are currently working offline
          </p>
        </div>

        {/* Helpful Explanation */}
        <div className="p-4 rounded-2xl bg-[#0b2a20] border border-[#1d4d3c] text-xs text-emerald-100/90 leading-relaxed text-left space-y-2">
          <div className="flex items-center gap-2 font-bold text-amber-300">
            <ShieldCheck className="w-4 h-4 shrink-0 text-amber-400" />
            <span>பதிவிறக்கம் செய்யப்பட்ட பாடங்கள் தயார்!</span>
          </div>
          <p>
            உங்கள் சாதனத்தில் (IndexedDB) பாதுகாப்பாக என்க்ரிப்ட் செய்யப்பட்ட சமச்சீர் கல்வி குறிப்புகள் மற்றும் வினா வங்கிகளை இணையம் இல்லாமலேயே படிக்கலாம்.
          </p>
          <p className="text-[11px] text-slate-400">
            All previously visited topics remain fully interactive without network data.
          </p>
        </div>

        {/* Action Buttons */}
        <div className="space-y-2.5 pt-2">
          <Link
            href="/"
            className="w-full py-3 rounded-xl bg-amber-400 hover:bg-amber-300 text-slate-950 font-black text-xs shadow-md transition-all flex items-center justify-center gap-2"
          >
            <BookOpen className="w-4 h-4 text-slate-950" />
            <span>பதிவிறக்கிய பாடங்களைப் படிக்க (Open App)</span>
          </Link>

          <button
            onClick={handleReload}
            className="w-full py-2.5 rounded-xl border border-[#1d4d3c] hover:border-emerald-500 text-emerald-200 hover:text-white font-bold text-xs transition-colors flex items-center justify-center gap-2"
          >
            <RotateCcw className="w-3.5 h-3.5" />
            <span>இணைப்பை மீண்டும் சோதிக்க (Retry Connection)</span>
          </button>
        </div>
      </div>
    </div>
  );
}
