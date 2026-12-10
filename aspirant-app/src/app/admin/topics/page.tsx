'use client';

import React, { useState, useEffect } from 'react';
import Link from 'next/link';
import {
  BookOpen,
  Save,
  Check,
  Sparkles,
  Layers,
  Scale,
  Atom,
  Globe2,
  Flag,
  Landmark,
  TrendingUp,
  Hourglass,
  Calculator,
  Brain,
  Info,
  Lightbulb,
  FileText,
  Eye,
  ExternalLink
} from 'lucide-react';
import { dbAdapter } from '@/lib/db-adapter';
import { Subject, SyllabusTopic, TopicStudyPillars, LanguageCode } from '@/types';
import { MathView } from '@/components/MathView';
import { AdminNav } from '@/components/AdminNav';

export default function AdminSyllabusCMSPage() {
  const [subjects, setSubjects] = useState<Subject[]>([]);
  const [selectedSubjectSlug, setSelectedSubjectSlug] = useState<string>('polity');
  const [topics, setTopics] = useState<SyllabusTopic[]>([]);
  const [selectedTopicSlug, setSelectedTopicSlug] = useState<string>('polity-preamble');
  const [lang, setLang] = useState<LanguageCode>('ta');
  const [activePillarTab, setActivePillarTab] = useState<'notes' | 'approach' | 'sources' | 'concepts'>('notes');

  // Pillar content edit states
  const [pillar1Approach, setPillar1Approach] = useState<string>('');
  const [pillar2Notes, setPillar2Notes] = useState<string>('');
  const [pillar3Sources, setPillar3Sources] = useState<string>('[]');
  const [pillar4Concepts, setPillar4Concepts] = useState<string>('');

  const [loading, setLoading] = useState<boolean>(true);
  const [saveSuccess, setSaveSuccess] = useState<boolean>(false);

  // Load subjects
  useEffect(() => {
    async function loadSubjects() {
      const subjs = await dbAdapter.getSubjects();
      setSubjects(subjs);
    }
    loadSubjects();
  }, []);

  // Load topics when subject changes
  useEffect(() => {
    async function loadTopics() {
      if (!selectedSubjectSlug) return;
      const topList = await dbAdapter.getTopicsBySubject(selectedSubjectSlug);
      setTopics(topList);
      if (topList.length > 0 && !topList.some(t => t.topic_slug === selectedTopicSlug)) {
        setSelectedTopicSlug(topList[0].topic_slug);
      }
    }
    loadTopics();
  }, [selectedSubjectSlug]);

  // Load pillars when topic or language changes
  useEffect(() => {
    async function loadPillars() {
      if (!selectedTopicSlug) return;
      setLoading(true);
      const pillars = await dbAdapter.getStudyPillars(selectedTopicSlug, lang);

      if (pillars) {
        setPillar1Approach(pillars.pillar_1_approach_md || '');
        setPillar2Notes(pillars.pillar_2_notes_md || '');
        setPillar3Sources(JSON.stringify(pillars.pillar_3_sources_json || [], null, 2));
        setPillar4Concepts(pillars.pillar_4_essential_concepts_md || '');
      } else {
        // Fallback default template if not yet seeded for this topic
        setPillar1Approach(`### ${selectedTopicSlug} தேர்வு அணுகுமுறை\n- TNPSC தேர்வுகளில் ஆண்டுதோறும் 1 முதல் 2 வினாக்கள் கேட்கப்படுகின்றன.\n- சமச்சீர் கல்வி பாடப் பகுதிகளை முழுமையாக மீள்பார்வை செய்க.`);
        setPillar2Notes(`### பாடக் குறிப்புகள் (Smart Notes)\n\n> [!NOTE] தகவல் பேழை (Do You Know?)\n> சமச்சீர் கல்வி பாடநூல் அடிப்படையில் முக்கிய வரலாற்று மற்றும் அரசியல் நிகழ்வுகள்.\n\n#### முக்கிய விதிகள்:\n- சமச்சீர் 10-ஆம் வகுப்பு குடிமையியல் அத்தியாயம் 1-ல் விரிவாகக் கொடுக்கப்பட்டுள்ளது.\n- KaTeX சமன்பாடுகள்: $E = mc^2$ அல்லது $x^2 + y^2 = z^2$.`);
        setPillar3Sources(JSON.stringify([
          {
            standard: "10",
            subject: "Social Science",
            unit_title: "Indian Constitution & Governance",
            page_numbers: "1-14",
            curated_reference: "Samacheer Kalvi Edition 2024"
          }
        ], null, 2));
        setPillar4Concepts(`### அத்தியாவசியக் கருத்துகள் & சூத்திரங்கள்\n- முக்கிய சரத்துகள் (Articles) மற்றும் சட்டத்திருத்தங்கள் (Amendments).\n- குறுக்குவழி நினைவூட்டல் அட்டவணை.`);
      }
      setLoading(false);
    }
    loadPillars();
  }, [selectedTopicSlug, lang]);

  // Save pillars handler
  const handleSavePillars = async () => {
    let parsedSources = [];
    try {
      parsedSources = JSON.parse(pillar3Sources);
    } catch {
      alert('Sources JSON format is invalid. Please check JSON syntax.');
      return;
    }

    const updatedPillars: TopicStudyPillars = {
      topic_slug: selectedTopicSlug,
      language_code: lang,
      pillar_1_approach_md: pillar1Approach,
      pillar_2_notes_md: pillar2Notes,
      pillar_3_sources_json: parsedSources,
      pillar_4_essential_concepts_md: pillar4Concepts
    };

    await dbAdapter.saveStudyPillars(updatedPillars);
    setSaveSuccess(true);
    setTimeout(() => setSaveSuccess(false), 2500);
  };

  // Helper to format notes into styled W3Schools preview
  const currentContent = activePillarTab === 'notes'
    ? pillar2Notes
    : activePillarTab === 'approach'
    ? pillar1Approach
    : activePillarTab === 'concepts'
    ? pillar4Concepts
    : pillar3Sources;

  return (
    <div className="min-h-screen bg-[#f3f6f4] text-slate-900 flex flex-col font-sans">
      <AdminNav />

      {/* Top Header & Breadcrumb Ribbon */}
      <div className="sticky top-[49px] z-30 bg-white border-b border-slate-200 px-4 py-2 shadow-2xs">
        <div className="max-w-[1536px] mx-auto flex items-center justify-between">
          <div className="flex items-center gap-3">
            <Link
              href="/admin"
              className="p-1.5 rounded-lg bg-slate-100 text-slate-600 hover:bg-slate-200 text-xs font-bold"
            >
              Back
            </Link>
            <div className="h-4 w-px bg-slate-200" />
            <div className="flex items-center gap-2">
              <BookOpen className="w-4 h-4 text-emerald-600" />
              <span className="text-xs font-black text-slate-900">
                5-Pillar Syllabus & Smart Notes CMS
              </span>
            </div>
          </div>

          <div className="flex items-center gap-2.5">
            {/* Language Segmented Switcher */}
            <div className="flex bg-slate-100 p-0.5 rounded-lg border border-slate-200 text-xs font-bold">
              <button
                type="button"
                onClick={() => setLang('ta')}
                className={`px-3 py-1 rounded-md transition-all ${
                  lang === 'ta' ? 'bg-emerald-700 text-white shadow-2xs' : 'text-slate-600'
                }`}
              >
                தமிழ் (ta)
              </button>
              <button
                type="button"
                onClick={() => setLang('en')}
                className={`px-3 py-1 rounded-md transition-all ${
                  lang === 'en' ? 'bg-emerald-700 text-white shadow-2xs' : 'text-slate-600'
                }`}
              >
                English (en)
              </button>
            </div>

            {/* Save Button */}
            <button
              onClick={handleSavePillars}
              className={`flex items-center gap-1.5 px-4 py-1.5 rounded-xl font-black text-xs transition-all shadow-xs ${
                saveSuccess
                  ? 'bg-emerald-600 text-white scale-105'
                  : 'bg-emerald-700 hover:bg-emerald-800 text-white'
              }`}
            >
              {saveSuccess ? <Check className="w-4 h-4" /> : <Save className="w-4 h-4" />}
              <span>{saveSuccess ? 'Pillars Saved!' : 'Save Pillar Notes'}</span>
            </button>
          </div>
        </div>
      </div>

      {/* Main CMS Layout */}
      <main className="flex-1 max-w-[1536px] w-full mx-auto p-4 space-y-4">
        {/* Subject & Topic Selectors Bar */}
        <div className="bg-white p-4 rounded-2xl border border-slate-200 shadow-xs grid grid-cols-1 md:grid-cols-12 gap-3 items-center">
          {/* Subject Dropdown */}
          <div className="md:col-span-4">
            <label className="text-[10px] font-bold uppercase text-slate-400 block mb-1">
              Select Master Subject (11 Subjects):
            </label>
            <select
              value={selectedSubjectSlug}
              onChange={e => setSelectedSubjectSlug(e.target.value)}
              className="w-full p-2 bg-slate-50 border border-slate-200 rounded-xl font-bold text-slate-800 text-xs focus:outline-none focus:border-emerald-600"
            >
              {subjects.map(s => (
                <option key={s.slug} value={s.slug}>
                  {s.name_ta} ({s.name_en})
                </option>
              ))}
            </select>
          </div>

          {/* Topic Dropdown */}
          <div className="md:col-span-8">
            <label className="text-[10px] font-bold uppercase text-slate-400 block mb-1">
              Select Canonical Topic ({topics.length} in this Subject):
            </label>
            <select
              value={selectedTopicSlug}
              onChange={e => setSelectedTopicSlug(e.target.value)}
              className="w-full p-2 bg-slate-50 border border-slate-200 rounded-xl font-bold text-slate-800 text-xs focus:outline-none focus:border-emerald-600"
            >
              {topics.map(t => (
                <option key={t.topic_slug} value={t.topic_slug}>
                  {t.chapter_title_ta} ❯ {t.title_ta} ({t.title_en})
                </option>
              ))}
            </select>
          </div>
        </div>

        {/* 4 Pillars Tab Switcher */}
        <div className="flex bg-white p-1 rounded-xl border border-slate-200 shadow-2xs gap-1">
          {[
            { id: 'notes', label: '2. Smart Notes & Samacheer Box Facts', icon: <BookOpen className="w-4 h-4" /> },
            { id: 'approach', label: '1. Approach & Exam Weightage', icon: <TrendingUp className="w-4 h-4" /> },
            { id: 'sources', label: '3. Samacheer Verified Sources', icon: <Layers className="w-4 h-4" /> },
            { id: 'concepts', label: '4. Essential Concepts & KaTeX Formulas', icon: <Sparkles className="w-4 h-4" /> }
          ].map(tab => (
            <button
              key={tab.id}
              onClick={() => setActivePillarTab(tab.id as any)}
              className={`flex-1 flex items-center justify-center gap-2 py-2 px-3 rounded-lg text-xs font-bold transition-all ${
                activePillarTab === tab.id
                  ? 'bg-emerald-700 text-white shadow-xs'
                  : 'text-slate-600 hover:text-slate-900 hover:bg-slate-50'
              }`}
            >
              {tab.icon}
              <span className="line-clamp-1">{tab.label}</span>
            </button>
          ))}
        </div>

        {/* Side-by-Side Split Workspace: Left = Raw Markdown Editor, Right = W3Schools Live Preview */}
        <div className="grid grid-cols-1 lg:grid-cols-2 gap-4">
          {/* LEFT: Markdown & KaTeX Source Editor */}
          <div className="bg-white rounded-2xl border border-slate-200 shadow-xs flex flex-col overflow-hidden">
            <div className="p-3 bg-slate-50 border-b border-slate-200 flex items-center justify-between text-xs font-bold text-slate-700">
              <span className="flex items-center gap-1.5">
                <FileText className="w-4 h-4 text-emerald-600" />
                <span>Markdown & KaTeX Editor ({lang === 'ta' ? 'தமிழ்' : 'English'})</span>
              </span>
              <span className="text-[10px] text-slate-400 font-mono">
                Pillar: {activePillarTab.toUpperCase()}
              </span>
            </div>

            <div className="p-4 flex-1 flex flex-col">
              {activePillarTab === 'sources' ? (
                <div className="space-y-1.5 flex-1 flex flex-col">
                  <span className="text-[11px] font-bold text-slate-500">
                    Samacheer Textbook Reference JSON (Standards 6-10):
                  </span>
                  <textarea
                    value={pillar3Sources}
                    onChange={e => setPillar3Sources(e.target.value)}
                    rows={16}
                    className="w-full flex-1 p-3 font-mono text-xs bg-slate-950 text-emerald-400 rounded-xl focus:outline-none resize-none leading-relaxed"
                  />
                </div>
              ) : (
                <textarea
                  value={
                    activePillarTab === 'notes'
                      ? pillar2Notes
                      : activePillarTab === 'approach'
                      ? pillar1Approach
                      : pillar4Concepts
                  }
                  onChange={e => {
                    if (activePillarTab === 'notes') setPillar2Notes(e.target.value);
                    else if (activePillarTab === 'approach') setPillar1Approach(e.target.value);
                    else setPillar4Concepts(e.target.value);
                  }}
                  rows={20}
                  placeholder="Enter Markdown notes with headers, lists, and KaTeX math formulas ($...$ or $$...$$)..."
                  className="w-full flex-1 p-3.5 bg-slate-50 border border-slate-200 rounded-xl text-xs text-slate-900 font-sans focus:outline-none focus:border-emerald-600 focus:bg-white resize-none leading-relaxed"
                />
              )}
            </div>
          </div>

          {/* RIGHT: Live W3Schools Styled Article Preview */}
          <div className="bg-white rounded-2xl border-2 border-emerald-500/70 shadow-xs flex flex-col overflow-hidden">
            <div className="p-3 bg-emerald-50 border-b border-emerald-100 flex items-center justify-between text-xs font-bold text-emerald-900">
              <span className="flex items-center gap-1.5">
                <Eye className="w-4 h-4 text-emerald-600" />
                <span>Live Student Portal W3Schools Preview</span>
              </span>
              <span className="text-[10px] font-bold px-2 py-0.5 rounded-full bg-emerald-600 text-white">
                Live Render
              </span>
            </div>

            <div className="p-6 flex-1 overflow-y-auto max-h-[640px] space-y-4 text-slate-800 text-sm leading-relaxed">
              {/* Render Sources Table if sources tab */}
              {activePillarTab === 'sources' ? (
                <div className="space-y-3">
                  <h4 className="font-bold text-slate-900 text-base">
                    {lang === 'ta' ? 'அங்கீகரிக்கப்பட்ட பாடநூல் மூலங்கள்' : 'Verified Textbook Sources'}
                  </h4>
                  <div className="space-y-2">
                    {(() => {
                      try {
                        const parsed = JSON.parse(pillar3Sources);
                        return parsed.map((src: any, idx: number) => (
                          <div key={idx} className="p-3 rounded-xl border border-slate-200 bg-slate-50 text-xs space-y-1">
                            <div className="flex items-center justify-between font-bold text-emerald-900">
                              <span>Standard {src.standard} • {src.subject}</span>
                              <span className="text-slate-500">Pages: {src.page_numbers}</span>
                            </div>
                            <p className="font-semibold text-slate-800">{src.unit_title}</p>
                            <p className="text-[11px] text-slate-500">{src.curated_reference}</p>
                          </div>
                        ));
                      } catch {
                        return <p className="text-rose-600 text-xs">Invalid JSON in sources.</p>;
                      }
                    })()}
                  </div>
                </div>
              ) : (
                <div className="prose prose-sm max-w-none space-y-3">
                  {/* Topic Title Badge */}
                  <div className="inline-block px-2.5 py-1 rounded-full bg-emerald-100 text-emerald-900 font-bold text-xs">
                    {selectedTopicSlug}
                  </div>

                  {/* Rendered Markdown with KaTeX math */}
                  <div className="whitespace-pre-line leading-relaxed text-slate-800">
                    <MathView content={currentContent} />
                  </div>

                  {/* Samacheer "Do You Know?" Box Callout Simulation */}
                  <div className="my-4 p-4 rounded-xl border-l-4 border-amber-500 bg-amber-50/70 space-y-1">
                    <div className="flex items-center gap-2 font-black text-xs text-amber-900 uppercase tracking-wider">
                      <Lightbulb className="w-4 h-4 text-amber-600" />
                      <span>தகவல் பேழை (Do You Know? • Samacheer Fact)</span>
                    </div>
                    <p className="text-xs text-amber-950 font-medium">
                      TNPSC தேர்வுகளில் 70% வினாக்கள் சமச்சீர் கல்வி பாடநூல் தகவல் பேழை மற்றும் கட்டுக் குறிப்புகளிலிருந்தே நேரடியாக கேட்கப்படுகின்றன.
                    </p>
                  </div>
                </div>
              )}
            </div>
          </div>
        </div>
      </main>
    </div>
  );
}

