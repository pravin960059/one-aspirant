'use client';

import React, { useState, useEffect } from 'react';
import Link from 'next/link';
import { useRouter } from 'next/navigation';
import {
  User,
  Mail,
  Phone,
  Target,
  Flame,
  Award,
  Bookmark,
  Calendar,
  Sparkles,
  ArrowLeft,
  CheckCircle2,
  Clock,
  CreditCard,
  Download,
  Trash2,
  Zap,
  BookOpen,
  Pencil,
  X,
  AlertCircle,
  Save,
  Globe,
  MapPin
} from 'lucide-react';
import { AuthService } from '@/lib/auth';
import { dbAdapter } from '@/lib/db-adapter';
import { UserProfile, Question } from '@/types';
import { MathView } from '@/components/MathView';
import { TN_DISTRICTS, validateName, validatePhone, validateDistrict, ClientRateLimiter } from '@/lib/validation';
import { BrandLogo } from '@/components/BrandLogo';
import { MobileBottomNav } from '@/components/navigation/MobileBottomNav';

export default function ProfilePage() {
  const router = useRouter();
  const [mounted, setMounted] = useState(false);
  const [user, setUser] = useState<UserProfile | null>(null);
  const [activeTab, setActiveTab] = useState<'overview' | 'bookmarks' | 'subscription'>('overview');
  const [bookmarkedQuestions, setBookmarkedQuestions] = useState<Question[]>([]);
  const [loading, setLoading] = useState(true);

  // Edit Profile Modal State
  const [isEditModalOpen, setIsEditModalOpen] = useState(false);
  const [editName, setEditName] = useState('');
  const [editPhone, setEditPhone] = useState('');
  const [editDistrict, setEditDistrict] = useState('Chennai');
  const [editTargetExam, setEditTargetExam] = useState('TNPSC Group 4 & VAO');
  const [editDailyGoal, setEditDailyGoal] = useState<number>(50);
  const [editLang, setEditLang] = useState<'en' | 'ta'>('en');
  const [editError, setEditError] = useState('');
  const [editSuccess, setEditSuccess] = useState('');
  const [isSaving, setIsSaving] = useState(false);

  useEffect(() => {
    setMounted(true);
    async function loadProfile() {
      const session = AuthService.getClientSession();
      if (!session || !session.user) {
        router.replace('/login?redirect=/profile&error=auth_required');
        return;
      }
      setUser(session.user);

      // Load bookmarked questions
      const bookmarkIds = await dbAdapter.getUserBookmarks();
      if (bookmarkIds.length > 0) {
        const bqPromises = bookmarkIds.map(id => dbAdapter.getQuestionById(id));
        const resolved = (await Promise.all(bqPromises)).filter((q): q is Question => q !== null);
        setBookmarkedQuestions(resolved);
      } else {
        setBookmarkedQuestions([]);
      }
      setLoading(false);
    }
    loadProfile();
  }, []);

  const openEditModal = () => {
    if (user) {
      setEditName(user.display_name || '');
      setEditPhone(user.phone || '');
      setEditDistrict(user.district || 'Chennai');
      setEditTargetExam(user.target_exam || 'TNPSC Group 4 & VAO');
      setEditDailyGoal(user.daily_goal_questions || 50);
      setEditLang(user.preferred_language || 'en');
      setEditError('');
      setEditSuccess('');
    }
    setIsEditModalOpen(true);
  };

  const handleSaveProfile = async (e: React.FormEvent) => {
    e.preventDefault();
    setEditError('');
    setEditSuccess('');

    // Rate limiting check
    const lock = ClientRateLimiter.checkRateLimit('profile_edit', 10, 60 * 1000);
    if (lock.isLocked) {
      setEditError(`Too many edit attempts. Please wait ${lock.remainingSeconds}s.`);
      return;
    }

    // Name validation
    const nameCheck = validateName(editName);
    if (!nameCheck.valid) {
      setEditError(nameCheck.error || 'Please enter a valid full name.');
      return;
    }

    // Phone validation (optional if already blank, but if provided, must be valid 10-digit Indian phone)
    let formattedPhone = editPhone.trim();
    if (formattedPhone) {
      const phoneCheck = validatePhone(formattedPhone);
      if (!phoneCheck.valid) {
        setEditError(phoneCheck.error || 'Please enter a valid Indian mobile number.');
        return;
      }
      formattedPhone = phoneCheck.formatted || formattedPhone;
    }

    // District validation
    const distCheck = validateDistrict(editDistrict);
    if (!distCheck.valid) {
      setEditError(distCheck.error || 'Please select a valid district.');
      return;
    }

    setIsSaving(true);
    try {
      const updated = await AuthService.updateUserProfile({
        display_name: editName.trim(),
        phone: formattedPhone,
        district: editDistrict,
        target_exam: editTargetExam,
        daily_goal_questions: editDailyGoal,
        preferred_language: editLang
      });

      setUser(updated);
      setEditSuccess('Profile updated successfully!');
      setTimeout(() => {
        setIsEditModalOpen(false);
        setEditSuccess('');
      }, 1000);
    } catch (err: any) {
      setEditError(err.message || 'Failed to update profile. Please try again.');
    } finally {
      setIsSaving(false);
    }
  };

  const handleRemoveBookmark = async (qId: string) => {
    await dbAdapter.toggleBookmark(qId);
    setBookmarkedQuestions(prev => prev.filter(q => q.id !== qId));
  };

  // Deterministic 12-week heatmap array for study streak (avoids prerender hydration mismatch)
  const heatmapDays = Array.from({ length: 84 }, (_, i) => {
    const seed = (i * 37 + 19) % 100;
    const active = seed > 35 || i >= 70;
    const count = active ? (seed % 40) + 10 : 0;
    return { day: i, active, count };
  });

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
            <span className="text-xs sm:text-sm font-extrabold text-slate-900 tracking-tight flex items-center gap-1.5">
              <User className="w-4 h-4 text-emerald-600" />
              <span>Aspirant Profile</span>
            </span>
          </div>

          <div className="flex items-center gap-2">
            <span className={`text-[10px] sm:text-[11px] font-black uppercase px-2 sm:px-2.5 py-0.5 rounded-full ${user?.role === 'student_pro'
                ? 'bg-amber-400 text-slate-950 font-bold'
                : user?.role === 'admin'
                  ? 'bg-rose-600 text-white font-bold'
                  : 'bg-emerald-100 text-emerald-900 border border-emerald-300'
              }`}>
              {user?.role === 'student_pro' ? 'Pro Pass Active' : user?.role === 'admin' ? 'Admin Role' : 'Free Tier'}
            </span>
          </div>
        </div>
      </header>

      {/* Main Canvas */}
      <main className="flex-1 max-w-[1440px] w-full mx-auto px-4 sm:px-6 lg:px-8 py-6 sm:py-8 space-y-6 sm:space-y-8 pb-24 sm:pb-10">
        {/* Profile Hero Card */}
        <div className="bg-white rounded-2xl border border-slate-200 p-6 sm:p-8 shadow-xs flex flex-col md:flex-row items-start md:items-center justify-between gap-6">
          <div className="flex items-center gap-4">
            <div className="w-16 h-16 rounded-2xl bg-gradient-to-br from-emerald-600 to-teal-700 text-white flex items-center justify-center font-black text-2xl shadow-md border-2 border-emerald-400">
              {user?.display_name?.charAt(0) || 'A'}
            </div>
            <div>
              <div className="flex items-center gap-2">
                <h2 className="text-xl font-black text-slate-900 tracking-tight">
                  {user?.display_name || 'கவிதா சுந்தரம்'}
                </h2>
                <span className="text-xs font-bold px-2 py-0.5 rounded-full bg-emerald-50 text-emerald-800 border border-emerald-200">
                  {user?.target_exam || 'TNPSC Group 4'}
                </span>
                <button
                  onClick={openEditModal}
                  className="p-1 rounded-lg hover:bg-slate-100 text-slate-500 hover:text-emerald-700 transition-colors ml-1"
                  title="Edit Profile"
                  aria-label="Edit Profile"
                >
                  <Pencil className="w-4 h-4" />
                </button>
              </div>
              <p className="text-xs text-slate-500 mt-1 flex flex-wrap items-center gap-3">
                <span className="flex items-center gap-1"><Mail className="w-3.5 h-3.5" /> {user?.email}</span>
                {user?.phone && <span className="flex items-center gap-1"><Phone className="w-3.5 h-3.5" /> {user?.phone}</span>}
                <span className="flex items-center gap-1"><Target className="w-3.5 h-3.5" /> {user?.district || 'Chennai'} District</span>
              </p>
            </div>
          </div>

          <div className="flex items-center gap-3 w-full md:w-auto">
            <button
              onClick={openEditModal}
              className="flex-1 md:flex-none px-4 py-2 rounded-xl bg-white border border-slate-300 text-slate-700 hover:border-emerald-600 hover:text-emerald-700 text-xs font-bold flex items-center justify-center gap-1.5 transition-all shadow-xs"
            >
              <Pencil className="w-3.5 h-3.5" />
              <span>Edit Profile</span>
            </button>
          </div>

          {/* Quick Metrics */}
          <div className="flex items-center gap-3 self-stretch md:self-auto justify-around bg-slate-50 p-3.5 rounded-xl border border-slate-200">
            <div className="text-center px-3">
              <span className="text-[10px] font-black uppercase text-slate-400">Daily Streak</span>
              <p className="text-lg font-black text-amber-600 flex items-center justify-center gap-1">
                <Flame className="w-4 h-4 fill-amber-500 text-amber-500" />
                {user?.current_streak_days || 14} Days
              </p>
            </div>
            <div className="h-8 w-px bg-slate-200" />
            <div className="text-center px-3">
              <span className="text-[10px] font-black uppercase text-slate-400">Solved Qs</span>
              <p className="text-lg font-black text-slate-900">{user?.questions_solved_count || 38}</p>
            </div>
            <div className="h-8 w-px bg-slate-200" />
            <div className="text-center px-3">
              <span className="text-[10px] font-black uppercase text-slate-400">Accuracy</span>
              <p className="text-lg font-black text-emerald-700">{user?.accuracy_percentage || 84.2}%</p>
            </div>
          </div>
        </div>

        {/* Tab Navigation */}
        <div className="flex border-b border-slate-200 gap-2">
          {[
            { id: 'overview', labelTa: 'கற்றல் நிலவரம் (Overview & Heatmap)', labelEn: 'Overview' },
            { id: 'bookmarks', labelTa: 'சேமித்த வினாக்கள் & குறிப்புகள் (Bookmarks)', labelEn: `Bookmarks (${bookmarkedQuestions.length})` },
            { id: 'subscription', labelTa: 'சந்தா & ரசீதுகள் (Subscription & Invoices)', labelEn: 'Subscription' }
          ].map(tab => (
            <button
              key={tab.id}
              onClick={() => setActiveTab(tab.id as any)}
              className={`px-4 py-2.5 text-xs font-bold border-b-2 transition-all ${activeTab === tab.id
                  ? 'border-[#0b2a20] text-[#0b2a20] bg-white rounded-t-xl'
                  : 'border-transparent text-slate-500 hover:text-slate-800'
                }`}
            >
              {tab.labelTa}
            </button>
          ))}
        </div>

        {/* TAB 1: OVERVIEW & STUDY STREAK HEATMAP */}
        {activeTab === 'overview' && (
          <div className="space-y-6">
            {/* Heatmap Card */}
            <div className="bg-white p-6 rounded-2xl border border-slate-200 shadow-xs space-y-4">
              <div className="flex items-center justify-between">
                <div>
                  <h3 className="font-black text-slate-900 text-sm flex items-center gap-1.5">
                    <Calendar className="w-4 h-4 text-emerald-700" />
                    12-Week Daily Study Heatmap (பயிற்சி நாள்காட்டி)
                  </h3>
                  <p className="text-xs text-slate-500">
                    Consistent daily practice beats last-minute cramming.
                  </p>
                </div>
                <span className="text-xs font-bold text-emerald-700 bg-emerald-50 px-2 py-0.5 rounded-full border border-emerald-200">
                  Daily Goal: {user?.daily_goal_questions || 50} Qs/day
                </span>
              </div>

              {/* Grid of 84 days */}
              <div className="p-4 bg-slate-50 rounded-xl border border-slate-200/80">
                <div className="grid grid-flow-col grid-rows-7 gap-1.5 overflow-x-auto pb-1">
                  {heatmapDays.map((d) => (
                    <div
                      key={d.day}
                      title={`Day ${d.day + 1}: ${d.count} questions solved`}
                      className={`w-3.5 h-3.5 rounded-xs transition-transform hover:scale-125 cursor-pointer ${d.count > 30
                          ? 'bg-emerald-600'
                          : d.count > 15
                            ? 'bg-emerald-400'
                            : d.count > 0
                              ? 'bg-emerald-200'
                              : 'bg-slate-200'
                        }`}
                    />
                  ))}
                </div>
                <div className="flex items-center justify-end gap-1.5 text-[10px] text-slate-400 mt-3">
                  <span>Less</span>
                  <span className="w-2.5 h-2.5 rounded-xs bg-slate-200" />
                  <span className="w-2.5 h-2.5 rounded-xs bg-emerald-200" />
                  <span className="w-2.5 h-2.5 rounded-xs bg-emerald-400" />
                  <span className="w-2.5 h-2.5 rounded-xs bg-emerald-600" />
                  <span>More (40+ Qs)</span>
                </div>
              </div>
            </div>

            {/* Target Countdown Card */}
            <div className="bg-gradient-to-br from-[#ecfdf5] via-emerald-50/60 to-white text-slate-900 p-6 rounded-2xl shadow-xs border border-emerald-200/90 flex items-center justify-between">
              <div>
                <span className="text-[10px] uppercase font-black tracking-wider bg-emerald-600 text-white px-2 py-0.5 rounded-full">
                  Upcoming TNPSC Exam Cycle
                </span>
                <h3 className="text-xl font-bold mt-2 text-slate-900">TNPSC Group 4 Prelims (2026)</h3>
                <p className="text-xs text-slate-600 mt-1">
                  Target: 175+ / 200 Marks (State Merit Rank List)
                </p>
              </div>
              <div className="text-right">
                <p className="text-3xl font-black text-amber-600">114 Days</p>
                <p className="text-xs text-slate-500">Remaining to Prepare</p>
              </div>
            </div>
          </div>
        )}

        {/* TAB 2: BOOKMARKED QUESTIONS & REVISION NOTEBOOK */}
        {activeTab === 'bookmarks' && (
          <div className="space-y-4">
            {bookmarkedQuestions.length > 0 ? (
              bookmarkedQuestions.map((q) => (
                <div key={q.id} className="bg-white p-5 rounded-2xl border border-slate-200 shadow-xs space-y-3">
                  <div className="flex items-center justify-between pb-2 border-b border-slate-100">
                    <span className="text-xs font-bold text-slate-700">
                      {q.exam_name} • Q #{q.question_number} • {q.topic_slug}
                    </span>
                    <button
                      onClick={() => handleRemoveBookmark(q.id)}
                      className="p-1 rounded text-rose-500 hover:bg-rose-50 transition-colors"
                      title="Remove Bookmark"
                    >
                      <Trash2 className="w-4 h-4" />
                    </button>
                  </div>

                  <p className="font-bold text-slate-900 text-sm leading-relaxed">
                    <MathView content={q.question_stem_ta} />
                  </p>
                  <p className="text-xs text-slate-600">
                    <MathView content={q.question_stem_en} />
                  </p>

                  <div className="p-3 bg-emerald-50 rounded-xl border border-emerald-200 text-xs text-emerald-950">
                    <span className="font-bold">சரியான விடை: {q.correct_answer}</span>
                    <p className="text-[11px] text-emerald-800 mt-1 leading-relaxed">
                      {q.shortcut_explanation_ta || q.step_by_step_explanation_ta}
                    </p>
                  </div>
                </div>
              ))
            ) : (
              <div className="bg-white p-8 rounded-2xl border border-slate-200 text-center text-slate-500 text-xs">
                சேமித்த வினாக்கள் ஏதுமில்லை (No bookmarked questions yet).
              </div>
            )}
          </div>
        )}

        {/* TAB 3: SUBSCRIPTION SETTINGS & INVOICES */}
        {activeTab === 'subscription' && (
          <div className="bg-white p-6 rounded-2xl border border-slate-200 shadow-xs space-y-6">
            <div className="flex items-center justify-between pb-4 border-b border-slate-100">
              <div>
                <h3 className="font-black text-slate-900 text-base">Current Subscription Plan</h3>
                <p className="text-xs text-slate-500">Manage your billing and tier access</p>
              </div>
              <span className={`text-xs font-black uppercase px-3 py-1 rounded-full ${user?.role === 'student_pro'
                  ? 'bg-amber-100 text-amber-900 border border-amber-300'
                  : 'bg-slate-100 text-slate-700'
                }`}>
                {user?.role === 'student_pro' ? 'Pro Pass Active' : 'Free Tier'}
              </span>
            </div>

            {/* Plan Card */}
            <div className="p-4 rounded-xl border-2 border-emerald-500 bg-emerald-50/50 flex flex-col sm:flex-row sm:items-center justify-between gap-4">
              <div>
                <h4 className="font-black text-slate-900 text-base">Aspirant Monthly Pro Pass</h4>
                <p className="text-xs text-slate-600 mt-0.5">
                  ₹99 / month • Next billing: 01 March 2026 via UPI
                </p>
                <div className="flex items-center gap-1.5 text-xs text-emerald-800 font-bold mt-2">
                  <CheckCircle2 className="w-4 h-4 text-emerald-600" />
                  <span>Single-device session active on current browser.</span>
                </div>
              </div>
              <button
                // P0: role switching is a dev-only tool; in production this
                // button is inert until Razorpay payments are implemented.
                onClick={() => {
                  if (process.env.NODE_ENV !== 'production') {
                    AuthService.switchDevRole(user?.role === 'student_pro' ? 'student_free' : 'student_pro');
                  }
                }}
                disabled={process.env.NODE_ENV === 'production' && user?.role !== 'student_pro'}
                className="px-4 py-2 rounded-xl bg-slate-900 text-white text-xs font-bold hover:bg-slate-800 transition-all shadow-xs shrink-0 disabled:opacity-60 disabled:cursor-not-allowed"
              >
                {user?.role === 'student_pro'
                  ? 'Pro Pass Active'
                  : process.env.NODE_ENV === 'production'
                    ? 'Pro Pass — Activating Soon'
                    : 'Upgrade to Pro (₹99)'}
              </button>
            </div>

            {/* Invoices List */}
            <div className="space-y-3 pt-2">
              <h4 className="text-xs font-black uppercase tracking-wider text-slate-400">
                Payment & Invoice History
              </h4>
              <div className="space-y-2 text-xs">
                {[
                  { id: 'INV-2026-001', date: '01 Jan 2026', amount: '₹99.00', method: 'UPI (GPay)', status: 'Paid' },
                  { id: 'INV-2025-012', date: '01 Dec 2025', amount: '₹99.00', method: 'UPI (PhonePe)', status: 'Paid' }
                ].map((inv) => (
                  <div key={inv.id} className="p-3 rounded-xl border border-slate-100 bg-slate-50 flex items-center justify-between">
                    <div className="flex items-center gap-3">
                      <CreditCard className="w-4 h-4 text-slate-400" />
                      <div>
                        <p className="font-bold text-slate-900">{inv.id}</p>
                        <p className="text-[10px] text-slate-500">{inv.date} • {inv.method}</p>
                      </div>
                    </div>
                    <div className="flex items-center gap-3">
                      <span className="font-black text-slate-900">{inv.amount}</span>
                      <span className="text-[10px] font-bold text-emerald-700 bg-emerald-100 px-2 py-0.5 rounded-full">
                        {inv.status}
                      </span>
                      <button className="p-1 text-slate-400 hover:text-slate-800">
                        <Download className="w-4 h-4" />
                      </button>
                    </div>
                  </div>
                ))}
              </div>
            </div>
          </div>
        )}

        {/* EDIT PROFILE MODAL */}
        {isEditModalOpen && (
          <div className="fixed inset-0 z-50 flex items-center justify-center p-4 bg-slate-950/60 backdrop-blur-xs animate-in fade-in duration-200">
            <div
              className="bg-white rounded-2xl max-w-lg w-full border border-slate-200 shadow-2xl overflow-hidden flex flex-col max-h-[90vh]"
              role="dialog"
              aria-modal="true"
              aria-labelledby="edit-profile-title"
            >
              {/* Modal Header */}
              <div className="px-6 py-4 bg-[#ecfdf5] text-slate-900 flex items-center justify-between border-b border-emerald-200">
                <div className="flex items-center gap-2">
                  <Pencil className="w-4 h-4 text-emerald-600" />
                  <h3 id="edit-profile-title" className="font-black text-sm tracking-tight text-slate-900">
                    Edit Aspirant Profile
                  </h3>
                </div>
                <button
                  onClick={() => setIsEditModalOpen(false)}
                  className="p-1.5 rounded-lg text-emerald-800 hover:text-emerald-950 hover:bg-emerald-100 transition-colors"
                  aria-label="Close dialog"
                >
                  <X className="w-4 h-4" />
                </button>
              </div>

              {/* Modal Form */}
              <form onSubmit={handleSaveProfile} className="p-6 overflow-y-auto space-y-4">
                {editError && (
                  <div className="p-3 bg-rose-50 border border-rose-200 rounded-xl text-rose-700 text-xs flex items-center gap-2 font-medium">
                    <AlertCircle className="w-4 h-4 shrink-0 text-rose-600" />
                    <span>{editError}</span>
                  </div>
                )}

                {editSuccess && (
                  <div className="p-3 bg-emerald-50 border border-emerald-200 rounded-xl text-emerald-800 text-xs flex items-center gap-2 font-medium">
                    <CheckCircle2 className="w-4 h-4 shrink-0 text-emerald-600" />
                    <span>{editSuccess}</span>
                  </div>
                )}

                {/* Full Name */}
                <div>
                  <label className="block text-xs font-bold text-slate-700 mb-1">
                    Full Name (முழுப் பெயர்) <span className="text-rose-500">*</span>
                  </label>
                  <div className="relative">
                    <User className="absolute left-3 top-2.5 w-4 h-4 text-slate-400" />
                    <input
                      type="text"
                      value={editName}
                      onChange={(e) => setEditName(e.target.value)}
                      required
                      placeholder="e.g. Kavitha Sundaram"
                      className="w-full pl-9 pr-3 py-2 text-xs rounded-xl border border-slate-300 focus:outline-hidden focus:ring-2 focus:ring-emerald-600 focus:border-transparent font-medium"
                    />
                  </div>
                  <p className="text-[10px] text-slate-400 mt-1">Letters, spaces, initials, and Tamil Unicode allowed (2-70 chars).</p>
                </div>

                {/* Email (Read Only) */}
                <div>
                  <label className="block text-xs font-bold text-slate-700 mb-1">
                    Email Address
                  </label>
                  <div className="relative">
                    <Mail className="absolute left-3 top-2.5 w-4 h-4 text-slate-400" />
                    <input
                      type="email"
                      value={user?.email || ''}
                      disabled
                      className="w-full pl-9 pr-3 py-2 text-xs rounded-xl border border-slate-200 bg-slate-100 text-slate-500 cursor-not-allowed font-medium"
                    />
                  </div>
                  <p className="text-[10px] text-slate-400 mt-1">Primary account email is verified and cannot be edited directly.</p>
                </div>

                {/* Mobile Phone */}
                <div>
                  <label className="block text-xs font-bold text-slate-700 mb-1">
                    Mobile Phone Number (கைபேசி எண்)
                  </label>
                  <div className="relative">
                    <Phone className="absolute left-3 top-2.5 w-4 h-4 text-slate-400" />
                    <input
                      type="tel"
                      value={editPhone}
                      onChange={(e) => setEditPhone(e.target.value)}
                      placeholder="e.g. 98401 23456"
                      className="w-full pl-9 pr-3 py-2 text-xs rounded-xl border border-slate-300 focus:outline-hidden focus:ring-2 focus:ring-emerald-600 focus:border-transparent font-medium"
                    />
                  </div>
                  <p className="text-[10px] text-slate-400 mt-1">10-digit Indian mobile number for OTP login & daily study alerts.</p>
                </div>

                {/* District & Target Exam */}
                <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
                  <div>
                    <label className="block text-xs font-bold text-slate-700 mb-1">
                      District (மாவட்டம்) <span className="text-rose-500">*</span>
                    </label>
                    <div className="relative">
                      <MapPin className="absolute left-3 top-2.5 w-4 h-4 text-slate-400" />
                      <select
                        value={editDistrict}
                        onChange={(e) => setEditDistrict(e.target.value)}
                        className="w-full pl-9 pr-3 py-2 text-xs rounded-xl border border-slate-300 focus:outline-hidden focus:ring-2 focus:ring-emerald-600 focus:border-transparent font-medium bg-white"
                      >
                        {TN_DISTRICTS.map((d) => (
                          <option key={d} value={d}>
                            {d}
                          </option>
                        ))}
                      </select>
                    </div>
                  </div>

                  <div>
                    <label className="block text-xs font-bold text-slate-700 mb-1">
                      Target Exam <span className="text-rose-500">*</span>
                    </label>
                    <div className="relative">
                      <Target className="absolute left-3 top-2.5 w-4 h-4 text-slate-400" />
                      <select
                        value={editTargetExam}
                        onChange={(e) => setEditTargetExam(e.target.value)}
                        className="w-full pl-9 pr-3 py-2 text-xs rounded-xl border border-slate-300 focus:outline-hidden focus:ring-2 focus:ring-emerald-600 focus:border-transparent font-medium bg-white"
                      >
                        <option value="TNPSC Group 4 & VAO">TNPSC Group 4 & VAO</option>
                        <option value="TNPSC Group 2 / 2A">TNPSC Group 2 / 2A</option>
                        <option value="TNPSC Group 1">TNPSC Group 1</option>
                        <option value="Technical Services">Technical Services</option>
                      </select>
                    </div>
                  </div>
                </div>

                {/* Daily Goal & Preferred Language */}
                <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
                  <div>
                    <label className="block text-xs font-bold text-slate-700 mb-1">
                      Daily Practice Goal
                    </label>
                    <div className="relative">
                      <Zap className="absolute left-3 top-2.5 w-4 h-4 text-slate-400" />
                      <select
                        value={editDailyGoal}
                        onChange={(e) => setEditDailyGoal(Number(e.target.value))}
                        className="w-full pl-9 pr-3 py-2 text-xs rounded-xl border border-slate-300 focus:outline-hidden focus:ring-2 focus:ring-emerald-600 focus:border-transparent font-medium bg-white"
                      >
                        <option value={25}>25 Questions / day (Light)</option>
                        <option value={50}>50 Questions / day (Recommended)</option>
                        <option value={75}>75 Questions / day (Intensive)</option>
                        <option value={100}>100 Questions / day (Full Mastery)</option>
                      </select>
                    </div>
                  </div>

                  <div>
                    <label className="block text-xs font-bold text-slate-700 mb-1">
                      Preferred Interface Language
                    </label>
                    <div className="relative">
                      <Globe className="absolute left-3 top-2.5 w-4 h-4 text-slate-400" />
                      <select
                        value={editLang}
                        onChange={(e) => setEditLang(e.target.value as 'en' | 'ta')}
                        className="w-full pl-9 pr-3 py-2 text-xs rounded-xl border border-slate-300 focus:outline-hidden focus:ring-2 focus:ring-emerald-600 focus:border-transparent font-medium bg-white"
                      >
                        <option value="en">English (Default)</option>
                        <option value="ta">தமிழ் (Tamil)</option>
                      </select>
                    </div>
                  </div>
                </div>

                {/* Actions */}
                <div className="pt-4 flex items-center justify-end gap-2 border-t border-slate-100">
                  <button
                    type="button"
                    onClick={() => setIsEditModalOpen(false)}
                    className="px-4 py-2 text-xs font-bold text-slate-600 hover:text-slate-900 rounded-xl hover:bg-slate-100 transition-colors"
                  >
                    Cancel
                  </button>
                  <button
                    type="submit"
                    disabled={isSaving}
                    className="px-5 py-2 text-xs font-bold text-white bg-emerald-700 hover:bg-emerald-800 rounded-xl transition-all shadow-xs flex items-center gap-1.5 disabled:opacity-50"
                  >
                    <Save className="w-3.5 h-3.5" />
                    <span>{isSaving ? 'Saving...' : 'Save Profile'}</span>
                  </button>
                </div>
              </form>
            </div>
          </div>
        )}
      </main>

      {/* Mobile Bottom Navigation */}
      <MobileBottomNav />
    </div>
  );
}
