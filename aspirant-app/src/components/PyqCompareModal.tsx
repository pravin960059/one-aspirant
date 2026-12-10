'use client';

import React from 'react';
import { Flame, X, ArrowRight, CheckCircle2, History, Scale } from 'lucide-react';
import { Question } from '@/types';
import { MathView } from './MathView';

interface PyqCompareModalProps {
  isOpen: boolean;
  onClose: () => void;
  currentQuestion: Question;
}

export function PyqCompareModal({ isOpen, onClose, currentQuestion }: PyqCompareModalProps) {
  if (!isOpen) return null;

  const instances = currentQuestion.duplicate_instances || [];
  const examNames = currentQuestion.repeated_in || currentQuestion.duplicate_exam_names || [];

  return (
    <div className="fixed inset-0 z-50 bg-slate-900/60 backdrop-blur-xs flex items-center justify-center p-4 overflow-y-auto">
      <div className="bg-white rounded-2xl max-w-3xl w-full shadow-2xl border border-slate-200 overflow-hidden flex flex-col my-8 animate-fadeIn">
        {/* Header */}
        <div className="bg-gradient-to-r from-amber-500 via-orange-500 to-rose-600 text-white p-4 sm:p-5 flex items-center justify-between">
          <div className="flex items-center gap-3">
            <div className="w-10 h-10 rounded-xl bg-white/20 backdrop-blur-md flex items-center justify-center text-white shadow-inner">
              <Flame className="w-6 h-6 fill-amber-200 text-white animate-pulse" />
            </div>
            <div>
              <div className="flex items-center gap-2">
                <h3 className="font-black text-base sm:text-lg">Cross-Year Repeated PYQ Analysis</h3>
                <span className="text-[10px] font-black uppercase tracking-wider px-2 py-0.5 rounded-full bg-white text-orange-700">
                  {currentQuestion.asked_count || examNames.length}x Repeated
                </span>
              </div>
              <p className="text-xs text-amber-100 mt-0.5">
                TNPSC recurrent question pattern across official past papers.
              </p>
            </div>
          </div>
          <button
            onClick={onClose}
            className="w-8 h-8 rounded-full bg-black/20 hover:bg-black/40 flex items-center justify-center text-white transition-colors"
          >
            <X className="w-4 h-4" />
          </button>
        </div>

        {/* Exam Badges Summary Bar */}
        <div className="bg-amber-50 border-b border-amber-200 px-5 py-3 flex flex-wrap items-center gap-2 text-xs">
          <span className="font-bold text-amber-900 flex items-center gap-1">
            <History className="w-3.5 h-3.5 text-amber-700" />
            Appeared In Official Exams:
          </span>
          {examNames.map((exam, idx) => (
            <span
              key={idx}
              className="px-2.5 py-1 rounded-md bg-white border border-amber-300 text-amber-900 font-bold text-[11px] shadow-2xs"
            >
              {exam}
            </span>
          ))}
        </div>

        {/* Modal Body: Comparison View */}
        <div className="p-5 sm:p-6 space-y-5 overflow-y-auto max-h-[70vh]">
          {/* Section: Active Question */}
          <div className="p-4 rounded-xl border-2 border-emerald-500 bg-emerald-50/40 space-y-2">
            <div className="flex items-center justify-between">
              <span className="text-[10px] font-black uppercase tracking-wider bg-emerald-700 text-white px-2 py-0.5 rounded-md">
                Current Question • {currentQuestion.exam_name || currentQuestion.exam_id} (Q#{currentQuestion.question_number})
              </span>
              <span className="text-[11px] font-bold text-emerald-800">
                Correct Key: <strong className="font-mono text-sm">{currentQuestion.correct_answer}</strong>
              </span>
            </div>
            <div className="text-slate-900 font-semibold text-sm leading-relaxed pt-1">
              <MathView content={currentQuestion.question_stem_ta || currentQuestion.question_stem_en} />
            </div>
            {currentQuestion.question_stem_en && currentQuestion.question_stem_ta !== currentQuestion.question_stem_en && (
              <p className="text-xs text-slate-500 italic pt-1 border-t border-emerald-100">
                {currentQuestion.question_stem_en}
              </p>
            )}
          </div>

          {/* Evolution Note */}
          <div className="flex items-center gap-2 text-xs font-bold text-amber-800 bg-amber-100/70 p-3 rounded-lg border border-amber-200">
            <Scale className="w-4 h-4 text-amber-700 shrink-0" />
            <span>
              TNPSC Pattern Insight: Notice how the core concept and numerical parameters were preserved while phrasing or variables were varied between exam editions.
            </span>
          </div>

          {/* Section: Sister Cross-Year Instances */}
          <div className="space-y-3">
            <h4 className="text-xs font-black uppercase text-slate-500 tracking-wider">
              Variant Appearances in Other Exams:
            </h4>

            {instances.length > 0 ? (
              instances.map((inst, idx) => (
                <div
                  key={idx}
                  className="p-4 rounded-xl border border-slate-200 bg-slate-50/70 space-y-2 hover:border-slate-300 transition-colors"
                >
                  <div className="flex items-center justify-between">
                    <span className="text-[11px] font-black text-slate-700">
                      🏛️ {inst.exam_name} (Q#{inst.question_number})
                    </span>
                    <span className="text-[10px] font-mono font-bold bg-slate-200 text-slate-800 px-2 py-0.5 rounded">
                      Answer: {inst.correct_answer}
                    </span>
                  </div>

                  <div className="text-slate-900 font-medium text-xs leading-relaxed">
                    <MathView content={inst.stem_ta || inst.stem_en} />
                  </div>

                  {inst.stem_en && inst.stem_ta !== inst.stem_en && (
                    <p className="text-[11px] text-slate-500 italic pt-1 border-t border-slate-200">
                      {inst.stem_en}
                    </p>
                  )}
                </div>
              ))
            ) : (
              <p className="text-xs text-slate-400 italic">No direct variant text available.</p>
            )}
          </div>
        </div>

        {/* Footer */}
        <div className="bg-slate-50 border-t border-slate-200 p-4 flex items-center justify-between text-xs">
          <span className="text-slate-500">
            High-yield repeated questions have an <strong>80%+ likelihood</strong> of appearing in future TNPSC groups.
          </span>
          <button
            onClick={onClose}
            className="px-4 py-2 bg-slate-900 hover:bg-slate-800 text-white font-bold rounded-xl transition-all shadow-2xs"
          >
            Understood (புரிந்தது)
          </button>
        </div>
      </div>
    </div>
  );
}
