'use client';

import React, { useState, useEffect, useMemo } from 'react';
import Link from 'next/link';
import {
  FileQuestion,
  Search,
  Filter,
  Image as ImageIcon,
  CheckCircle2,
  AlertTriangle,
  ChevronLeft,
  ChevronRight,
  Edit3,
  ExternalLink,
  ShieldCheck,
  RefreshCw
} from 'lucide-react';
import { dbAdapter } from '@/lib/db-adapter';
import { Subject, SyllabusTopic, Question, DifficultyTier } from '@/types';
import { AdminNav } from '@/components/AdminNav';

export default function AdminQuestionsDirectoryPage() {
  const [questions, setQuestions] = useState<Question[]>([]);
  const [subjects, setSubjects] = useState<Subject[]>([]);
  const [topics, setTopics] = useState<SyllabusTopic[]>([]);
  const [loading, setLoading] = useState(true);

  // Filters
  const [selectedSubject, setSelectedSubject] = useState<string>('all');
  const [selectedExam, setSelectedExam] = useState<string>('all');
  const [selectedDifficulty, setSelectedDifficulty] = useState<string>('all');
  const [selectedLevel, setSelectedLevel] = useState<string>('all');
  const [diagramOnly, setDiagramOnly] = useState<boolean>(false);
  const [needsReviewOnly, setNeedsReviewOnly] = useState<boolean>(false);
  const [searchQuery, setSearchQuery] = useState<string>('');

  // Pagination
  const [currentPage, setCurrentPage] = useState<number>(1);
  const pageSize = 20;

  useEffect(() => {
    async function loadData() {
      setLoading(true);
      const [allQs, subjs] = await Promise.all([
        dbAdapter.getQuestions(),
        dbAdapter.getSubjects()
      ]);
      setQuestions(allQs);
      setSubjects(subjs);
      setLoading(false);
    }
    loadData();
  }, []);

  // Update topics when subject changes
  useEffect(() => {
    async function loadTopics() {
      if (selectedSubject !== 'all') {
        const topList = await dbAdapter.getTopicsBySubject(selectedSubject);
        setTopics(topList);
      } else {
        setTopics([]);
      }
    }
    loadTopics();
  }, [selectedSubject]);

  // Unique exams
  const examOptions = useMemo(() => {
    const set = new Set<string>();
    questions.forEach(q => {
      if (q.exam_name) set.add(q.exam_name);
      else if (q.exam_id) set.add(q.exam_id);
    });
    return Array.from(set);
  }, [questions]);

  // Filtered Questions
  const filteredQuestions = useMemo(() => {
    return questions.filter(q => {
      if (selectedSubject !== 'all' && q.subject_slug !== selectedSubject) return false;
      if (selectedExam !== 'all' && q.exam_name !== selectedExam && q.exam_id !== selectedExam) return false;
      if (selectedDifficulty !== 'all' && q.difficulty_tier !== selectedDifficulty) return false;
      if (selectedLevel !== 'all' && q.test_hub_level.toString() !== selectedLevel) return false;
      if (diagramOnly && !q.has_diagram) return false;
      if (needsReviewOnly && q.is_verified !== false && q.status !== 'needs_review') return false;

      if (searchQuery.trim()) {
        const s = searchQuery.toLowerCase().trim();
        const matchesStemTa = q.question_stem_ta?.toLowerCase().includes(s);
        const matchesStemEn = q.question_stem_en?.toLowerCase().includes(s);
        const matchesQNum = q.question_number.toString() === s;
        const matchesId = q.id.toLowerCase().includes(s);
        if (!matchesStemTa && !matchesStemEn && !matchesQNum && !matchesId) return false;
      }
      return true;
    });
  }, [questions, selectedSubject, selectedExam, selectedDifficulty, selectedLevel, diagramOnly, needsReviewOnly, searchQuery]);

  // Paginated Questions
  const totalPages = Math.ceil(filteredQuestions.length / pageSize) || 1;
  const paginatedQuestions = useMemo(() => {
    const start = (currentPage - 1) * pageSize;
    return filteredQuestions.slice(start, start + pageSize);
  }, [filteredQuestions, currentPage, pageSize]);

  return (
    <div className="min-h-screen bg-[#f3f6f4] text-slate-900 flex flex-col font-sans">
      <AdminNav />

      <main className="flex-1 max-w-[1440px] w-full mx-auto p-4 md:p-6 space-y-4">
        {/* Top Header & Breadcrumbs */}
        <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-3">
          <div>
            <h1 className="text-xl font-black text-slate-900 flex items-center gap-2">
              <FileQuestion className="w-6 h-6 text-emerald-600" />
              HITL Question Directory & LaTeX Studio
            </h1>
            <p className="text-xs text-slate-500 mt-0.5">
              Review, edit, format KaTeX math equations, and verify diagrams for all {questions.length} questions.
            </p>
          </div>
          <div className="flex items-center gap-2">
            <span className="text-xs font-bold px-3 py-1 rounded-full bg-emerald-100 text-emerald-800 border border-emerald-300">
              {filteredQuestions.length} Matches Found
            </span>
            <Link
              href="/admin/import"
              className="text-xs font-bold px-3 py-1.5 rounded-lg bg-slate-900 text-white hover:bg-slate-800 transition-colors"
            >
              + Bulk Import
            </Link>
          </div>
        </div>

        {/* Filter Toolbar */}
        <div className="bg-white p-4 rounded-2xl border border-slate-200 shadow-xs space-y-3">
          {/* Row 1: Search & Toggles */}
          <div className="grid grid-cols-1 md:grid-cols-12 gap-3 items-center">
            {/* Search Input */}
            <div className="relative md:col-span-5">
              <Search className="w-4 h-4 absolute left-3 top-1/2 -translate-y-1/2 text-slate-400" />
              <input
                type="text"
                placeholder="Search stem text in Tamil / English, question number (e.g. 142)..."
                value={searchQuery}
                onChange={e => {
                  setSearchQuery(e.target.value);
                  setCurrentPage(1);
                }}
                className="w-full pl-9 pr-8 py-2 bg-slate-50 border border-slate-200 rounded-xl text-xs text-slate-900 focus:outline-none focus:border-emerald-600 focus:bg-white transition-all"
              />
              {searchQuery && (
                <button
                  onClick={() => setSearchQuery('')}
                  className="absolute right-2.5 top-1/2 -translate-y-1/2 text-slate-400 hover:text-slate-600 text-xs"
                >
                  ✕
                </button>
              )}
            </div>

            {/* Subject Dropdown */}
            <div className="md:col-span-3">
              <select
                value={selectedSubject}
                onChange={e => {
                  setSelectedSubject(e.target.value);
                  setCurrentPage(1);
                }}
                className="w-full py-2 px-3 bg-slate-50 border border-slate-200 rounded-xl text-xs font-semibold text-slate-800 focus:outline-none focus:border-emerald-600"
              >
                <option value="all">All Subjects (11 Master Subjects)</option>
                {subjects.map(s => (
                  <option key={s.slug} value={s.slug}>
                    {s.name_ta} ({s.name_en})
                  </option>
                ))}
              </select>
            </div>

            {/* Exam Dropdown */}
            <div className="md:col-span-2">
              <select
                value={selectedExam}
                onChange={e => {
                  setSelectedExam(e.target.value);
                  setCurrentPage(1);
                }}
                className="w-full py-2 px-3 bg-slate-50 border border-slate-200 rounded-xl text-xs font-semibold text-slate-800 focus:outline-none focus:border-emerald-600"
              >
                <option value="all">All Exam Papers</option>
                {examOptions.map(ex => (
                  <option key={ex} value={ex}>
                    {ex}
                  </option>
                ))}
              </select>
            </div>

            {/* Difficulty Dropdown */}
            <div className="md:col-span-2">
              <select
                value={selectedDifficulty}
                onChange={e => {
                  setSelectedDifficulty(e.target.value);
                  setCurrentPage(1);
                }}
                className="w-full py-2 px-3 bg-slate-50 border border-slate-200 rounded-xl text-xs font-semibold text-slate-800 focus:outline-none focus:border-emerald-600"
              >
                <option value="all">All Difficulties</option>
                <option value="easy">Easy (Direct recall)</option>
                <option value="normal">Normal (Standard)</option>
                <option value="medium">Medium (Analytical)</option>
                <option value="hard">Hard (Distractor traps)</option>
              </select>
            </div>
          </div>

          {/* Row 2: Secondary Quick Chips */}
          <div className="flex flex-wrap items-center gap-2 pt-2 border-t border-slate-100 text-xs">
            <span className="font-bold text-slate-400 text-[11px] flex items-center gap-1">
              <Filter className="w-3.5 h-3.5" /> Quick Flags:
            </span>

            <button
              onClick={() => {
                setDiagramOnly(!diagramOnly);
                setCurrentPage(1);
              }}
              className={`px-2.5 py-1 rounded-lg font-bold border transition-all flex items-center gap-1.5 ${
                diagramOnly
                  ? 'bg-indigo-600 text-white border-indigo-700 shadow-2xs'
                  : 'bg-slate-100 text-slate-700 border-slate-200 hover:border-slate-300'
              }`}
            >
              <ImageIcon className="w-3.5 h-3.5" />
              <span>Has Cropped Diagram</span>
            </button>

            <button
              onClick={() => {
                setNeedsReviewOnly(!needsReviewOnly);
                setCurrentPage(1);
              }}
              className={`px-2.5 py-1 rounded-lg font-bold border transition-all flex items-center gap-1.5 ${
                needsReviewOnly
                  ? 'bg-amber-500 text-slate-950 border-amber-600 shadow-2xs'
                  : 'bg-slate-100 text-slate-700 border-slate-200 hover:border-slate-300'
              }`}
            >
              <AlertTriangle className="w-3.5 h-3.5" />
              <span>Needs Review</span>
            </button>

            {(selectedSubject !== 'all' || selectedExam !== 'all' || selectedDifficulty !== 'all' || diagramOnly || needsReviewOnly || searchQuery) && (
              <button
                onClick={() => {
                  setSelectedSubject('all');
                  setSelectedExam('all');
                  setSelectedDifficulty('all');
                  setDiagramOnly(false);
                  setNeedsReviewOnly(false);
                  setSearchQuery('');
                  setCurrentPage(1);
                }}
                className="text-rose-600 hover:text-rose-700 font-bold ml-auto"
              >
                Reset All Filters
              </button>
            )}
          </div>
        </div>

        {/* Data Table */}
        <div className="bg-white rounded-2xl border border-slate-200 shadow-xs overflow-hidden">
          <div className="overflow-x-auto">
            <table className="w-full text-left border-collapse text-xs">
              <thead>
                <tr className="bg-slate-50 border-b border-slate-200 text-slate-600 font-bold uppercase tracking-wider text-[10px]">
                  <th className="py-3 px-4">Q# & Exam</th>
                  <th className="py-3 px-4">Question Stem (Tamil / English)</th>
                  <th className="py-3 px-3">Subject & Topic</th>
                  <th className="py-3 px-3">Tier</th>
                  <th className="py-3 px-2 text-center">Key</th>
                  <th className="py-3 px-2 text-center">Diagram</th>
                  <th className="py-3 px-3 text-center">Status</th>
                  <th className="py-3 px-4 text-right">Action</th>
                </tr>
              </thead>
              <tbody className="divide-y divide-slate-100">
                {paginatedQuestions.length === 0 ? (
                  <tr>
                    <td colSpan={8} className="py-12 text-center text-slate-400">
                      <p className="font-bold text-sm">No questions matched the selected filters.</p>
                      <p className="text-xs mt-1">Try resetting the filters or clearing the search query.</p>
                    </td>
                  </tr>
                ) : (
                  paginatedQuestions.map((q) => {
                    const diffColors: Record<DifficultyTier, string> = {
                      easy: 'bg-emerald-50 text-emerald-800 border-emerald-200',
                      normal: 'bg-blue-50 text-blue-800 border-blue-200',
                      medium: 'bg-amber-50 text-amber-800 border-amber-200',
                      hard: 'bg-rose-50 text-rose-800 border-rose-200'
                    };

                    return (
                      <tr key={q.id} className="hover:bg-slate-50/80 transition-colors">
                        {/* Q# & Exam */}
                        <td className="py-3 px-4 whitespace-nowrap">
                          <span className="font-black text-slate-900 text-sm">
                            #{q.question_number}
                          </span>
                          <p className="text-[10px] text-slate-500 font-medium line-clamp-1 max-w-[130px]">
                            {q.exam_name || q.exam_id}
                          </p>
                        </td>

                        {/* Question Stem */}
                        <td className="py-3 px-4 max-w-md">
                          <p className="font-bold text-slate-900 line-clamp-2">
                            {q.question_stem_ta}
                          </p>
                          <p className="text-[11px] text-slate-500 line-clamp-1 mt-0.5">
                            {q.question_stem_en}
                          </p>
                        </td>

                        {/* Subject & Topic */}
                        <td className="py-3 px-3 whitespace-nowrap">
                          <span className="font-bold text-slate-800 block text-[11px]">
                            {q.subject_slug || 'General'}
                          </span>
                          <span className="text-[10px] text-slate-500 font-mono">
                            {q.topic_slug || 'general-studies'}
                          </span>
                        </td>

                        {/* Difficulty Tier */}
                        <td className="py-3 px-3 whitespace-nowrap">
                          <span className={`px-2 py-0.5 rounded-md text-[10px] font-extrabold border ${diffColors[q.difficulty_tier]}`}>
                            {q.difficulty_tier.toUpperCase()}
                          </span>
                        </td>

                        {/* Correct Key */}
                        <td className="py-3 px-2 text-center whitespace-nowrap">
                          <span className="w-6 h-6 rounded-full bg-emerald-600 text-white font-black text-xs inline-flex items-center justify-center shadow-2xs">
                            {q.correct_answer}
                          </span>
                        </td>

                        {/* Diagram */}
                        <td className="py-3 px-2 text-center whitespace-nowrap">
                          {q.has_diagram ? (
                            <span className="inline-flex items-center gap-1 text-[10px] font-bold text-indigo-700 bg-indigo-50 px-2 py-0.5 rounded-full border border-indigo-200">
                              <ImageIcon className="w-3 h-3" />
                              <span>Yes</span>
                            </span>
                          ) : (
                            <span className="text-slate-300 font-bold">—</span>
                          )}
                        </td>

                        {/* Status */}
                        <td className="py-3 px-3 text-center whitespace-nowrap">
                          {q.is_verified !== false && q.status !== 'needs_review' ? (
                            <span className="inline-flex items-center gap-1 text-[10px] font-bold text-emerald-800 bg-emerald-50 px-2 py-0.5 rounded-full border border-emerald-200">
                              <CheckCircle2 className="w-3 h-3 text-emerald-600" />
                              <span>Verified</span>
                            </span>
                          ) : (
                            <span className="inline-flex items-center gap-1 text-[10px] font-bold text-amber-800 bg-amber-50 px-2 py-0.5 rounded-full border border-amber-200">
                              <AlertTriangle className="w-3 h-3 text-amber-600" />
                              <span>Review</span>
                            </span>
                          )}
                        </td>

                        {/* Actions */}
                        <td className="py-3 px-4 text-right whitespace-nowrap">
                          <Link
                            href={`/admin/questions/${q.id}`}
                            className="inline-flex items-center gap-1.5 px-3 py-1.5 rounded-lg bg-emerald-700 hover:bg-emerald-800 text-white font-bold text-xs shadow-2xs transition-all hover:scale-105"
                          >
                            <Edit3 className="w-3.5 h-3.5" />
                            <span>Edit Studio</span>
                          </Link>
                        </td>
                      </tr>
                    );
                  })
                )}
              </tbody>
            </table>
          </div>

          {/* Pagination Footer */}
          <div className="p-4 bg-slate-50 border-t border-slate-200 flex items-center justify-between text-xs">
            <span className="text-slate-500 font-semibold">
              Showing {(currentPage - 1) * pageSize + 1} to {Math.min(currentPage * pageSize, filteredQuestions.length)} of {filteredQuestions.length} questions
            </span>
            <div className="flex items-center gap-2">
              <button
                disabled={currentPage === 1}
                onClick={() => setCurrentPage(p => Math.max(1, p - 1))}
                className="px-3 py-1.5 rounded-lg border border-slate-300 bg-white font-bold text-slate-700 hover:bg-slate-100 disabled:opacity-40 flex items-center gap-1"
              >
                <ChevronLeft className="w-3.5 h-3.5" />
                <span>Prev</span>
              </button>
              <span className="font-bold text-slate-700 px-2">
                Page {currentPage} of {totalPages}
              </span>
              <button
                disabled={currentPage >= totalPages}
                onClick={() => setCurrentPage(p => Math.min(totalPages, p + 1))}
                className="px-3 py-1.5 rounded-lg border border-slate-300 bg-white font-bold text-slate-700 hover:bg-slate-100 disabled:opacity-40 flex items-center gap-1"
              >
                <span>Next</span>
                <ChevronRight className="w-3.5 h-3.5" />
              </button>
            </div>
          </div>
        </div>
      </main>
    </div>
  );
}

