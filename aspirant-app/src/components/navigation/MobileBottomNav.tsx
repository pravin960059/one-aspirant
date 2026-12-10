'use client';

import React from 'react';
import Link from 'next/link';
import { usePathname } from 'next/navigation';
import {
  BookOpen,
  FileSpreadsheet,
  Pencil,
  Activity,
  User
} from 'lucide-react';
import { AuthService } from '@/lib/auth';

interface MobileBottomNavProps {
  onOpenScratchpad?: () => void;
  onOpenAuthModal?: () => void;
  langMode?: 'ta' | 'en' | 'both';
}

export function MobileBottomNav({
  onOpenScratchpad,
  onOpenAuthModal,
  langMode = 'en'
}: MobileBottomNavProps) {
  const pathname = usePathname();

  const isPracticeActive = pathname === '/' || pathname.startsWith('/topics') || pathname.startsWith('/tnpsc');
  const isMockActive = pathname.startsWith('/mock-exams');
  const isTelemetryActive = pathname.startsWith('/analytics');
  const isScratchpadActive = pathname === '/scratchpad';
  const isProfileActive = pathname === '/profile';

  const handleProtectedNav = (e: React.MouseEvent, targetPath: string) => {
    const session = AuthService.getClientSession();
    if (session && session.user && session.user.role !== ('guest' as any)) {
      return; // allow normal Link navigation
    }
    e.preventDefault();
    if (onOpenAuthModal) {
      onOpenAuthModal();
    } else if (typeof window !== 'undefined') {
      window.location.href = `/login?redirect=${encodeURIComponent(targetPath)}&error=auth_required`;
    }
  };

  const handleAccountClick = () => {
    const session = AuthService.getClientSession();
    if (session && session.user && session.user.role !== ('guest' as any)) {
      if (typeof window !== 'undefined') {
        window.location.href = '/profile';
      }
    } else if (onOpenAuthModal) {
      onOpenAuthModal();
    } else if (typeof window !== 'undefined') {
      window.location.href = '/login';
    }
  };

  return (
    <nav
      id="mobile-bottom-nav"
      aria-label="Mobile Navigation"
      className="fixed bottom-0 left-0 right-0 z-40 bg-white/95 backdrop-blur-xl border-t border-slate-200 shadow-[0_-4px_16px_rgba(0,0,0,0.06)] pb-safe sm:hidden"
    >
      <div className="flex items-center justify-around h-15 px-1">
        {/* 1. Practice */}
        <Link
          href="/"
          className={`flex flex-col items-center justify-center flex-1 py-1 transition-all ${
            isPracticeActive && !isScratchpadActive
              ? 'text-emerald-800 font-black'
              : 'text-slate-500 hover:text-slate-900 font-medium'
          }`}
        >
          <BookOpen className={`w-5 h-5 ${isPracticeActive && !isScratchpadActive ? 'stroke-[2.5]' : 'stroke-[1.8]'}`} />
          <span className="text-[10px] mt-0.5 tracking-tight">
            {langMode === 'ta' ? 'பயிற்சி' : 'Practice'}
          </span>
        </Link>

        {/* 2. OMR Mock */}
        <Link
          href="/mock-exams"
          onClick={(e) => handleProtectedNav(e, '/mock-exams')}
          className={`flex flex-col items-center justify-center flex-1 py-1 transition-all ${
            isMockActive
              ? 'text-emerald-800 font-black'
              : 'text-slate-500 hover:text-slate-900 font-medium'
          }`}
        >
          <FileSpreadsheet className={`w-5 h-5 ${isMockActive ? 'stroke-[2.5]' : 'stroke-[1.8]'}`} />
          <span className="text-[10px] mt-0.5 tracking-tight">
            {langMode === 'ta' ? 'தேர்வு' : 'OMR Mock'}
          </span>
        </Link>

        {/* 3. Scratchpad (Center Action) */}
        <button
          type="button"
          id="mobile-bottom-scratchpad-btn"
          onClick={() => {
            const session = AuthService.getClientSession();
            if (!session || !session.user) {
              if (onOpenAuthModal) {
                onOpenAuthModal();
              } else if (typeof window !== 'undefined') {
                window.location.href = '/login?redirect=/scratchpad&error=auth_required';
              }
              return;
            }
            if (onOpenScratchpad) {
              onOpenScratchpad();
            } else if (typeof window !== 'undefined') {
              window.location.href = '/scratchpad';
            }
          }}
          className={`flex flex-col items-center justify-center flex-1 py-1 transition-all ${
            isScratchpadActive
              ? 'text-emerald-800 font-black'
              : 'text-slate-600 hover:text-emerald-800 font-medium'
          }`}
        >
          <div className="w-8 h-8 rounded-full bg-emerald-50 border border-emerald-200 flex items-center justify-center text-emerald-800 shadow-2xs">
            <Pencil className="w-4 h-4 stroke-[2.2]" />
          </div>
          <span className="text-[10px] mt-0.5 tracking-tight font-bold text-emerald-900">
            {langMode === 'ta' ? 'வரைபலகை' : 'Scratchpad'}
          </span>
        </button>

        {/* 4. Telemetry */}
        <Link
          href="/analytics"
          onClick={(e) => handleProtectedNav(e, '/analytics')}
          className={`flex flex-col items-center justify-center flex-1 py-1 transition-all ${
            isTelemetryActive
              ? 'text-emerald-800 font-black'
              : 'text-slate-500 hover:text-slate-900 font-medium'
          }`}
        >
          <Activity className={`w-5 h-5 ${isTelemetryActive ? 'stroke-[2.5]' : 'stroke-[1.8]'}`} />
          <span className="text-[10px] mt-0.5 tracking-tight">
            {langMode === 'ta' ? 'அறிக்கை' : 'Telemetry'}
          </span>
        </Link>

        {/* 5. Profile / Auth */}
        <button
          type="button"
          onClick={handleAccountClick}
          className={`flex flex-col items-center justify-center flex-1 py-1 transition-all ${
            isProfileActive
              ? 'text-emerald-800 font-black'
              : 'text-slate-500 hover:text-slate-900 font-medium'
          }`}
        >
          <User className={`w-5 h-5 ${isProfileActive ? 'stroke-[2.5]' : 'stroke-[1.8]'}`} />
          <span className="text-[10px] mt-0.5 tracking-tight">
            {langMode === 'ta' ? 'சுயவிவரம்' : 'Account'}
          </span>
        </button>
      </div>
    </nav>
  );
}
