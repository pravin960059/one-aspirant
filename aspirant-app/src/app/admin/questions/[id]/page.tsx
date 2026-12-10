'use client';

import React, { useState, useEffect, useMemo, Suspense } from 'react';
import Link from 'next/link';
import { useParams, useRouter } from 'next/navigation';
import {
  ArrowLeft,
  Save,
  CheckCircle2,
  AlertTriangle,
  Image as ImageIcon,
  Upload,
  Copy,
  ChevronLeft,
  ChevronRight,
  Sparkles,
  Eye,
  FileCode,
  RotateCcw,
  Check,
  ZoomIn,
  X
} from 'lucide-react';
import { dbAdapter } from '@/lib/db-adapter';
import { Question, SyllabusTopic, Subject, DifficultyTier, TestHubLevel } from '@/types';
import { MathView } from '@/components/MathView';
import { AdminNav } from '@/components/AdminNav';

function QuestionStudioContent() {
  const params = useParams();
  const router = useRouter();
  const questionId = params.id as string;

  const [question, setQuestion] = useState<Question | null>(null);
  const [topics, setTopics] = useState<SyllabusTopic[]>([]);
  const [subjects, setSubjects] = useState<Subject[]>([]);
  const [loading, setLoading] = useState<boolean>(true);
  const [saveSuccess, setSaveSuccess] = useState<boolean>(false);
  const [copiedJson, setCopiedJson] = useState<boolean>(false);
  const [activeLangTab, setActiveLangTab] = useState<'ta' | 'en' | 'both'>('ta');
  const [isZoomModalOpen, setIsZoomModalOpen] = useState<boolean>(false);
  const [jsonViewOpen, setJsonViewOpen] = useState<boolean>(false);

  // Form edit states
  const [editStemTa, setEditStemTa] = useState<string>('');
  const [editStemEn, setEditStemEn] = useState<string>('');
  const [editOptions, setEditOptions] = useState<Question['options']>([]);
  const [editCorrectAnswer, setEditCorrectAnswer] = useState<'A' | 'B' | 'C' | 'D' | 'E'>('A');
  const [editStepTa, setEditStepTa] = useState<string>('');
  const [editStepEn, setEditStepEn] = useState<string>('');
  const [editShortcutTa, setEditShortcutTa] = useState<string>('');
  const [editShortcutEn, setEditShortcutEn] = useState<string>('');
  const [editDifficulty, setEditDifficulty] = useState<DifficultyTier>('normal');
  const [editLevel, setEditLevel] = useState<TestHubLevel>(1);
  const [editTopicSlug, setEditTopicSlug] = useState<string>('');
  const [editSubjectSlug, setEditSubjectSlug] = useState<string>('');
  const [editHasDiagram, setEditHasDiagram] = useState<boolean>(false);
  const [editDiagramUrl, setEditDiagramUrl] = useState<string>('');
  const [isVerified, setIsVerified] = useState<boolean>(true);

  // Load question and syllabus topics
  useEffect(() => {
    async function loadData() {
      setLoading(true);
      const [q, subjs] = await Promise.all([
        dbAdapter.getQuestionById(questionId),
        dbAdapter.getSubjects()
      ]);

      if (q) {
        setQuestion(q);
        setEditStemTa(q.question_stem_ta || '');
        setEditStemEn(q.question_stem_en || '');
        setEditOptions(q.options || []);
        setEditCorrectAnswer(q.correct_answer || 'A');
        setEditStepTa(q.step_by_step_explanation_ta || '');
        setEditStepEn(q.step_by_step_explanation_en || '');
        setEditShortcutTa(q.shortcut_explanation_ta || '');
        setEditShortcutEn(q.shortcut_explanation_en || '');
        setEditDifficulty(q.difficulty_tier || 'normal');
        setEditLevel(q.test_hub_level || 1);
        setEditTopicSlug(q.topic_slug || '');
        setEditSubjectSlug(q.subject_slug || 'polity');
        setEditHasDiagram(q.has_diagram || false);
        setEditDiagramUrl(q.diagram_url || '');
        setIsVerified(q.is_verified ?? true);
      }

      setSubjects(subjs);
      const allTopList = await dbAdapter.getTopicsBySubject(q?.subject_slug || 'polity');
      setTopics(allTopList);
      setLoading(false);
    }
    loadData();
  }, [questionId]);

  // Update topics when subject changes
  const handleSubjectChange = async (newSubjectSlug: string) => {
    setEditSubjectSlug(newSubjectSlug);
    const topList = await dbAdapter.getTopicsBySubject(newSubjectSlug);
    setTopics(topList);
    if (topList.length > 0) {
      setEditTopicSlug(topList[0].topic_slug);
    }
  };

  // Option text change handler
  const handleOptionChange = (
    index: number,
    field: 'text_ta' | 'text_en' | 'distractor_trap_ta' | 'distractor_trap_en',
    value: string
  ) => {
    const updated = [...editOptions];
    updated[index] = { ...updated[index], [field]: value };
    setEditOptions(updated);
  };

  // Correct answer change handler
  const handleCorrectAnswerChange = (letter: 'A' | 'B' | 'C' | 'D' | 'E') => {
    setEditCorrectAnswer(letter);
    const updated = editOptions.map(opt => ({
      ...opt,
      is_correct: opt.letter === letter
    }));
    setEditOptions(updated);
  };

  // Save changes
  const handleSaveChanges = async () => {
    if (!question) return;

    const updatedQuestion: Question = {
      ...question,
      question_stem_ta: editStemTa,
      question_stem_en: editStemEn,
      options: editOptions,
      correct_answer: editCorrectAnswer,
      step_by_step_explanation_ta: editStepTa,
      step_by_step_explanation_en: editStepEn,
      shortcut_explanation_ta: editShortcutTa,
      shortcut_explanation_en: editShortcutEn,
      difficulty_tier: editDifficulty,
      test_hub_level: editLevel,
      topic_slug: editTopicSlug,
      subject_slug: editSubjectSlug,
      has_diagram: editHasDiagram,
      diagram_url: editDiagramUrl || undefined,
      is_verified: isVerified,
      status: isVerified ? 'verified' : 'needs_review'
    };

    await dbAdapter.saveQuestion(updatedQuestion);
    setQuestion(updatedQuestion);
    setSaveSuccess(true);
    setTimeout(() => setSaveSuccess(false), 2500);
  };

  // Copy raw JSON
  const handleCopyJson = () => {
    if (!question) return;
    navigator.clipboard.writeText(JSON.stringify(question, null, 2));
    setCopiedJson(true);
    setTimeout(() => setCopiedJson(false), 2000);
  };

  // Pre-extracted diagram list for quick picker
  const availableDiagrams = [
    '/diagrams/Q0028_diagram.png',
    '/diagrams/Q0032_diagram.png',
    '/diagrams/Q0070_diagram.png',
    '/diagrams/Q0072_diagram.png',
    '/diagrams/Q0073_diagram.png',
    '/diagrams/Q0074_diagram.png',
    '/diagrams/Q0075_diagram.png',
    '/diagrams/Q0106_diagram.png',
    '/diagrams/Q0113_diagram.png',
    '/diagrams/Q0135_diagram.png',
    '/diagrams/Q0140_diagram.png',
    '/diagrams/Q0141_diagram.png',
    '/diagrams/Q0150_diagram.png',
    '/diagrams/Q0151_diagram.png',
    '/diagrams/Q0152_diagram.png',
    '/diagrams/Q0163_diagram.png',
    '/diagrams/Q0164_diagram.png',
    '/diagrams/Q0174_diagram.png',
    '/diagrams/Q0179_diagram.png',
    '/diagrams/Q0183_diagram.png',
    '/diagrams/Q0186_diagram.png',
    '/diagrams/Q0198_diagram.png'
  ];

  if (loading) {
    return (
      <div className="min-h-screen bg-[#f3f6f4] flex flex-col font-sans">
        <AdminNav />
        <div className="flex-1 flex items-center justify-center">
          <div className="animate-spin rounded-full h-8 w-8 border-b-2 border-emerald-600" />
        </div>
      </div>
    );
  }

  if (!question) {
    return (
      <div className="min-h-screen bg-[#f3f6f4] flex flex-col font-sans">
        <AdminNav />
        <div className="flex-1 max-w-xl mx-auto p-12 text-center space-y-4">
          <AlertTriangle className="w-12 h-12 text-amber-500 mx-auto" />
          <h2 className="text-xl font-bold">Question Not Found</h2>
          <p className="text-xs text-slate-500">
            The requested question ID could not be located in the database.
          </p>
          <Link
            href="/admin/questions"
            className="inline-block px-4 py-2 bg-emerald-700 text-white rounded-xl text-xs font-bold"
          >
            Back to Directory
          </Link>
        </div>
      </div>
    );
  }

  return (
    <div className="min-h-screen bg-[#f3f6f4] text-slate-900 flex flex-col font-sans">
      <AdminNav />

      {/* Top Header Bar */}
      <div className="sticky top-[49px] z-30 bg-white border-b border-slate-200 px-4 py-2 shadow-2xs">
        <div className="max-w-[1536px] mx-auto flex items-center justify-between">
          <div className="flex items-center gap-3">
            <Link
              href="/admin/questions"
              className="p-1.5 rounded-lg bg-slate-100 text-slate-600 hover:bg-slate-200 transition-colors flex items-center gap-1 text-xs font-bold"
            >
              <ArrowLeft className="w-4 h-4" />
              <span>Back</span>
            </Link>
            <div className="h-4 w-px bg-slate-200" />
            <div>
              <h1 className="text-sm font-black text-slate-900 flex items-center gap-2">
                <span>Question #{question.question_number}</span>
                <span className="text-[11px] font-bold text-slate-500 font-mono">({question.exam_name || question.exam_id})</span>
              </h1>
            </div>
          </div>

          <div className="flex items-center gap-2.5">
            {/* Verification Toggle */}
            <label className="flex items-center gap-1.5 px-2.5 py-1 rounded-lg border border-slate-200 bg-slate-50 cursor-pointer text-xs font-bold">
              <input
                type="checkbox"
                checked={isVerified}
                onChange={e => setIsVerified(e.target.checked)}
                className="accent-emerald-600 w-3.5 h-3.5"
              />
              <span className={isVerified ? 'text-emerald-700' : 'text-amber-700'}>
                {isVerified ? 'Marked Verified' : 'Needs Review'}
              </span>
            </label>

            {/* Save Button */}
            <button
              onClick={handleSaveChanges}
              className={`flex items-center gap-1.5 px-4 py-1.5 rounded-xl font-black text-xs transition-all shadow-xs ${
                saveSuccess
                  ? 'bg-emerald-600 text-white scale-105'
                  : 'bg-emerald-700 hover:bg-emerald-800 text-white'
              }`}
            >
              {saveSuccess ? <Check className="w-4 h-4" /> : <Save className="w-4 h-4" />}
              <span>{saveSuccess ? 'Changes Saved!' : 'Save Question'}</span>
            </button>
          </div>
        </div>
      </div>

      {/* Main Split-Screen Workspace */}
      <main className="flex-1 max-w-[1536px] w-full mx-auto p-4 grid grid-cols-1 lg:grid-cols-12 gap-5">
        {/* =================================================================== */}
        {/* LEFT PANE: OCR Source, Cropped Diagram & Metadata (5 cols)           */}
        {/* =================================================================== */}
        <div className="lg:col-span-5 space-y-4">
          {/* Box 1: Cropped Diagram / OCR Snippet */}
          <div className="bg-white p-4 rounded-2xl border border-slate-200 shadow-xs space-y-3">
            <div className="flex items-center justify-between border-b border-slate-100 pb-2">
              <h3 className="font-black text-xs text-slate-900 flex items-center gap-1.5">
                <ImageIcon className="w-4 h-4 text-indigo-600" />
                Original Cropped Diagram / PDF Snippet
              </h3>
              <label className="flex items-center gap-1 text-[11px] font-bold text-slate-600 cursor-pointer">
                <input
                  type="checkbox"
                  checked={editHasDiagram}
                  onChange={e => setEditHasDiagram(e.target.checked)}
                  className="accent-indigo-600 w-3 h-3"
                />
                <span>Has Diagram</span>
              </label>
            </div>

            {/* Image Preview Canvas */}
            {editHasDiagram ? (
              <div className="space-y-2">
                <div className="relative group bg-slate-900 rounded-xl overflow-hidden border border-slate-200 flex items-center justify-center p-2 min-h-[160px]">
                  {editDiagramUrl ? (
                    <img
                      src={editDiagramUrl}
                      alt={`Diagram for Q#${question.question_number}`}
                      className="max-h-56 object-contain rounded-lg"
                    />
                  ) : (
                    <div className="text-center p-6 text-slate-400 text-xs">
                      <ImageIcon className="w-8 h-8 mx-auto mb-1 opacity-50" />
                      <p>No diagram URL set yet.</p>
                    </div>
                  )}

                  {/* Zoom Lightbox Trigger */}
                  {editDiagramUrl && (
                    <button
                      onClick={() => setIsZoomModalOpen(true)}
                      className="absolute top-2 right-2 p-1.5 rounded-lg bg-black/60 text-white hover:bg-black/80 transition-colors"
                      title="Inspect Full Resolution"
                    >
                      <ZoomIn className="w-4 h-4" />
                    </button>
                  )}
                </div>

                {/* Diagram URL Input / Quick Selector */}
                <div className="space-y-1">
                  <label className="text-[10px] font-bold text-slate-500 uppercase">
                    Diagram Image URL or Local Asset Path:
                  </label>
                  <input
                    type="text"
                    value={editDiagramUrl}
                    onChange={e => setEditDiagramUrl(e.target.value)}
                    placeholder="/diagrams/Q0072_diagram.png"
                    className="w-full px-2.5 py-1.5 bg-slate-50 border border-slate-200 rounded-lg text-xs font-mono text-slate-800 focus:outline-none focus:border-indigo-600"
                  />
                  <div className="flex flex-wrap gap-1 mt-1">
                    <span className="text-[10px] text-slate-400">Quick Picks:</span>
                    {availableDiagrams.slice(0, 5).map(diag => (
                      <button
                        key={diag}
                        type="button"
                        onClick={() => setEditDiagramUrl(diag)}
                        className="text-[9px] font-mono px-1.5 py-0.5 rounded bg-slate-100 hover:bg-indigo-100 hover:text-indigo-800 text-slate-600"
                      >
                        {diag.split('/').pop()}
                      </button>
                    ))}
                  </div>
                </div>
              </div>
            ) : (
              <div className="p-6 text-center bg-slate-50 rounded-xl border border-dashed border-slate-200 text-slate-400 text-xs">
                <ImageIcon className="w-6 h-6 mx-auto mb-1 opacity-40" />
                <p>This question has no diagram attached.</p>
                <button
                  onClick={() => {
                    setEditHasDiagram(true);
                    setEditDiagramUrl('/diagrams/Q0072_diagram.png');
                  }}
                  className="mt-2 text-[11px] font-bold text-indigo-600 hover:underline"
                >
                  + Add Diagram Asset
                </button>
              </div>
            )}
          </div>

          {/* Box 2: Question Taxonomy & Syllabus Metadata */}
          <div className="bg-white p-4 rounded-2xl border border-slate-200 shadow-xs space-y-3">
            <h3 className="font-black text-xs text-slate-900 border-b border-slate-100 pb-2">
              Syllabus Taxonomy & Tier Metadata
            </h3>

            <div className="grid grid-cols-2 gap-2.5 text-xs">
              <div>
                <label className="text-[10px] font-bold text-slate-500 uppercase block mb-1">
                  Master Subject:
                </label>
                <select
                  value={editSubjectSlug}
                  onChange={e => handleSubjectChange(e.target.value)}
                  className="w-full p-2 bg-slate-50 border border-slate-200 rounded-lg font-bold text-slate-800 text-xs"
                >
                  {subjects.map(s => (
                    <option key={s.slug} value={s.slug}>
                      {s.name_ta} ({s.name_en})
                    </option>
                  ))}
                </select>
              </div>

              <div>
                <label className="text-[10px] font-bold text-slate-500 uppercase block mb-1">
                  Difficulty Tier:
                </label>
                <select
                  value={editDifficulty}
                  onChange={e => setEditDifficulty(e.target.value as DifficultyTier)}
                  className="w-full p-2 bg-slate-50 border border-slate-200 rounded-lg font-bold text-slate-800 text-xs"
                >
                  <option value="easy">Easy (Direct PYQ)</option>
                  <option value="normal">Normal (Standard)</option>
                  <option value="medium">Medium (Multi-Statement)</option>
                  <option value="hard">Hard (Distractor Trap)</option>
                </select>
              </div>

              <div className="col-span-2">
                <label className="text-[10px] font-bold text-slate-500 uppercase block mb-1">
                  Canonical Syllabus Topic:
                </label>
                <select
                  value={editTopicSlug}
                  onChange={e => setEditTopicSlug(e.target.value)}
                  className="w-full p-2 bg-slate-50 border border-slate-200 rounded-lg font-bold text-slate-800 text-xs"
                >
                  {topics.map(t => (
                    <option key={t.topic_slug} value={t.topic_slug}>
                      {t.title_ta} • {t.title_en}
                    </option>
                  ))}
                </select>
              </div>

              <div>
                <label className="text-[10px] font-bold text-slate-500 uppercase block mb-1">
                  Test Hub Level:
                </label>
                <select
                  value={editLevel}
                  onChange={e => setEditLevel(Number(e.target.value) as TestHubLevel)}
                  className="w-full p-2 bg-slate-50 border border-slate-200 rounded-lg font-bold text-slate-800 text-xs"
                >
                  <option value={1}>Level 1: Official PYQ</option>
                  <option value={2}>Level 2: Samacheer Book-Back</option>
                  <option value={3}>Level 3: High-Level Trap</option>
                </select>
              </div>

              <div>
                <label className="text-[10px] font-bold text-slate-500 uppercase block mb-1">
                  Question Number:
                </label>
                <input
                  type="number"
                  value={question.question_number}
                  disabled
                  className="w-full p-2 bg-slate-100 border border-slate-200 rounded-lg font-mono font-bold text-slate-600 text-xs"
                />
              </div>
            </div>
          </div>

          {/* Box 3: Raw Extracted JSON Viewer */}
          <div className="bg-white p-4 rounded-2xl border border-slate-200 shadow-xs space-y-2">
            <div className="flex items-center justify-between">
              <button
                type="button"
                onClick={() => setJsonViewOpen(!jsonViewOpen)}
                className="font-black text-xs text-slate-800 flex items-center gap-1.5 hover:text-emerald-700"
              >
                <FileCode className="w-4 h-4 text-emerald-600" />
                <span>Raw Extracted JSON Inspector</span>
                <span className="text-[10px] text-slate-400">({jsonViewOpen ? 'Click to collapse' : 'Click to expand'})</span>
              </button>
              <button
                type="button"
                onClick={handleCopyJson}
                className="text-[11px] font-bold text-slate-600 hover:text-slate-900 flex items-center gap-1"
              >
                {copiedJson ? <Check className="w-3.5 h-3.5 text-emerald-600" /> : <Copy className="w-3.5 h-3.5" />}
                <span>{copiedJson ? 'Copied!' : 'Copy JSON'}</span>
              </button>
            </div>

            {jsonViewOpen && (
              <pre className="p-3 bg-slate-950 text-emerald-400 font-mono text-[10px] rounded-xl overflow-x-auto max-h-60 leading-relaxed">
                {JSON.stringify(question, null, 2)}
              </pre>
            )}
          </div>
        </div>

        {/* =================================================================== */}
        {/* RIGHT PANE: Live Dual-Language LaTeX Editor & KaTeX Preview (7 cols) */}
        {/* =================================================================== */}
        <div className="lg:col-span-7 space-y-4">
          {/* Editor Card */}
          <div className="bg-white p-5 rounded-2xl border border-slate-200 shadow-xs space-y-4">
            {/* Lang Segmented Toggle */}
            <div className="flex items-center justify-between border-b border-slate-100 pb-3">
              <div className="flex items-center gap-2">
                <span className="text-xs font-black text-slate-900">HITL Content Editor</span>
                <span className="text-[10px] font-semibold text-slate-400">KaTeX Math (`$...$` and `$$...$$`)</span>
              </div>
              <div className="flex bg-slate-100 p-0.5 rounded-lg border border-slate-200 text-xs font-bold">
                <button
                  type="button"
                  onClick={() => setActiveLangTab('ta')}
                  className={`px-3 py-1 rounded-md transition-all ${
                    activeLangTab === 'ta' ? 'bg-emerald-700 text-white shadow-2xs' : 'text-slate-600'
                  }`}
                >
                  தமிழ் (Tamil)
                </button>
                <button
                  type="button"
                  onClick={() => setActiveLangTab('en')}
                  className={`px-3 py-1 rounded-md transition-all ${
                    activeLangTab === 'en' ? 'bg-emerald-700 text-white shadow-2xs' : 'text-slate-600'
                  }`}
                >
                  English
                </button>
                <button
                  type="button"
                  onClick={() => setActiveLangTab('both')}
                  className={`px-3 py-1 rounded-md transition-all ${
                    activeLangTab === 'both' ? 'bg-emerald-700 text-white shadow-2xs' : 'text-slate-600'
                  }`}
                >
                  Dual Columns
                </button>
              </div>
            </div>

            {/* Question Stem Textarea */}
            <div className="space-y-1.5">
              <label className="text-[11px] font-bold text-slate-700 flex items-center justify-between">
                <span>Question Stem ({activeLangTab === 'ta' ? 'தமிழ் வினா' : 'English Stem'})</span>
                <span className="text-[10px] text-slate-400 font-normal">Supports KaTeX inline math like $x^2 + y^2 = r^2$</span>
              </label>

              {activeLangTab === 'both' ? (
                <div className="grid grid-cols-2 gap-3">
                  <div>
                    <span className="text-[10px] font-bold text-emerald-800 block mb-1">Tamil Stem:</span>
                    <textarea
                      value={editStemTa}
                      onChange={e => setEditStemTa(e.target.value)}
                      rows={3}
                      className="w-full p-2.5 bg-slate-50 border border-slate-200 rounded-xl text-xs text-slate-900 focus:outline-none focus:border-emerald-600 focus:bg-white resize-none"
                    />
                  </div>
                  <div>
                    <span className="text-[10px] font-bold text-indigo-800 block mb-1">English Stem:</span>
                    <textarea
                      value={editStemEn}
                      onChange={e => setEditStemEn(e.target.value)}
                      rows={3}
                      className="w-full p-2.5 bg-slate-50 border border-slate-200 rounded-xl text-xs text-slate-900 focus:outline-none focus:border-emerald-600 focus:bg-white resize-none"
                    />
                  </div>
                </div>
              ) : (
                <textarea
                  value={activeLangTab === 'ta' ? editStemTa : editStemEn}
                  onChange={e => {
                    if (activeLangTab === 'ta') setEditStemTa(e.target.value);
                    else setEditStemEn(e.target.value);
                  }}
                  rows={3}
                  className="w-full p-3 bg-slate-50 border border-slate-200 rounded-xl text-xs text-slate-900 focus:outline-none focus:border-emerald-600 focus:bg-white resize-none"
                />
              )}
            </div>

            {/* Options A - E Editor */}
            <div className="space-y-3 pt-2 border-t border-slate-100">
              <div className="flex items-center justify-between">
                <span className="text-xs font-black text-slate-800">Options A–E (Official Key & Traps)</span>
                <span className="text-[10px] font-bold text-slate-500">Select radio to set Official Key</span>
              </div>

              <div className="space-y-2.5">
                {editOptions.map((opt, idx) => {
                  const isCorrect = opt.letter === editCorrectAnswer;
                  return (
                    <div
                      key={opt.letter}
                      className={`p-3 rounded-xl border transition-all text-xs space-y-2 ${
                        isCorrect
                          ? 'border-emerald-500 bg-emerald-50/50 shadow-2xs'
                          : 'border-slate-200 bg-slate-50/50'
                      }`}
                    >
                      <div className="flex items-center justify-between gap-2">
                        <label className="flex items-center gap-2 cursor-pointer">
                          <input
                            type="radio"
                            name="correctAnswer"
                            value={opt.letter}
                            checked={isCorrect}
                            onChange={() => handleCorrectAnswerChange(opt.letter)}
                            className="accent-emerald-600 w-4 h-4 cursor-pointer"
                          />
                          <span
                            className={`w-6 h-6 rounded-full flex items-center justify-center font-black text-xs ${
                              isCorrect ? 'bg-emerald-600 text-white' : 'bg-slate-200 text-slate-700'
                            }`}
                          >
                            {opt.letter}
                          </span>
                          <span className={`font-bold ${isCorrect ? 'text-emerald-900' : 'text-slate-700'}`}>
                            {isCorrect ? 'Official Correct Answer' : `Option ${opt.letter}`}
                          </span>
                        </label>
                      </div>

                      {/* Text inputs */}
                      <div className="grid grid-cols-1 sm:grid-cols-2 gap-2">
                        <div>
                          <label className="text-[10px] font-bold text-slate-400 block mb-0.5">Tamil Text:</label>
                          <input
                            type="text"
                            value={opt.text_ta}
                            onChange={e => handleOptionChange(idx, 'text_ta', e.target.value)}
                            className="w-full p-2 bg-white border border-slate-200 rounded-lg text-xs text-slate-800 focus:outline-none focus:border-emerald-600"
                          />
                        </div>
                        <div>
                          <label className="text-[10px] font-bold text-slate-400 block mb-0.5">English Text:</label>
                          <input
                            type="text"
                            value={opt.text_en}
                            onChange={e => handleOptionChange(idx, 'text_en', e.target.value)}
                            className="w-full p-2 bg-white border border-slate-200 rounded-lg text-xs text-slate-800 focus:outline-none focus:border-emerald-600"
                          />
                        </div>
                      </div>

                      {/* Distractor Trap (if not correct) */}
                      {!isCorrect && opt.letter !== 'E' && (
                        <div className="pt-1">
                          <label className="text-[10px] font-bold text-amber-700 block mb-0.5">
                            Distractor Mistake Trap Note (AI Explanation):
                          </label>
                          <input
                            type="text"
                            value={opt.distractor_trap_ta || ''}
                            onChange={e => handleOptionChange(idx, 'distractor_trap_ta', e.target.value)}
                            placeholder="எ.கா., மாணவர்கள் பொதுவான சூத்திரக் குழப்பத்தால் இந்த விடையைத் தேர்ந்தெடுப்பர்."
                            className="w-full p-1.5 bg-amber-50/50 border border-amber-200 rounded-lg text-[11px] text-amber-950 focus:outline-none focus:border-amber-500"
                          />
                        </div>
                      )}
                    </div>
                  );
                })}
              </div>
            </div>

            {/* Step-by-Step & Shortcut Explanation */}
            <div className="grid grid-cols-1 sm:grid-cols-2 gap-3 pt-3 border-t border-slate-100">
              <div className="space-y-1">
                <label className="text-[11px] font-bold text-slate-700 block">
                  Step-by-Step Solution ({activeLangTab === 'en' ? 'English' : 'Tamil'}):
                </label>
                <textarea
                  value={activeLangTab === 'en' ? editStepEn : editStepTa}
                  onChange={e => {
                    if (activeLangTab === 'en') setEditStepEn(e.target.value);
                    else setEditStepTa(e.target.value);
                  }}
                  rows={4}
                  className="w-full p-2.5 bg-slate-50 border border-slate-200 rounded-xl text-xs text-slate-800 focus:outline-none focus:border-emerald-600 resize-none"
                />
              </div>

              <div className="space-y-1">
                <label className="text-[11px] font-bold text-slate-700 block">
                  10-Second Shortcut Trick ({activeLangTab === 'en' ? 'English' : 'Tamil'}):
                </label>
                <textarea
                  value={activeLangTab === 'en' ? editShortcutEn : editShortcutTa}
                  onChange={e => {
                    if (activeLangTab === 'en') setEditShortcutEn(e.target.value);
                    else setEditShortcutTa(e.target.value);
                  }}
                  rows={4}
                  className="w-full p-2.5 bg-slate-50 border border-slate-200 rounded-xl text-xs text-slate-800 focus:outline-none focus:border-emerald-600 resize-none"
                />
              </div>
            </div>
          </div>

          {/* =============================================================== */}
          {/* REAL-TIME KaTeX MATH & TAMIL UNICODE LIVE PREVIEW CARD          */}
          {/* =============================================================== */}
          <div className="bg-white p-5 rounded-2xl border-2 border-emerald-500 shadow-md space-y-4">
            <div className="flex items-center justify-between border-b border-slate-100 pb-2">
              <div className="flex items-center gap-2">
                <div className="w-2.5 h-2.5 rounded-full bg-emerald-500 animate-pulse" />
                <h3 className="font-black text-xs text-slate-900 uppercase tracking-wider">
                  Live KaTeX Math & Student Card Preview
                </h3>
              </div>
              <span className="text-[10px] font-bold bg-emerald-100 text-emerald-800 px-2 py-0.5 rounded-full">
                Real-Time Render
              </span>
            </div>

            {/* The Actual Rendered Card */}
            <div className="p-4 bg-[#f8faf9] rounded-xl border border-slate-200 space-y-3">
              {/* Question Stem rendered via MathView */}
              <div className="text-sm font-bold text-slate-900 leading-relaxed">
                <MathView
                  content={
                    activeLangTab === 'en'
                      ? editStemEn || editStemTa
                      : editStemTa || editStemEn
                  }
                />
              </div>

              {/* Render Diagram if present */}
              {editHasDiagram && editDiagramUrl && (
                <div className="my-2 p-2 bg-white rounded-lg border border-slate-200 inline-block">
                  <img
                    src={editDiagramUrl}
                    alt="Question Diagram Preview"
                    className="max-h-48 object-contain rounded"
                  />
                </div>
              )}

              {/* Render Options with Live Green Highlight on Correct Key */}
              <div className="space-y-1.5 pt-1">
                {editOptions.map(opt => {
                  const isCorrect = opt.letter === editCorrectAnswer;
                  return (
                    <div
                      key={opt.letter}
                      className={`p-2.5 rounded-xl border flex items-center justify-between text-xs font-medium transition-all ${
                        isCorrect
                          ? 'border-emerald-600 bg-emerald-100/70 text-emerald-950 font-bold shadow-2xs'
                          : 'border-slate-200 bg-white text-slate-800 hover:border-slate-300'
                      }`}
                    >
                      <div className="flex items-center gap-2.5">
                        <span
                          className={`w-6 h-6 rounded-full flex items-center justify-center font-bold text-xs ${
                            isCorrect ? 'bg-emerald-600 text-white' : 'bg-slate-100 text-slate-700'
                          }`}
                        >
                          {opt.letter}
                        </span>
                        <span>
                          {activeLangTab === 'en'
                            ? opt.text_en || opt.text_ta
                            : opt.text_ta || opt.text_en}
                        </span>
                      </div>
                      {isCorrect && (
                        <span className="text-[10px] font-black text-emerald-700 uppercase tracking-wider bg-white px-2 py-0.5 rounded-md border border-emerald-300">
                          Official Key ✓
                        </span>
                      )}
                    </div>
                  );
                })}
              </div>

              {/* Render Solution Explanation */}
              <div className="mt-3 p-3 bg-white rounded-xl border border-slate-200 text-xs space-y-1">
                <span className="font-bold text-emerald-800 text-[11px] block">
                  Step-by-Step Explanation Preview:
                </span>
                <p className="text-slate-700 whitespace-pre-line leading-relaxed">
                  <MathView
                    content={
                      activeLangTab === 'en'
                        ? editStepEn || editStepTa
                        : editStepTa || editStepEn
                    }
                  />
                </p>
              </div>
            </div>
          </div>
        </div>
      </main>

      {/* Diagram Full Resolution Lightbox Modal */}
      {isZoomModalOpen && editDiagramUrl && (
        <div className="fixed inset-0 z-50 flex items-center justify-center p-4 bg-slate-950/90 backdrop-blur-md">
          <div className="relative max-w-4xl max-h-[90vh] bg-slate-900 rounded-2xl p-4 border border-slate-700 flex flex-col items-center">
            <button
              onClick={() => setIsZoomModalOpen(false)}
              className="absolute top-3 right-3 p-2 rounded-full bg-slate-800 text-white hover:bg-slate-700"
            >
              <X className="w-5 h-5" />
            </button>
            <img
              src={editDiagramUrl}
              alt="High resolution diagram inspection"
              className="max-h-[80vh] object-contain rounded-lg"
            />
            <p className="text-xs text-slate-400 mt-2 font-mono">
              Asset: {editDiagramUrl}
            </p>
          </div>
        </div>
      )}
    </div>
  );
}

export default function AdminQuestionStudioPage() {
  return (
    <Suspense
      fallback={
        <div className="min-h-screen bg-[#f3f6f4] flex flex-col items-center justify-center font-sans space-y-3">
          <div className="animate-spin rounded-full h-8 w-8 border-b-2 border-emerald-600" />
          <p className="text-xs font-bold text-slate-500">Loading Question Studio...</p>
        </div>
      }
    >
      <QuestionStudioContent />
    </Suspense>
  );
}