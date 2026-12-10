'use client';

import React, { useState, useEffect, useRef } from 'react';
import { Search, X, BookOpen, HelpCircle, Zap, ArrowRight, Flame, CornerDownLeft } from 'lucide-react';
import { MathView } from './MathView';

interface SearchModalProps {
  isOpen: boolean;
  onClose: () => void;
  onSelectTopic: (topicSlug: string) => void;
  onSelectQuestion?: (topicSlug: string, questionId: string) => void;
  onSelectConcept?: (topicSlug: string) => void;
  langMode?: 'ta' | 'en' | 'both';
}

export function SearchModal({
  isOpen,
  onClose,
  onSelectTopic,
  onSelectQuestion,
  onSelectConcept,
  langMode = 'ta'
}: SearchModalProps) {
  const [query, setQuery] = useState<string>('');
  const [category, setCategory] = useState<'all' | 'topics' | 'questions' | 'concepts'>('all');
  const [loading, setLoading] = useState<boolean>(false);
  const [results, setResults] = useState<{
    topics: any[];
    questions: any[];
    concepts: any[];
  }>({
    topics: [],
    questions: [],
    concepts: []
  });

  const inputRef = useRef<HTMLInputElement>(null);

  // Focus input on open
  useEffect(() => {
    if (isOpen) {
      setTimeout(() => inputRef.current?.focus(), 50);
    } else {
      setQuery('');
      setResults({ topics: [], questions: [], concepts: [] });
    }
  }, [isOpen]);

  // Global Ctrl+K / Cmd+K listener handled by parent or here
  useEffect(() => {
    const handleKeyDown = (e: KeyboardEvent) => {
      if (e.key === 'Escape' && isOpen) {
        onClose();
      }
    };
    window.addEventListener('keydown', handleKeyDown);
    return () => window.removeEventListener('keydown', handleKeyDown);
  }, [isOpen, onClose]);

  // Debounced API Search
  useEffect(() => {
    if (!query.trim() || query.trim().length < 2) {
      setResults({ topics: [], questions: [], concepts: [] });
      setLoading(false);
      return;
    }

    setLoading(true);
    const timer = setTimeout(async () => {
      try {
        const res = await fetch(`/api/search?q=${encodeURIComponent(query)}&type=${category}&limit=12`);
        const data = await res.json();
        if (data.success && data.results) {
          setResults(data.results);
        }
      } catch (err) {
        console.error('Search error:', err);
      } finally {
        setLoading(false);
      }
    }, 180);

    return () => clearTimeout(timer);
  }, [query, category]);

  if (!isOpen) return null;

  const totalHits = results.topics.length + results.questions.length + results.concepts.length;

  const handleQuickSearch = (term: string) => {
    setQuery(term);
    inputRef.current?.focus();
  };

  return (
    <div className="fixed inset-0 z-50 bg-slate-950/70 backdrop-blur-xs flex items-start justify-center p-3 sm:p-4 pt-12 sm:pt-20 overflow-y-auto">
      <div
        className="bg-white rounded-2xl max-w-2xl w-full shadow-2xl border border-slate-200 overflow-hidden flex flex-col animate-fadeIn"
        id="search-command-palette"
      >
        {/* Search Input Bar */}
        <div className="p-3.5 sm:p-4 border-b border-slate-200 flex items-center gap-3 bg-slate-50">
          <Search className="w-5 h-5 text-emerald-600 shrink-0" />
          <input
            ref={inputRef}
            type="text"
            value={query}
            onChange={(e) => setQuery(e.target.value)}
            placeholder={
              langMode === 'ta'
                ? 'தேடுக: முகவுரை, கூட்டு வட்டி, Article 356, ஹரப்பா, வேர்ச்சொல்...'
                : 'Search: Preamble, Compound Interest, Article 356, Harappa, Root Words...'
            }
            className="flex-1 bg-transparent border-none text-sm sm:text-base text-slate-900 placeholder-slate-400 focus:outline-none font-medium"
          />
          {query && (
            <button
              onClick={() => setQuery('')}
              className="p-1 rounded-md text-slate-400 hover:text-slate-700 text-xs"
            >
              <X className="w-4 h-4" />
            </button>
          )}
          <span className="hidden sm:inline-flex items-center text-[10px] font-mono font-bold text-slate-400 bg-white border border-slate-300 px-1.5 py-0.5 rounded shadow-2xs">
            ESC
          </span>
          <button
            onClick={onClose}
            className="sm:hidden text-slate-400 hover:text-slate-700"
          >
            <X className="w-5 h-5" />
          </button>
        </div>

        {/* Filter Categories Ribbon */}
        <div className="px-4 py-2 border-b border-slate-100 bg-white flex items-center gap-2 overflow-x-auto text-xs font-bold text-slate-600">
          <button
            onClick={() => setCategory('all')}
            className={`px-3 py-1 rounded-lg transition-all ${
              category === 'all' ? 'bg-slate-900 text-white shadow-2xs' : 'hover:bg-slate-100 text-slate-600'
            }`}
          >
            All Results
          </button>
          <button
            onClick={() => setCategory('topics')}
            className={`px-3 py-1 rounded-lg transition-all flex items-center gap-1 ${
              category === 'topics' ? 'bg-emerald-700 text-white shadow-2xs' : 'hover:bg-slate-100 text-slate-600'
            }`}
          >
            <BookOpen className="w-3.5 h-3.5" />
            <span>Topics ({results.topics.length})</span>
          </button>
          <button
            onClick={() => setCategory('questions')}
            className={`px-3 py-1 rounded-lg transition-all flex items-center gap-1 ${
              category === 'questions' ? 'bg-indigo-700 text-white shadow-2xs' : 'hover:bg-slate-100 text-slate-600'
            }`}
          >
            <HelpCircle className="w-3.5 h-3.5" />
            <span>Questions ({results.questions.length})</span>
          </button>
          <button
            onClick={() => setCategory('concepts')}
            className={`px-3 py-1 rounded-lg transition-all flex items-center gap-1 ${
              category === 'concepts' ? 'bg-amber-600 text-white shadow-2xs' : 'hover:bg-slate-100 text-slate-600'
            }`}
          >
            <Zap className="w-3.5 h-3.5" />
            <span>Formulas ({results.concepts.length})</span>
          </button>
        </div>

        {/* Results Container */}
        <div className="p-4 overflow-y-auto max-h-[60vh] space-y-4">
          {loading && (
            <div className="py-8 text-center text-xs text-slate-400 font-semibold animate-pulse">
              Searching TNPSC question bank, syllabus units, and formulas...
            </div>
          )}

          {!loading && !query.trim() && (
            <div className="py-6 space-y-3">
              <span className="text-[11px] font-bold uppercase text-slate-400 tracking-wider block">
                Popular High-Yield Aspirant Searches:
              </span>
              <div className="flex flex-wrap gap-2">
                {[
                  { label: 'Preamble (முகவுரை)', term: 'Preamble' },
                  { label: 'Compound Interest (கூட்டு வட்டி)', term: 'கூட்டு வட்டி' },
                  { label: 'Article 356 (குடியரசுத் தலைவர் ஆட்சி)', term: 'Article 356' },
                  { label: 'வேர்ச்சொல் (Root Words)', term: 'வேர்ச்சொல்' },
                  { label: 'ஹரப்பா நாகரிகம் (Harappa)', term: 'ஹரப்பா' },
                  { label: 'வாயில் இலக்கியம் (Dhoothu)', term: 'வாயில் இலக்கியம்' },
                  { label: 'Ratio & Proportion', term: 'x:y' }
                ].map((item, idx) => (
                  <button
                    key={idx}
                    onClick={() => handleQuickSearch(item.term)}
                    className="px-2.5 py-1.5 rounded-lg bg-slate-100 hover:bg-emerald-50 hover:text-emerald-800 hover:border-emerald-300 border border-slate-200 text-xs font-semibold text-slate-700 transition-all text-left"
                  >
                    {item.label}
                  </button>
                ))}
              </div>
            </div>
          )}

          {!loading && query.trim().length >= 2 && totalHits === 0 && (
            <div className="py-12 text-center text-xs text-slate-500">
              No matching topics or questions found for &ldquo;<strong className="text-slate-800">{query}</strong>&rdquo;. Try searching in Tamil or English keywords.
            </div>
          )}

          {/* 1. Topics Category */}
          {!loading && results.topics.length > 0 && (
            <div className="space-y-2">
              <span className="text-[10px] font-black uppercase text-emerald-700 tracking-wider flex items-center gap-1">
                <BookOpen className="w-3.5 h-3.5" />
                Syllabus Topics & Subtopics
              </span>
              <div className="divide-y divide-slate-100 rounded-xl border border-slate-200 bg-white overflow-hidden shadow-2xs">
                {results.topics.map((t) => (
                  <button
                    key={t.id || t.topic_slug}
                    onClick={() => {
                      onSelectTopic(t.topic_slug);
                      onClose();
                    }}
                    className="w-full text-left p-3 hover:bg-emerald-50/60 transition-colors flex items-center justify-between group"
                  >
                    <div>
                      <h4 className="font-bold text-xs text-slate-900 group-hover:text-emerald-800">
                        {t.title_en} {t.title_ta && <span className="text-slate-500 font-normal">({t.title_ta})</span>}
                      </h4>
                      <p className="text-[11px] text-slate-400 mt-0.5">
                        {t.chapter_title_en} • {t.question_count} Questions
                      </p>
                    </div>
                    <ArrowRight className="w-4 h-4 text-slate-300 group-hover:text-emerald-600 transition-transform group-hover:translate-x-1 shrink-0" />
                  </button>
                ))}
              </div>
            </div>
          )}

          {/* 2. Questions Category */}
          {!loading && results.questions.length > 0 && (
            <div className="space-y-2">
              <span className="text-[10px] font-black uppercase text-indigo-700 tracking-wider flex items-center gap-1">
                <HelpCircle className="w-3.5 h-3.5" />
                PYQ Question Bank (Practice Arena)
              </span>
              <div className="divide-y divide-slate-100 rounded-xl border border-slate-200 bg-white overflow-hidden shadow-2xs">
                {results.questions.map((q) => (
                  <button
                    key={q.id}
                    onClick={() => {
                      if (onSelectQuestion) {
                        onSelectQuestion(q.topic_slug, q.id);
                      } else {
                        onSelectTopic(q.topic_slug);
                      }
                      onClose();
                    }}
                    className="w-full text-left p-3 hover:bg-indigo-50/60 transition-colors space-y-1.5 group"
                  >
                    <div className="flex items-center justify-between">
                      <div className="flex items-center gap-1.5">
                        <span className="text-[10px] font-bold px-1.5 py-0.5 rounded bg-slate-100 text-slate-700">
                          {q.exam_name} • Q#{q.question_number}
                        </span>
                        {q.is_repeated && (
                          <span className="text-[10px] font-black px-1.5 py-0.5 rounded bg-orange-100 text-orange-800 flex items-center gap-0.5">
                            <Flame className="w-3 h-3 fill-orange-500 text-orange-500" />
                            Repeated PYQ
                          </span>
                        )}
                      </div>
                      <span className="text-[10px] font-mono text-slate-400 uppercase font-semibold">
                        {q.difficulty_tier}
                      </span>
                    </div>

                    <div className="text-xs text-slate-800 font-medium line-clamp-3 leading-relaxed space-y-1">
                      {q.stem_en && (
                        <div className="text-slate-900 font-medium">
                          <MathView content={q.stem_en} />
                        </div>
                      )}
                      {q.stem_ta && (
                        <div className={`text-slate-600 font-normal ${!q.stem_en ? 'text-slate-900 font-medium' : 'text-[11px]'}`}>
                          <MathView content={q.stem_ta} />
                        </div>
                      )}
                    </div>
                  </button>
                ))}
              </div>
            </div>
          )}

          {/* 3. Concepts & Formulas Category */}
          {!loading && results.concepts.length > 0 && (
            <div className="space-y-2">
              <span className="text-[10px] font-black uppercase text-amber-700 tracking-wider flex items-center gap-1">
                <Zap className="w-3.5 h-3.5" />
                Shortcuts, Formulas & Concept Flashcards
              </span>
              <div className="divide-y divide-slate-100 rounded-xl border border-slate-200 bg-white overflow-hidden shadow-2xs">
                {results.concepts.map((c, idx) => (
                  <button
                    key={idx}
                    onClick={() => {
                      if (onSelectConcept) {
                        onSelectConcept(c.topic_slug);
                      } else {
                        onSelectTopic(c.topic_slug);
                      }
                      onClose();
                    }}
                    className="w-full text-left p-3 hover:bg-amber-50/60 transition-colors space-y-1 group"
                  >
                    <div className="flex items-center justify-between">
                      <span className="text-[10px] font-mono font-bold text-amber-800 capitalize">
                        {c.topic_slug.replace(/-/g, ' ')}
                      </span>
                      <span className="text-[10px] text-slate-400">Pillar 4 Flashcard</span>
                    </div>
                    <div className="text-xs text-slate-700 font-medium line-clamp-2 leading-relaxed">
                      <MathView content={c.snippet} />
                    </div>
                  </button>
                ))}
              </div>
            </div>
          )}
        </div>

        {/* Footer Hint */}
        <div className="p-3 bg-slate-50 border-t border-slate-200 flex items-center justify-between text-[11px] text-slate-500">
          <div className="flex items-center gap-2">
            <span className="flex items-center gap-1">
              <kbd className="px-1.5 py-0.5 rounded bg-white border border-slate-300 font-mono text-[10px] shadow-2xs">↑</kbd>
              <kbd className="px-1.5 py-0.5 rounded bg-white border border-slate-300 font-mono text-[10px] shadow-2xs">↓</kbd>
              <span>to navigate</span>
            </span>
            <span className="flex items-center gap-1">
              <CornerDownLeft className="w-3 h-3 text-slate-400" />
              <span>to select</span>
            </span>
          </div>
          <span>Bilingual Semantic Index • $0 Edge Cache</span>
        </div>
      </div>
    </div>
  );
}
