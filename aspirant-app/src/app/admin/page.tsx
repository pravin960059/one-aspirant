'use client';

import React, { useState, useEffect } from 'react';
import Link from 'next/link';
import {
  Shield,
  BookOpen,
  Users,
  Database,
  CheckCircle2,
  Lock,
  ArrowRight,
  FileText,
  Activity,
  Layers,
  Sparkles,
  Flag,
  UploadCloud,
  FileQuestion,
  TrendingUp,
  AlertCircle
} from 'lucide-react';
import { dbAdapter } from '@/lib/db-adapter';
import { Subject, SyllabusTopic, Question, QuestionReport } from '@/types';
import { AdminNav } from '@/components/AdminNav';

export default function AdminDashboardPage() {
  const [subjects, setSubjects] = useState<Subject[]>([]);
  const [questions, setQuestions] = useState<Question[]>([]);
  const [reports, setReports] = useState<QuestionReport[]>([]);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    async function loadAdminData() {
      const [subjs, allQs, reps] = await Promise.all([
        dbAdapter.getSubjects(),
        dbAdapter.getQuestions(),
        dbAdapter.getReports()
      ]);
      setSubjects(subjs);
      setQuestions(allQs);
      setReports(reps);
      setLoading(false);
    }
    loadAdminData();
  }, []);

  // Compute metrics
  const totalQuestions = questions.length;
  const easyCount = questions.filter(q => q.difficulty_tier === 'easy').length;
  const normalCount = questions.filter(q => q.difficulty_tier === 'normal').length;
  const mediumCount = questions.filter(q => q.difficulty_tier === 'medium').length;
  const hardCount = questions.filter(q => q.difficulty_tier === 'hard').length;
  const diagramsCount = questions.filter(q => q.has_diagram).length;
  const pendingReports = reports.filter(r => r.status === 'pending');

  return (
    <div className="min-h-screen bg-[#f3f6f4] text-slate-900 flex flex-col font-sans">
      <AdminNav />

      {/* Main Admin Content */}
      <main className="flex-1 max-w-[1440px] w-full mx-auto p-4 md:p-6 space-y-6">
        {/* Row 1: Key Performance & System Telemetry Cards */}
        <div className="grid grid-cols-2 md:grid-cols-4 gap-4">
          {/* Card 1: Total Questions & Tier Summary */}
          <div className="bg-white p-5 rounded-2xl border border-slate-200 shadow-xs flex flex-col justify-between">
            <div>
              <div className="flex items-center justify-between text-slate-400">
                <span className="text-[10px] font-black uppercase tracking-wider">Total Questions</span>
                <Database className="w-4 h-4 text-emerald-600" />
              </div>
              <p className="text-2xl font-black text-slate-900 mt-1">{totalQuestions} Reconciled</p>
            </div>
            <div className="mt-3 pt-3 border-t border-slate-100 flex items-center justify-between text-[11px] font-bold">
              <span className="text-emerald-700 bg-emerald-50 px-2 py-0.5 rounded-md">
                {easyCount + normalCount} Easy/Norm
              </span>
              <span className="text-amber-700 bg-amber-50 px-2 py-0.5 rounded-md">
                {mediumCount + hardCount} Med/Hard
              </span>
            </div>
          </div>

          {/* Card 2: Active Aspirants */}
          <div className="bg-white p-5 rounded-2xl border border-slate-200 shadow-xs flex flex-col justify-between">
            <div>
              <div className="flex items-center justify-between text-slate-400">
                <span className="text-[10px] font-black uppercase tracking-wider">Active Aspirants</span>
                <Users className="w-4 h-4 text-blue-600" />
              </div>
              <p className="text-2xl font-black text-slate-900 mt-1">1,482 Today</p>
            </div>
            <div className="mt-3 pt-3 border-t border-slate-100 flex items-center justify-between text-[11px] font-semibold text-slate-500">
              <span>Total: 12,480 enrolled</span>
              <span className="text-emerald-600 font-bold">+18.4% WoW</span>
            </div>
          </div>

          {/* Card 3: Pro Subscriptions */}
          <div className="bg-white p-5 rounded-2xl border border-slate-200 shadow-xs flex flex-col justify-between">
            <div>
              <div className="flex items-center justify-between text-slate-400">
                <span className="text-[10px] font-black uppercase tracking-wider">Pro Pass Subscriptions</span>
                <TrendingUp className="w-4 h-4 text-amber-500" />
              </div>
              <p className="text-2xl font-black text-slate-900 mt-1">418 Active</p>
            </div>
            <div className="mt-3 pt-3 border-t border-slate-100 flex items-center justify-between text-[11px] font-bold text-amber-900">
              <span className="bg-amber-50 px-2 py-0.5 rounded-md">₹41,382 / month</span>
              <span className="text-slate-500 font-normal">₹99/mo UPI</span>
            </div>
          </div>

          {/* Card 4: Unresolved Error Reports */}
          <Link
            href="/admin/reports"
            className={`p-5 rounded-2xl border shadow-xs flex flex-col justify-between transition-all hover:scale-[1.02] ${
              pendingReports.length > 0
                ? 'bg-rose-50/70 border-rose-300'
                : 'bg-white border-slate-200'
            }`}
          >
            <div>
              <div className="flex items-center justify-between text-slate-400">
                <span className="text-[10px] font-black uppercase tracking-wider">Student Mistake Reports</span>
                <Flag className="w-4 h-4 text-rose-600" />
              </div>
              <p className="text-2xl font-black text-rose-600 mt-1">
                {pendingReports.length} Unresolved
              </p>
            </div>
            <div className="mt-3 pt-3 border-t border-rose-200 flex items-center justify-between text-[11px] font-bold text-rose-700">
              <span>{reports.length} total submitted</span>
              <span className="flex items-center gap-1">Review Queue <ArrowRight className="w-3 h-3" /></span>
            </div>
          </Link>
        </div>

        {/* Row 2: Difficulty Tier Matrix & Quick Operations */}
        <div className="grid grid-cols-1 lg:grid-cols-12 gap-6">
          {/* Left Column: Difficulty & Test Hub Level Breakdown (6 cols) */}
          <div className="lg:col-span-6 bg-white p-6 rounded-2xl border border-slate-200 shadow-xs space-y-4">
            <div className="flex items-center justify-between pb-3 border-b border-slate-100">
              <div>
                <h3 className="font-black text-slate-900 text-sm flex items-center gap-2">
                  <Activity className="w-4 h-4 text-emerald-600" />
                  Question Difficulty & Level Distribution
                </h3>
                <p className="text-[11px] text-slate-500">
                  Balanced across PYQs (Level 1), Samacheer checks (Level 2), and Assertion-Reason (Level 3)
                </p>
              </div>
              <Link
                href="/admin/questions"
                className="text-xs font-bold text-emerald-700 hover:text-emerald-800 flex items-center gap-1"
              >
                <span>View All</span>
                <ArrowRight className="w-3.5 h-3.5" />
              </Link>
            </div>

            {/* Visual Progress Bars */}
            <div className="space-y-3 text-xs">
              <div>
                <div className="flex justify-between font-bold mb-1">
                  <span className="text-emerald-700">Easy (Level 1 • Direct PYQs)</span>
                  <span>{easyCount} Qs ({totalQuestions ? Math.round((easyCount / totalQuestions) * 100) : 0}%)</span>
                </div>
                <div className="h-2 w-full bg-slate-100 rounded-full overflow-hidden">
                  <div
                    className="h-full bg-emerald-500 rounded-full"
                    style={{ width: `${totalQuestions ? (easyCount / totalQuestions) * 100 : 0}%` }}
                  />
                </div>
              </div>

              <div>
                <div className="flex justify-between font-bold mb-1">
                  <span className="text-blue-700">Normal (Samacheer Standard Facts)</span>
                  <span>{normalCount} Qs ({totalQuestions ? Math.round((normalCount / totalQuestions) * 100) : 0}%)</span>
                </div>
                <div className="h-2 w-full bg-slate-100 rounded-full overflow-hidden">
                  <div
                    className="h-full bg-blue-500 rounded-full"
                    style={{ width: `${totalQuestions ? (normalCount / totalQuestions) * 100 : 0}%` }}
                  />
                </div>
              </div>

              <div>
                <div className="flex justify-between font-bold mb-1">
                  <span className="text-amber-700">Medium (Multi-Statement & Chronological)</span>
                  <span>{mediumCount} Qs ({totalQuestions ? Math.round((mediumCount / totalQuestions) * 100) : 0}%)</span>
                </div>
                <div className="h-2 w-full bg-slate-100 rounded-full overflow-hidden">
                  <div
                    className="h-full bg-amber-500 rounded-full"
                    style={{ width: `${totalQuestions ? (mediumCount / totalQuestions) * 100 : 0}%` }}
                  />
                </div>
              </div>

              <div>
                <div className="flex justify-between font-bold mb-1">
                  <span className="text-rose-700">Hard (Level 3 • Deep Distractor Traps)</span>
                  <span>{hardCount} Qs ({totalQuestions ? Math.round((hardCount / totalQuestions) * 100) : 0}%)</span>
                </div>
                <div className="h-2 w-full bg-slate-100 rounded-full overflow-hidden">
                  <div
                    className="h-full bg-rose-500 rounded-full"
                    style={{ width: `${totalQuestions ? (hardCount / totalQuestions) * 100 : 0}%` }}
                  />
                </div>
              </div>
            </div>

            {/* Diagrams Metric Banner */}
            <div className="p-3 bg-indigo-50 border border-indigo-200 rounded-xl flex items-center justify-between text-xs text-indigo-950 font-bold">
              <span>Geometry & Science Diagrams Linked</span>
              <span className="bg-indigo-600 text-white px-2 py-0.5 rounded-full text-[11px]">
                {diagramsCount} Diagrams Cached
              </span>
            </div>
          </div>

          {/* Right Column: Quick Administration Hub (6 cols) */}
          <div className="lg:col-span-6 space-y-4">
            <div className="grid grid-cols-2 gap-4">
              <Link
                href="/admin/questions"
                className="bg-white p-5 rounded-2xl border border-slate-200 shadow-xs hover:border-emerald-500 transition-all group block"
              >
                <div className="w-9 h-9 rounded-xl bg-emerald-100 text-emerald-800 flex items-center justify-center group-hover:scale-110 transition-transform mb-3">
                  <FileQuestion className="w-5 h-5" />
                </div>
                <h4 className="font-black text-slate-900 text-sm group-hover:text-emerald-700 transition-colors">
                  Question Studio
                </h4>
                <p className="text-xs text-slate-500 mt-1">
                  Search, filter, and edit LaTeX formulas and diagrams with live KaTeX preview.
                </p>
              </Link>

              <Link
                href="/admin/topics"
                className="bg-white p-5 rounded-2xl border border-slate-200 shadow-xs hover:border-emerald-500 transition-all group block"
              >
                <div className="w-9 h-9 rounded-xl bg-indigo-100 text-indigo-800 flex items-center justify-center group-hover:scale-110 transition-transform mb-3">
                  <BookOpen className="w-5 h-5" />
                </div>
                <h4 className="font-black text-slate-900 text-sm group-hover:text-indigo-700 transition-colors">
                  5-Pillar CMS
                </h4>
                <p className="text-xs text-slate-500 mt-1">
                  Manage syllabus notes, Samacheer box facts, and shortcut cheat sheets.
                </p>
              </Link>

              <Link
                href="/admin/import"
                className="bg-white p-5 rounded-2xl border border-slate-200 shadow-xs hover:border-emerald-500 transition-all group block"
              >
                <div className="w-9 h-9 rounded-xl bg-amber-100 text-amber-800 flex items-center justify-center group-hover:scale-110 transition-transform mb-3">
                  <UploadCloud className="w-5 h-5" />
                </div>
                <h4 className="font-black text-slate-900 text-sm group-hover:text-amber-700 transition-colors">
                  Bulk Importer
                </h4>
                <p className="text-xs text-slate-500 mt-1">
                  Drag-and-drop JSON questions or import official 2022/2024 exam batches.
                </p>
              </Link>

              <Link
                href="/admin/reports"
                className="bg-white p-5 rounded-2xl border border-slate-200 shadow-xs hover:border-rose-500 transition-all group block"
              >
                <div className="w-9 h-9 rounded-xl bg-rose-100 text-rose-800 flex items-center justify-center group-hover:scale-110 transition-transform mb-3">
                  <Flag className="w-5 h-5" />
                </div>
                <h4 className="font-black text-slate-900 text-sm group-hover:text-rose-700 transition-colors">
                  Review Reports ({pendingReports.length})
                </h4>
                <p className="text-xs text-slate-500 mt-1">
                  Review student error flags and fix questions with 1-click studio links.
                </p>
              </Link>
            </div>

            {/* Timed Mock Simulator Shortcut */}
            <div className="p-4 bg-slate-900 text-white rounded-2xl border border-slate-800 flex items-center justify-between">
              <div>
                <h4 className="text-xs font-black text-amber-400 uppercase tracking-wider">
                  Mock Simulator Engine
                </h4>
                <p className="text-xs text-slate-300 mt-0.5">
                  Launch the 200-Question 3-Hour OMR Simulator to preview student experience.
                </p>
              </div>
              <Link
                href="/mock-exams"
                className="px-3.5 py-2 rounded-xl bg-amber-400 hover:bg-amber-300 text-slate-950 font-black text-xs transition-colors shrink-0"
              >
                Open Simulator
              </Link>
            </div>
          </div>
        </div>

        {/* Row 3: Official Audited Papers & Syllabus Matrix */}
        <div className="bg-white p-6 rounded-2xl border border-slate-200 shadow-xs space-y-4">
          <div className="flex items-center justify-between pb-3 border-b border-slate-100">
            <h3 className="font-black text-slate-900 text-sm flex items-center gap-2">
              <Database className="w-4 h-4 text-emerald-600" />
              Audited Official TNPSC Papers & Mock Inventory
            </h3>
            <span className="text-xs font-bold text-slate-400">7 Official Papers Configured</span>
          </div>

          <div className="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-4 gap-3 text-xs">
            {[
              { code: 'TNPSC_G4_2024', name: 'Group 4 (2024)', qCount: 200, status: '100% Active in DB', badge: 'bg-emerald-100 text-emerald-800' },
              { code: 'TNPSC_G4_2022', name: 'Group 4 (2022)', qCount: 200, status: '100% Active in DB', badge: 'bg-emerald-100 text-emerald-800' },
              { code: 'TNPSC_G2_2024', name: 'Group 2 (2024)', qCount: 200, status: 'Extracted in Classified', badge: 'bg-indigo-100 text-indigo-800' },
              { code: 'TNPSC_G2_2022', name: 'Group 2 (2022)', qCount: 100, status: 'Extracted in Classified', badge: 'bg-indigo-100 text-indigo-800' },
              { code: 'TNPSC_G1_2024', name: 'Group 1 (2024)', qCount: 200, status: 'Extracted in Classified', badge: 'bg-indigo-100 text-indigo-800' },
              { code: 'TNPSC_G1_2022', name: 'Group 1 (2022)', qCount: 30, status: 'Extracted in Classified', badge: 'bg-indigo-100 text-indigo-800' },
              { code: 'SAMACHEER_BB', name: 'Samacheer Kalvi Check', qCount: 16, status: 'Book-Back Sourced', badge: 'bg-amber-100 text-amber-800' },
              { code: 'SIM_MOCK_SERIES', name: '3-Hour Full Simulator', qCount: 400, status: 'Active Ready', badge: 'bg-emerald-100 text-emerald-800' }
            ].map((p, i) => (
              <div key={i} className="p-3 rounded-xl border border-slate-100 bg-slate-50 flex flex-col justify-between">
                <div>
                  <span className="font-mono text-[10px] text-slate-400 font-bold">{p.code}</span>
                  <p className="font-bold text-slate-900 mt-0.5">{p.name}</p>
                </div>
                <div className="mt-2 pt-2 border-t border-slate-200/60 flex items-center justify-between">
                  <span className="font-semibold text-slate-600">{p.qCount} Qs</span>
                  <span className={`text-[10px] font-bold px-2 py-0.5 rounded-full ${p.badge}`}>
                    {p.status}
                  </span>
                </div>
              </div>
            ))}
          </div>
        </div>
      </main>
    </div>
  );
}
