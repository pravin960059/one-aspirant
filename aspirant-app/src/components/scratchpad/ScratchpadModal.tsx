'use client';

import React, { useState, useEffect } from 'react';
import { X, Maximize2, Minimize2, Pencil, Sparkles, Move } from 'lucide-react';
import { ScratchpadCanvas } from './ScratchpadCanvas';

interface ScratchpadModalProps {
  isOpen: boolean;
  onClose: () => void;
  initialQuestionStem?: string;
  questionContext?: {
    questionNumber?: number;
    examName?: string;
    stem?: string;
  };
  langMode?: 'ta' | 'en' | 'both';
}

export function ScratchpadModal({
  isOpen,
  onClose,
  initialQuestionStem,
  questionContext,
  langMode = 'en'
}: ScratchpadModalProps) {
  const [isFullscreen, setIsFullscreen] = useState<boolean>(false);

  // Close on Escape key
  useEffect(() => {
    const handleKeyDown = (e: KeyboardEvent) => {
      if (e.key === 'Escape' && isOpen) {
        onClose();
      }
    };
    window.addEventListener('keydown', handleKeyDown);
    return () => window.removeEventListener('keydown', handleKeyDown);
  }, [isOpen, onClose]);

  if (!isOpen) return null;

  return (
    <div
      id="scratchpad-modal-overlay"
      className="fixed inset-0 z-50 bg-slate-950/70 backdrop-blur-xs flex items-center justify-center p-2 sm:p-4 animate-fadeIn"
    >
      <div
        className={`bg-white rounded-2xl shadow-2xl border border-slate-200 overflow-hidden flex flex-col transition-all duration-200 ${
          isFullscreen
            ? 'w-full h-full rounded-none sm:rounded-2xl'
            : 'w-full max-w-4xl h-[88vh] sm:h-[82vh]'
        }`}
      >
        {/* Header Bar (Pale Green Theme) */}
        <div className="px-4 py-2.5 bg-[#ecfdf5] text-slate-900 flex items-center justify-between border-b border-emerald-200 shrink-0">
          <div className="flex items-center gap-2">
            <div className="w-7 h-7 rounded-lg bg-emerald-600 flex items-center justify-center text-white">
              <Pencil className="w-4 h-4" />
            </div>
            <div>
              <h3 className="font-bold text-sm text-slate-900 flex items-center gap-2">
                <span>
                  {langMode === 'ta'
                    ? '1% வரைபலகை (Digital Scratchpad)'
                    : '1% Rough Work & Digital Scratchpad'}
                </span>
                <span className="text-[10px] uppercase font-black px-1.5 py-0.2 rounded bg-emerald-100 text-emerald-800 border border-emerald-300">
                  {questionContext?.questionNumber ? `Q#${questionContext.questionNumber}` : 'Unit 10 Live'}
                </span>
              </h3>
              <p className="text-[11px] text-emerald-800/80 leading-tight">
                {questionContext?.examName
                  ? `${questionContext.examName} • Rough work autosaved`
                  : 'Authentic civil services rough work paper • Auto-saved offline'}
              </p>
            </div>
          </div>

          <div className="flex items-center gap-1.5">
            <button
              type="button"
              onClick={() => setIsFullscreen(!isFullscreen)}
              className="p-1.5 rounded-lg text-emerald-800 hover:text-emerald-950 hover:bg-emerald-100 transition-colors"
              title={isFullscreen ? 'Exit Fullscreen' : 'Fullscreen'}
            >
              {isFullscreen ? <Minimize2 className="w-4 h-4" /> : <Maximize2 className="w-4 h-4" />}
            </button>
            <button
              type="button"
              onClick={onClose}
              id="close-scratchpad-btn"
              data-testid="close-scratchpad-btn"
              aria-label="Close Scratchpad"
              className="p-1.5 rounded-lg text-emerald-800 hover:text-emerald-950 hover:bg-emerald-100 transition-colors cursor-pointer"
              title="Close Scratchpad (Esc)"
            >
              <X className="w-5 h-5" />
            </button>
          </div>
        </div>

        {/* Scratchpad Body */}
        <div className="flex-1 w-full min-h-0">
          <ScratchpadCanvas
            initialQuestionStem={questionContext?.stem || initialQuestionStem}
            isFullscreen={isFullscreen}
            onToggleFullscreen={() => setIsFullscreen(!isFullscreen)}
            className="w-full h-full"
          />
        </div>
      </div>
    </div>
  );
}
