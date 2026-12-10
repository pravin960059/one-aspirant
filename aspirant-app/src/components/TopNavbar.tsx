'use client';

import React, { useState, useEffect, useRef } from 'react';
import Link from 'next/link';
import {
  Menu,
  X,
  Search,
  User,
  ShieldAlert,
  Award,
  Flame,
  Zap,
  Download,
  LogOut,
  Sparkles,
  BookOpen,
  Atom,
  Globe2,
  Flag,
  Scale,
  Landmark,
  TrendingUp,
  Hourglass,
  Calculator,
  Brain,
  ShieldCheck,
  Pencil,
  ChevronDown,
  Target,
  CheckCircle2,
  Bookmark,
  AlertTriangle
} from 'lucide-react';
import { Subject, SyllabusTopic, UserRole, UserProfile } from '@/types';
import { AuthService } from '@/lib/auth';
import { BrandLogo } from './BrandLogo';

export type DisplayLangMode = 'en' | 'both' | 'ta';

interface TopNavbarProps {
  subjects: Subject[];
  selectedSubject: string;
  onSelectSubject: (slug: string) => void;
  topics?: SyllabusTopic[];
  selectedTopic?: string;
  onSelectTopic?: (slug: string) => void;
  masteryStats?: {
    solved: number;
    trapsFallen: number;
    streak: number;
    bookmarksCount: number;
  };
  langMode: DisplayLangMode;
  onSelectLangMode: (mode: DisplayLangMode) => void;
  sidebarOpen?: boolean;
  onToggleSidebar?: () => void;
  onOpenSearch: () => void;
  onOpenProModal: () => void;
  onOpenAuthModal: (tab?: 'signin' | 'signup') => void;
  onOpenScratchpad?: () => void;
  isProUnlocked: boolean;
  showProBadge?: boolean;
}

const SUBJECT_ICONS: Record<string, React.ReactNode> = {
  'general-tamil': <BookOpen className="w-3.5 h-3.5" />,
  'general-science': <Atom className="w-3.5 h-3.5" />,
  'geography': <Globe2 className="w-3.5 h-3.5" />,
  'inm': <Flag className="w-3.5 h-3.5" />,
  'polity': <Scale className="w-3.5 h-3.5" />,
  'tn-admin': <Landmark className="w-3.5 h-3.5" />,
  'economics': <TrendingUp className="w-3.5 h-3.5" />,
  'tn-culture': <Sparkles className="w-3.5 h-3.5" />,
  'tn-history': <Hourglass className="w-3.5 h-3.5" />,
  'aptitude': <Calculator className="w-3.5 h-3.5" />,
  'reasoning': <Brain className="w-3.5 h-3.5" />
};

