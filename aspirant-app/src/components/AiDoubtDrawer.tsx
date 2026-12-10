'use client';

import React, { useState } from 'react';
import {
  Sparkles,
  X,
  MessageSquare,
  Zap,
  HelpCircle,
  BookOpen,
  Check,
  Copy,
  Clock,
  ShieldCheck,
  Send
} from 'lucide-react';
import { Question } from '@/types';
import { MathView } from './MathView';

interface AiDoubtDrawerProps {
  isOpen: boolean;
  onClose: () => void;
  question: Question;
  langMode?: 'ta' | 'en' | 'both';
}

export function AiDoubtDrawer({ isOpen, onClose, question, langMode = 'ta' }: AiDoubtDrawerProps) {
  const [activeDoubtType, setActiveDoubtType] = useState<
    'simple_tamil' | 'shortcut_trick' | 'why_not_others' | 'samacheer_ref'
  >('simple_tamil');
  const [customQuestion, setCustomQuestion] = useState<string>('');
  const [loading, setLoading] = useState<boolean>(false);
  const [doubtResult, setDoubtResult] = useState<any>(null);
  const [copied, setCopied] = useState<boolean>(false);

  if (!isOpen) return null;

  const handleAskDoubt = async (
    type: 'simple_tamil' | 'shortcut_trick' | 'why_not_others' | 'samacheer_ref',
    customText?: string
  ) => {
    setActiveDoubtType(type);
    setLoading(true);

    try {
      const res = await fetch('/api/ai-doubt', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
          question_id: question.id,
          doubt_type: type,
          custom_question: customText || undefined
        })
      });

      const data = await res.json();
      if (data.success) {
        setDoubtResult(data);
      }
    } catch (err) {
      console.error('Failed querying AI doubt:', err);
    } finally {
      setLoading(false);
    }
  };

  const handleCopy = () => {
    if (!doubtResult?.response) return;
    const resp = doubtResult.response;
    const textToCopy = `${resp.title}\n\n${resp.summary || ''}\n\n${resp.explanation_ta || resp.explanation_en || ''}`;
    navigator.clipboard.writeText(textToCopy);
    setCopied(true);
    setTimeout(() => setCopied(false), 2000);
  };

  return (
    <div className="fixed inset-0 z-50 bg-slate-950/60 backdrop-blur-xs flex justify-end animate-fadeIn">
      <div
        className="bg-white w-full max-w-lg h-full shadow-2xl border-l border-slate-200 flex flex-col justify-between overflow-hidden animate-slideLeft"
        id="ai-doubt-drawer"
      >
        {/* Header */}
        <div className="p-4 sm:p-5 bg-gradient-to-r from-emerald-900 via-teal-900 to-slate-900 text-white flex items-center justify-between border-b border-emerald-800">
          <div className="flex items-center gap-2.5">
            <div className="w-9 h-9 rounded-xl bg-emerald-500/20 border border-emerald-400/40 flex items-center justify-center text-emerald-300">
              <Sparkles className="w-5 h-5 animate-pulse" />
            </div>
            <div>
              <div className="flex items-center gap-1.5">
                <h3 className="font-black text-sm">Ask AI Mentor (சந்தேகம் கேள்)</h3>
                <span className="text-[9px] font-black uppercase bg-emerald-400 text-slate-950 px-1.5 py-0.5 rounded">
                  Free Tier
                </span>
              </div>
              <p className="text-[11px] text-emerald-200/80">
                Q#{question.question_number} • {question.exam_name || 'TNPSC'}
              </p>
            </div>
          </div>

          <button
            onClick={onClose}
            className="w-8 h-8 rounded-full bg-white/10 hover:bg-white/20 flex items-center justify-center text-white transition-colors"
          >
            <X className="w-4 h-4" />
          </button>
        </div>

        {/* 4 One-Click Prompt Buttons */}
        <div className="p-3.5 bg-slate-50 border-b border-slate-200 space-y-2">
          <span className="text-[10px] font-black uppercase text-slate-400 tracking-wider block">
            1-Click Guided Prompts (Zero-Cost Cached):
          </span>
          <div className="grid grid-cols-2 gap-2 text-xs">
            <button
              onClick={() => handleAskDoubt('simple_tamil')}
              className={`p-2.5 rounded-xl border text-left font-bold transition-all flex items-center gap-2 ${
                activeDoubtType === 'simple_tamil'
                  ? 'bg-emerald-700 text-white border-emerald-700 shadow-2xs'
                  : 'bg-white border-slate-200 text-slate-700 hover:bg-slate-100'
              }`}
            >
              <MessageSquare className="w-3.5 h-3.5 shrink-0" />
              <span className="text-[11px] leading-tight">எளிய தமிழில் விளக்கம்</span>
            </button>

            <button
              onClick={() => handleAskDoubt('shortcut_trick')}
              className={`p-2.5 rounded-xl border text-left font-bold transition-all flex items-center gap-2 ${
                activeDoubtType === 'shortcut_trick'
                  ? 'bg-emerald-700 text-white border-emerald-700 shadow-2xs'
                  : 'bg-white border-slate-200 text-slate-700 hover:bg-slate-100'
              }`}
            >
              <Zap className="w-3.5 h-3.5 shrink-0 text-amber-400" />
              <span className="text-[11px] leading-tight">10s குறுக்குவழி யுக்தி</span>
            </button>

            <button
              onClick={() => handleAskDoubt('why_not_others')}
              className={`p-2.5 rounded-xl border text-left font-bold transition-all flex items-center gap-2 ${
                activeDoubtType === 'why_not_others'
                  ? 'bg-emerald-700 text-white border-emerald-700 shadow-2xs'
                  : 'bg-white border-slate-200 text-slate-700 hover:bg-slate-100'
              }`}
            >
              <HelpCircle className="w-3.5 h-3.5 shrink-0 text-rose-400" />
              <span className="text-[11px] leading-tight">மற்ற தெரிவுகள் ஏன் தவறு?</span>
            </button>

            <button
              onClick={() => handleAskDoubt('samacheer_ref')}
              className={`p-2.5 rounded-xl border text-left font-bold transition-all flex items-center gap-2 ${
                activeDoubtType === 'samacheer_ref'
                  ? 'bg-emerald-700 text-white border-emerald-700 shadow-2xs'
                  : 'bg-white border-slate-200 text-slate-700 hover:bg-slate-100'
              }`}
            >
              <BookOpen className="w-3.5 h-3.5 shrink-0 text-indigo-400" />
              <span className="text-[11px] leading-tight">சமச்சீர் புத்தகக் குறிப்பு</span>
            </button>
          </div>
        </div>

        {/* Response Body */}
        <div className="flex-1 p-4 sm:p-5 overflow-y-auto space-y-4">
          {/* Question Summary Bar */}
          <div className="p-3 bg-slate-100 rounded-xl text-xs space-y-1">
            <span className="text-[10px] font-mono font-bold text-slate-400 uppercase">Selected Question:</span>
            <p className="font-semibold text-slate-800 line-clamp-2">
              {question.question_stem_ta || question.question_stem_en}
            </p>
            <div className="text-[10px] font-bold text-emerald-800 flex items-center gap-1 pt-0.5">
              <span>Official Answer:</span>
              <span className="font-mono bg-emerald-100 px-1.5 py-0.2 rounded border border-emerald-300">
                Option {question.correct_answer}
              </span>
            </div>
          </div>

          {/* Loading Indicator */}
          {loading && (
            <div className="py-12 flex flex-col items-center justify-center space-y-3 text-slate-400">
              <Sparkles className="w-8 h-8 text-emerald-600 animate-spin" />
              <p className="text-xs font-semibold animate-pulse">
                Consulting Gemini Flash-Lite & checking global mentor cache...
              </p>
            </div>
          )}

          {/* Empty State before trigger */}
          {!loading && !doubtResult && (
            <div className="py-12 text-center text-slate-400 space-y-2">
              <Sparkles className="w-10 h-10 mx-auto text-emerald-600/60" />
              <h4 className="font-bold text-sm text-slate-700">Choose a Question to Ask</h4>
              <p className="text-xs max-w-xs mx-auto text-slate-500">
                Click any of the 4 prompt presets above or type a custom question below to get an instant explanation.
              </p>
            </div>
          )}

          {/* Render Result */}
          {!loading && doubtResult && (
            <div className="space-y-4 animate-fadeIn">
              {/* Cache & Model Status Pill */}
              <div className="flex items-center justify-between text-xs pb-2 border-b border-slate-100">
                {doubtResult.source === 'cache' ? (
                  <span className="px-2 py-0.5 rounded-full bg-emerald-100 text-emerald-900 font-bold text-[10px] flex items-center gap-1 border border-emerald-300">
                    <ShieldCheck className="w-3 h-3 text-emerald-700" />
                    ⚡ Global Mentor Cache (0ms • $0 Cost)
                  </span>
                ) : (
                  <span className="px-2 py-0.5 rounded-full bg-purple-100 text-purple-900 font-bold text-[10px] flex items-center gap-1 border border-purple-300">
                    <Sparkles className="w-3 h-3 text-purple-700" />
                    ✨ Synthesized by Gemini Flash-Lite
                  </span>
                )}

                <button
                  onClick={handleCopy}
                  className="text-slate-400 hover:text-slate-800 text-[11px] font-bold flex items-center gap-1"
                >
                  {copied ? <Check className="w-3 h-3 text-emerald-600" /> : <Copy className="w-3 h-3" />}
                  <span>{copied ? 'Copied' : 'Copy Answer'}</span>
                </button>
              </div>

              {/* Title & Summary */}
              <div className="space-y-1">
                <h4 className="font-black text-sm text-slate-900">
                  {doubtResult.response?.title}
                </h4>
                {doubtResult.response?.summary && (
                  <p className="text-xs font-semibold text-emerald-900 bg-emerald-50 p-2.5 rounded-lg border border-emerald-200">
                    {doubtResult.response.summary}
                  </p>
                )}
              </div>

              {/* Content by Doubt Type */}
              {activeDoubtType === 'why_not_others' && doubtResult.response?.options_analysis ? (
                <div className="space-y-2 pt-1">
                  <span className="text-[11px] font-black uppercase text-slate-400 tracking-wider block">
                    Distractor Trap Diagnosis:
                  </span>
                  {doubtResult.response.options_analysis.map((opt: any) => (
                    <div
                      key={opt.letter}
                      className="p-3 rounded-xl border border-rose-200 bg-rose-50/50 text-xs space-y-1"
                    >
                      <div className="flex items-center gap-1.5 font-black text-rose-900">
                        <span className="w-5 h-5 rounded bg-rose-200 flex items-center justify-center text-[10px]">
                          {opt.letter}
                        </span>
                        <span>{opt.text}</span>
                      </div>
                      <p className="text-slate-700 pl-6 leading-relaxed">
                        {opt.why_wrong}
                      </p>
                    </div>
                  ))}
                  {doubtResult.response.option_e_note && (
                    <p className="text-[11px] text-slate-500 italic p-2 bg-slate-50 rounded-lg">
                      {doubtResult.response.option_e_note}
                    </p>
                  )}
                </div>
              ) : activeDoubtType === 'shortcut_trick' && doubtResult.response?.elimination_steps ? (
                <div className="space-y-2 pt-1">
                  <div className="p-3 rounded-xl bg-amber-50 border border-amber-300 text-xs space-y-2">
                    <span className="font-black text-amber-900 block flex items-center gap-1">
                      <Zap className="w-3.5 h-3.5 text-amber-600" />
                      10-Second Speed Elimination Steps:
                    </span>
                    <ul className="space-y-1.5 text-slate-800 list-disc list-inside">
                      {doubtResult.response.elimination_steps.map((step: string, idx: number) => (
                        <li key={idx} className="leading-relaxed font-medium">
                          {step}
                        </li>
                      ))}
                    </ul>
                  </div>
                </div>
              ) : (
                <div className="prose prose-slate max-w-none text-xs leading-relaxed whitespace-pre-line text-slate-800">
                  <MathView
                    content={
                      doubtResult.response?.explanation_ta ||
                      doubtResult.response?.explanation_en ||
                      doubtResult.response?.reference_notes ||
                      ''
                    }
                  />
                </div>
              )}

              {/* Pedagogical Tip */}
              {doubtResult.response?.pedagogical_tip && (
                <div className="p-3 rounded-xl bg-slate-100 border border-slate-200 text-xs text-slate-700 font-semibold flex items-center gap-2">
                  <span>{doubtResult.response.pedagogical_tip}</span>
                </div>
              )}
            </div>
          )}
        </div>

        {/* Custom Question Input Footer */}
        <div className="p-3 sm:p-4 bg-slate-50 border-t border-slate-200">
          <form
            onSubmit={(e) => {
              e.preventDefault();
              if (customQuestion.trim()) {
                handleAskDoubt(activeDoubtType, customQuestion.trim());
                setCustomQuestion('');
              }
            }}
            className="flex items-center gap-2"
          >
            <input
              type="text"
              value={customQuestion}
              onChange={(e) => setCustomQuestion(e.target.value)}
              placeholder="Ask custom doubt (e.g. 'Can you explain the formula?')..."
              className="flex-1 bg-white border border-slate-300 rounded-xl px-3 py-2 text-xs text-slate-900 placeholder-slate-400 focus:outline-none focus:border-emerald-600"
            />
            <button
              type="submit"
              disabled={loading || !customQuestion.trim()}
              className="p-2 rounded-xl bg-emerald-700 hover:bg-emerald-800 text-white disabled:opacity-40 transition-colors shadow-2xs"
            >
              <Send className="w-4 h-4" />
            </button>
          </form>
        </div>
      </div>
    </div>
  );
}