export const TopNavbar: React.FC<TopNavbarProps> = ({
  subjects,
  selectedSubject,
  onSelectSubject,
  topics,
  selectedTopic,
  onSelectTopic,
  masteryStats,
  langMode,
  onSelectLangMode,
  sidebarOpen,
  onToggleSidebar,
  onOpenSearch,
  onOpenProModal,
  onOpenAuthModal,
  onOpenScratchpad,
  isProUnlocked,
  showProBadge = false
}) => {
  const [sessionUser, setSessionUser] = useState<UserProfile | null>(null);
  const [avatarMenuOpen, setAvatarMenuOpen] = useState(false);
  const [subtopicMenuOpen, setSubtopicMenuOpen] = useState(false);
  const [dropdownLeftPx, setDropdownLeftPx] = useState<number>(16);
  const avatarDropdownRef = useRef<HTMLDivElement>(null);
  const subjectDropdownRef = useRef<HTMLDivElement>(null);

  useEffect(() => {
    const session = AuthService.getClientSession();
    if (session && session.user) {
      setSessionUser(session.user);
    } else {
      setSessionUser(null);
    }
  }, []);

  // Close dropdowns when clicking outside
  useEffect(() => {
    const handleClickOutside = (e: MouseEvent) => {
      if (avatarDropdownRef.current && !avatarDropdownRef.current.contains(e.target as Node)) {
        setAvatarMenuOpen(false);
      }
      if (subjectDropdownRef.current && !subjectDropdownRef.current.contains(e.target as Node)) {
        setSubtopicMenuOpen(false);
      }
    };
    document.addEventListener('mousedown', handleClickOutside);
    return () => document.removeEventListener('mousedown', handleClickOutside);
  }, []);

  const handleLogout = () => {
    AuthService.logout();
    setSessionUser(null);
    setAvatarMenuOpen(false);
    window.location.reload();
  };

  const handleQuickRoleSwitch = (role: 'student_free' | 'student_pro' | 'admin') => {
    const session = AuthService.switchDevRole(role);
    if (session) {
      setSessionUser(session.user);
    }
    setAvatarMenuOpen(false);
    window.location.reload();
  };

  const isGuest = !sessionUser;

  return (
    <div id="top-navbar-sticky-wrapper" className="sticky top-0 z-40 bg-[#ecfdf5] shadow-xs select-none font-sans w-full max-w-full overflow-visible border-b border-emerald-200/90">
      <header className="bg-[#ecfdf5] text-slate-900 border-b border-emerald-200/60 w-full relative z-20">
        {/* -------------------------------------------------------------------- */}
        {/* ROW 1: BRAND LOGO + SEARCH + CONTROLS + AUTH */}
        {/* -------------------------------------------------------------------- */}
        <div className="max-w-[1440px] w-full mx-auto px-2 sm:px-4 py-1.5 sm:py-2.5 flex items-center justify-between gap-1.5 sm:gap-3">
          {/* Left: Brand Logo */}
          <div className="flex items-center gap-1 sm:gap-3 shrink-0">
            {onToggleSidebar && (
              <button
                onClick={onToggleSidebar}
                id="mobile-syllabus-toggle"
                data-testid="mobile-syllabus-toggle"
                aria-label="Toggle Syllabus Sidebar"
                title="Toggle Syllabus Sidebar"
                className="hidden p-1 rounded-lg text-emerald-800 hover:text-emerald-950 hover:bg-emerald-100/80 transition-colors cursor-pointer"
              >
                {sidebarOpen ? <X className="w-5 h-5" /> : <Menu className="w-5 h-5" />}
              </button>
            )}

            <BrandLogo size="md" showTagline variant="light" />
          </div>

          {/* Center: Hybrid Bilingual Search Bar (Ctrl+K Command Palette Trigger) */}
          <div className="relative flex-1 max-w-sm hidden md:block">
            <button
              id="global-search-trigger"
              onClick={onOpenSearch}
              className="w-full bg-white hover:bg-emerald-50/70 border border-emerald-200 hover:border-emerald-400 rounded-xl pl-8 pr-16 py-1.5 text-xs text-left text-emerald-800/85 hover:text-emerald-950 transition-all shadow-2xs flex items-center justify-between group cursor-pointer"
            >
              <div className="flex items-center gap-2 truncate">
                <Search className="w-3.5 h-3.5 text-emerald-600 group-hover:text-emerald-700 shrink-0" />
                <span className="truncate">
                  {langMode === 'ta'
                    ? 'தேடுக (Topics, PYQs, சூத்திரங்கள்)...'
                    : langMode === 'both'
                      ? 'Search / தேடுக (PYQs, Notes)...'
                      : 'Search topics, PYQs, formulas...'}
                </span>
              </div>
              <span className="inline-flex items-center gap-0.5 text-[10px] font-mono font-bold text-emerald-800 bg-emerald-100 border border-emerald-300/80 px-1.5 py-0.5 rounded shadow-2xs shrink-0">
                ⌘K
              </span>
            </button>
          </div>

          {/* Right Controls: PWA Badge + Language Segmented Switcher + Auth / Profile */}
          <div className="flex items-center gap-2 sm:gap-2.5">
            {/* ✏️ Digital Scratchpad Trigger (Logged-in users only; Guests prompted to sign in) */}
            {onOpenScratchpad && !isGuest && (
              <button
                type="button"
                id="top-scratchpad-btn"
                data-testid="navbar-scratchpad-trigger"
                onClick={onOpenScratchpad}
                className="hidden sm:flex items-center gap-1.5 px-2.5 py-1 rounded-xl bg-white border border-emerald-200 hover:border-emerald-400 text-xs font-bold text-emerald-900 hover:text-black shadow-2xs transition-all cursor-pointer"
                title="Open Digital Scratchpad (Rough Work & Writing Board)"
              >
                <Pencil className="w-3.5 h-3.5 text-emerald-600" />
                <span>Scratchpad</span>
              </button>
            )}

            {/* 3-Way Language Switcher: English (Default) | Bilingual (EN + தமிழ்) | தமிழ் */}
            <div
              role="group"
              aria-label="Language Mode"
              className="flex items-center p-0.5 bg-emerald-100/70 border border-emerald-200/90 rounded-xl text-xs font-medium shrink-0"
            >
              <button
                type="button"
                id="lang-btn-en"
                onClick={() => onSelectLangMode('en')}
                className={`px-1.5 py-0.5 sm:px-2.5 sm:py-1 rounded-lg transition-all text-[11px] sm:text-xs ${langMode === 'en'
                  ? 'bg-emerald-600 text-white shadow-xs font-semibold'
                  : 'text-emerald-900/80 hover:text-emerald-950 font-medium'
                  }`}
                title="English (Default)"
              >
                EN
              </button>
              <button
                type="button"
                id="lang-btn-both"
                onClick={() => onSelectLangMode('both')}
                className={`px-1.5 py-0.5 sm:px-2.5 sm:py-1 rounded-lg transition-all text-[11px] sm:text-xs ${langMode === 'both'
                  ? 'bg-emerald-600 text-white shadow-xs font-semibold'
                  : 'text-emerald-900/80 hover:text-emerald-950 font-medium'
                  }`}
                title="Bilingual: English + தமிழ்"
              >
                BI
              </button>
              <button
                type="button"
                id="lang-btn-ta"
                onClick={() => onSelectLangMode('ta')}
                className={`px-1.5 py-0.5 sm:px-2.5 sm:py-1 rounded-lg transition-all text-[11px] sm:text-xs ${langMode === 'ta'
                  ? 'bg-emerald-600 text-white shadow-xs font-semibold'
                  : 'text-emerald-900/80 hover:text-emerald-950 font-medium'
                  }`}
                title="தமிழ் மட்டும் (Tamil Only)"
              >
                தமிழ்
              </button>
            </div>

            {/* Pro Pass Pill (Phase 2 — hidden in Phase 1 launch) */}
            {showProBadge && (
              <button
                onClick={onOpenProModal}
                className={`hidden sm:flex items-center gap-1.5 px-2.5 py-1 rounded-xl text-xs font-semibold transition-all cursor-pointer ${isProUnlocked || sessionUser?.subscription_tier === 'pro' || sessionUser?.role === 'admin'
                  ? 'bg-amber-400 text-slate-950 shadow-xs hover:bg-amber-300'
                  : 'bg-emerald-100 text-emerald-900 border border-emerald-300 hover:bg-emerald-200/80'
                  }`}
                title="Pro Pass: Unlimited Question Bank & 10s Shortcuts"
              >
                <Award className="w-3.5 h-3.5 text-amber-500 fill-amber-400" />
                <span>
                  {isProUnlocked || sessionUser?.subscription_tier === 'pro' ? 'Pro Pass Active' : 'Get Pro Pass'}
                </span>
              </button>
            )}

            {/* User Auth & Profile Controls */}
            {isGuest ? (
              /* Logged Out / Guest State */
              <div className="flex items-center gap-1.5 shrink-0">
                <button
                  onClick={() => onOpenAuthModal('signin')}
                  className="px-2.5 py-1 sm:px-3 sm:py-1.5 rounded-xl border border-emerald-300 hover:border-emerald-500 bg-white hover:bg-emerald-50 text-emerald-900 font-medium text-xs shadow-2xs transition-all cursor-pointer"
                >
                  Log In
                </button>
                <button
                  onClick={() => onOpenAuthModal('signup')}
                  className="hidden sm:flex px-3 py-1.5 rounded-xl bg-gradient-to-r from-emerald-600 to-teal-600 hover:from-emerald-700 hover:to-teal-700 text-white font-semibold text-xs shadow-xs items-center gap-1.5 transition-all cursor-pointer"
                >
                  <Sparkles className="w-3.5 h-3.5 fill-current" />
                  <span>Join 1%</span>
                </button>
              </div>
            ) : (
              /* Logged In State */
              <div className="flex items-center gap-1.5 sm:gap-2 shrink-0" ref={avatarDropdownRef}>
                {/* Daily Streak Indicator */}
                <div
                  className="flex items-center gap-1 px-1.5 py-0.5 sm:px-2 sm:py-1 rounded-lg bg-white border border-emerald-200 text-xs font-semibold text-amber-600 shadow-2xs"
                  title={`${sessionUser.current_streak_days || 14} Day Consecutive Study Streak!`}
                >
                  <Flame className="w-3.5 h-3.5 text-amber-500 fill-amber-500" />
                  <span>{sessionUser.current_streak_days || 14}</span>
                </div>

                {/* Avatar Dropdown */}
                <div className="relative">
                  <button
                    onClick={() => setAvatarMenuOpen(!avatarMenuOpen)}
                    className="w-7 h-7 sm:w-8 sm:h-8 rounded-xl bg-gradient-to-br from-emerald-600 to-teal-700 border border-emerald-400/50 flex items-center justify-center text-white text-xs font-semibold shadow-xs hover:ring-2 hover:ring-emerald-400 transition-all cursor-pointer"
                    title="Aspirant Account & Tools"
                  >
                    {sessionUser.display_name?.charAt(0) || 'A'}
                  </button>

                  {avatarMenuOpen && (
                    <div
                      id="avatar-dropdown-menu"
                      data-testid="avatar-dropdown-menu"
                      className="absolute right-0 mt-2 w-72 sm:w-80 max-w-[calc(100vw-1rem)] bg-white rounded-2xl shadow-2xl border border-slate-200/90 p-3 text-slate-900 text-xs animate-fadeIn z-50 ring-1 ring-black/5"
                    >
                      {/* User Profile Header Card */}
                      <div className="p-2.5 bg-slate-50/90 rounded-xl border border-slate-100 flex items-center gap-2.5">
                        <div className="w-9 h-9 rounded-xl bg-gradient-to-br from-emerald-600 to-teal-700 text-white font-black flex items-center justify-center text-sm shadow-2xs shrink-0">
                          {sessionUser.display_name?.charAt(0) || 'A'}
                        </div>
                        <div className="min-w-0 flex-1">
                          <div className="flex items-center gap-1.5 flex-wrap">
                            <p className="font-extrabold text-slate-900 truncate">
                              {sessionUser.display_name}
                            </p>
                            <span
                              className={`text-[9px] font-black px-1.5 py-0.2 rounded-full ${
                                sessionUser.role === 'admin'
                                  ? 'bg-rose-100 text-rose-800'
                                  : sessionUser.role === 'student_pro'
                                  ? 'bg-amber-100 text-amber-900'
                                  : 'bg-slate-200 text-slate-800'
                              }`}
                            >
                              {sessionUser.role === 'admin'
                                ? 'Admin ⚡'
                                : sessionUser.role === 'student_pro'
                                ? 'Pro Pass 🔥'
                                : 'Free Tier'}
                            </span>
                          </div>
                          <p className="text-[11px] text-slate-500 truncate mt-0.5">
                            {sessionUser.email || sessionUser.phone || 'student@aspirant.tn.gov.in'}
                          </p>
                        </div>
                      </div>

                      {/* 1-Click Profile / Account Switcher */}
                      <div className="mt-2.5 pt-2 border-t border-slate-100">
                        <div className="flex items-center justify-between mb-1.5 px-0.5">
                          <span className="text-[10px] font-black text-slate-400 uppercase tracking-wider">
                            Switch Profile:
                          </span>
                          <button
                            type="button"
                            onClick={() => {
                              setAvatarMenuOpen(false);
                              onOpenAuthModal('signin');
                            }}
                            className="text-[10px] font-bold text-emerald-700 hover:text-emerald-900 hover:underline cursor-pointer"
                          >
                            Use My Phone &rarr;
                          </button>
                        </div>
                        <div className="grid grid-cols-3 gap-1">
                          <button
                            type="button"
                            onClick={() => handleQuickRoleSwitch('student_free')}
                            className={`py-1.5 px-1 rounded-lg text-center text-[10px] transition-all cursor-pointer ${
                              sessionUser.role === 'student_free'
                                ? 'bg-slate-900 text-white font-black shadow-2xs'
                                : 'bg-slate-100 text-slate-700 hover:bg-slate-200 font-bold'
                            }`}
                            title="Switch to Free Candidate (கவிதா சுந்தரம்)"
                          >
                            👤 Free
                          </button>
                          <button
                            type="button"
                            onClick={() => handleQuickRoleSwitch('student_pro')}
                            className={`py-1.5 px-1 rounded-lg text-center text-[10px] transition-all cursor-pointer ${
                              sessionUser.role === 'student_pro'
                                ? 'bg-amber-500 text-slate-950 font-black shadow-2xs'
                                : 'bg-amber-100 text-amber-900 hover:bg-amber-200 font-bold'
                            }`}
                            title="Switch to Pro Candidate (வெற்றிவேல் பழனி)"
                          >
                            🔥 Pro
                          </button>
                          <button
                            type="button"
                            onClick={() => handleQuickRoleSwitch('admin')}
                            className={`py-1.5 px-1 rounded-lg text-center text-[10px] transition-all cursor-pointer ${
                              sessionUser.role === 'admin'
                                ? 'bg-rose-700 text-white font-black shadow-2xs'
                                : 'bg-rose-100 text-rose-900 hover:bg-rose-200 font-bold'
                            }`}
                            title="Switch to Admin (Dr. Selvanathan IAS)"
                          >
                            ⚡ Admin
                          </button>
                        </div>
                      </div>

                      {/* Navigation Links */}
                      <div className="mt-2.5 pt-2 border-t border-slate-100 space-y-0.5">
                        <Link
                          href="/profile"
                          onClick={() => setAvatarMenuOpen(false)}
                          className="w-full flex items-center gap-2 px-2.5 py-1.5 rounded-xl hover:bg-slate-100 font-bold text-slate-700 transition-colors"
                        >
                          <User className="w-4 h-4 text-emerald-600 shrink-0" />
                          <span>My Profile & Bookmarks</span>
                        </Link>

                        <Link
                          href="/analytics"
                          onClick={() => setAvatarMenuOpen(false)}
                          className="w-full flex items-center gap-2 px-2.5 py-1.5 rounded-xl hover:bg-slate-100 font-bold text-slate-700 transition-colors"
                        >
                          <ShieldAlert className="w-4 h-4 text-amber-500 shrink-0" />
                          <span>Mistake Radar & Analytics</span>
                        </Link>

                        <Link
                          href="/mock-exams"
                          onClick={() => setAvatarMenuOpen(false)}
                          className="w-full flex items-center gap-2 px-2.5 py-1.5 rounded-xl hover:bg-slate-100 font-bold text-slate-700 transition-colors"
                        >
                          <Award className="w-4 h-4 text-indigo-600 shrink-0" />
                          <span>Mock Exams Simulator</span>
                        </Link>

                        {(sessionUser.role === 'admin' || process.env.NODE_ENV !== 'production') && (
                          <Link
                            href="/admin"
                            onClick={() => setAvatarMenuOpen(false)}
                            className="w-full flex items-center gap-2 px-2.5 py-1.5 rounded-xl hover:bg-rose-50 font-bold text-rose-700 transition-colors"
                          >
                            <ShieldCheck className="w-4 h-4 text-rose-600 shrink-0" />
                            <span>Admin Studio & Sync</span>
                          </Link>
                        )}
                      </div>

                      {/* Logout */}
                      <div className="mt-2 pt-1.5 border-t border-slate-100">
                        <button
                          onClick={handleLogout}
                          className="w-full flex items-center justify-center gap-1.5 px-3 py-1.5 rounded-xl hover:bg-rose-50 font-bold text-rose-600 transition-colors cursor-pointer text-xs"
                        >
                          <LogOut className="w-3.5 h-3.5" />
                          <span>Log Out (Reset to Guest)</span>
                        </button>
                      </div>
                    </div>
                  )}
                </div>
              </div>
            )}
          </div>
        </div>
      </header>

      {/* -------------------------------------------------------------------- */}
      {/* ROW 2: SUBJECTS BAR + CLICK-TO-OPEN SUBTOPICS DROPDOWN               */}
      {/* -------------------------------------------------------------------- */}
      <div ref={subjectDropdownRef} className="relative">
        <nav aria-label="Subjects" className="border-b border-emerald-200/80 bg-[#e6f7ef]/90 w-full max-w-full overflow-hidden">
          <div className="max-w-[1440px] w-full mx-auto px-2 sm:px-4 py-1.5 flex items-center gap-1.5 overflow-x-auto scrollbar-none">
            {subjects.map((subj) => {
              const isSelected = selectedSubject === subj.slug;
              const icon = SUBJECT_ICONS[subj.slug] || <BookOpen className="w-3.5 h-3.5" />;

              return (
                <button
                  key={subj.slug}
                  type="button"
                  onClick={(e) => {
                    const rect = e.currentTarget.getBoundingClientRect();
                    const maxLeft = typeof window !== 'undefined' ? Math.max(8, window.innerWidth - 336) : 16;
                    setDropdownLeftPx(Math.min(Math.max(8, rect.left), maxLeft));

                    if (isSelected) {
                      setSubtopicMenuOpen((prev) => !prev);
                    } else {
                      onSelectSubject(subj.slug);
                      if (topics && onSelectTopic) {
                        setSubtopicMenuOpen(true);
                      }
                    }
                  }}
                  className={`flex items-center gap-1.5 px-3 py-1.5 rounded-xl text-xs whitespace-nowrap transition-all shrink-0 cursor-pointer ${isSelected
                    ? 'bg-emerald-600 text-white shadow-xs font-semibold'
                    : 'text-emerald-900/80 hover:text-emerald-950 hover:bg-emerald-100/70 font-medium'
                    }`}
                >
                  <span className={isSelected ? 'text-white' : 'text-emerald-700'}>{icon}</span>
                  <span>{subj.name_en}</span>
                  {topics && onSelectTopic && (
                    <ChevronDown
                      className={`w-3.5 h-3.5 transition-transform ${isSelected && subtopicMenuOpen ? 'rotate-180' : ''} ${
                        isSelected ? 'text-emerald-100' : 'text-emerald-700/60'
                      }`}
                    />
                  )}
                  <span className="sr-only">{subj.name_ta}</span>
                </button>
              );
            })}
          </div>
        </nav>

        {/* Subtopics Dropdown appearing directly under the clicked Subject */}
        {subtopicMenuOpen && topics && onSelectTopic && (
          <div
            id="topic-select-dropdown"
            data-testid="topic-select-dropdown"
            style={{ left: `${dropdownLeftPx}px` }}
            className="absolute top-full mt-1.5 w-[calc(100vw-1rem)] max-w-sm bg-white rounded-2xl shadow-2xl border border-emerald-200 p-2.5 z-50 animate-fadeIn text-xs"
          >
            <div className="flex items-center justify-between px-2 pb-2 mb-1.5 border-b border-slate-100">
              <span className="font-semibold text-emerald-900">
                {langMode === 'ta'
                  ? (subjects.find(s => s.slug === selectedSubject)?.name_ta || 'துணைத்தலைப்புகள்')
                  : `${subjects.find(s => s.slug === selectedSubject)?.name_en || 'Subject'} Subtopics`}
              </span>
              <span className="text-[11px] text-slate-400">{topics.length} topics</span>
            </div>
            <div className="max-h-72 overflow-y-auto space-y-1 pr-0.5">
              {topics.map((t) => {
                const isActiveTopic = t.topic_slug === selectedTopic;
                return (
                  <button
                    key={t.topic_slug}
                    type="button"
                    onClick={() => {
                      onSelectTopic(t.topic_slug);
                      setSubtopicMenuOpen(false);
                    }}
                    className={`w-full text-left px-3 py-2 rounded-xl transition-all flex items-start justify-between gap-2 cursor-pointer ${
                      isActiveTopic
                        ? 'bg-[#ecfdf5] text-emerald-950 border border-emerald-300 font-semibold'
                        : 'hover:bg-slate-50 text-slate-700 font-normal'
                    }`}
                  >
                    <div className="min-w-0">
                      <p className="truncate leading-snug">
                        {langMode === 'ta' ? t.title_ta : t.title_en}
                      </p>
                      <p className="text-[11px] text-slate-400 truncate mt-0.5">
                        {langMode === 'ta' ? t.chapter_title_ta : t.chapter_title_en}
                      </p>
                    </div>
                    {isActiveTopic && <CheckCircle2 className="w-4 h-4 text-emerald-600 shrink-0 mt-0.5" />}
                  </button>
                );
              })}
            </div>
          </div>
        )}
      </div>
    </div>
  );
};
