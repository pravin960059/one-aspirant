'use client';

import React from 'react';
import { MathView } from './MathView';

interface MatchQuestionViewProps {
  stem: string;
  langMode?: 'ta' | 'en' | 'both';
  className?: string;
}

interface ParsedMatch {
  intro: string;
  colA: string[];
  colB: string[];
}

interface ParsedAssertionReason {
  intro: string;
  assertionLabel: string;
  assertionText: string;
  reasonLabel: string;
  reasonText: string;
}

interface ParsedStatements {
  intro: string;
  items: { badge: string; text: string }[];
  outro: string;
}

export function parseMatchQuestion(stem: string): ParsedMatch | null {
  if (!stem) return null;

  const lines = stem.split('\n').map(l => l.trim()).filter(Boolean);

  // Pattern 1: Inline dash "(a) Item - 1. Description"
  const inlineMatch = lines.filter(l => /^\([a-dA-D]\).*?[-–—]\s*\d+\./.test(l));
  if (inlineMatch.length >= 2) {
    const intro = lines.filter(l => !/^\([a-dA-D]\).*?[-–—]\s*\d+\./.test(l)).join('\n');
    const colA: string[] = [];
    const colB: string[] = [];

    inlineMatch.forEach(l => {
      const parts = l.split(/[-–—]\s*(?=\d+\.)/);
      if (parts.length === 2) {
        colA.push(parts[0].trim());
        colB.push(parts[1].trim());
      } else {
        colA.push(l);
      }
    });

    return { intro, colA, colB };
  }

  // Pattern 2: (a)..(d) items block followed by 1..4 items block
  const alphaLines = lines.filter(l => /^\([a-dA-D]\)/.test(l));
  const numLines = lines.filter(l => /^\d+[\.\)]/.test(l));

  if (alphaLines.length >= 2 && numLines.length >= 2) {
    const intro = lines
      .filter(l => !/^\([a-dA-D]\)/.test(l) && !/^\d+[\.\)]/.test(l) && !l.includes('பட்டியல்') && !l.toLowerCase().includes('list'))
      .join('\n');

    return {
      intro,
      colA: alphaLines,
      colB: numLines
    };
  }

  return null;
}

function parseAssertionReason(stem: string): ParsedAssertionReason | null {
  if (!stem) return null;
  const arMatch = stem.match(
    /([\s\S]*?)(Assertion\s*\[?A\]?|கூற்று\s*\[?A\]?)\s*[:：]\s*([\s\S]*?)\s+(Reason\s*\[?R\]?|காரணம்\s*\[?R\]?)\s*[:：]\s*([\s\S]*)/i
  );
  if (!arMatch) return null;
  return {
    intro: arMatch[1].trim(),
    assertionLabel: arMatch[2].trim(),
    assertionText: arMatch[3].trim(),
    reasonLabel: arMatch[4].trim(),
    reasonText: arMatch[5].trim()
  };
}

function parseStatements(stem: string): ParsedStatements | null {
  if (!stem) return null;
  const lines = stem.split('\n').map(l => l.trim()).filter(Boolean);
  const stmtRegex = /^(\(\d+\)|\([a-dA-D]\)|\([ivxIVX]+\)|\d+\.)\s+(.+)$/;

  const items: { badge: string; text: string }[] = [];
  const introLines: string[] = [];
  const outroLines: string[] = [];

  for (const line of lines) {
    const m = line.match(stmtRegex);
    if (m) {
      items.push({ badge: m[1].replace(/[().]/g, ''), text: m[2].trim() });
    } else if (items.length === 0) {
      introLines.push(line);
    } else {
      outroLines.push(line);
    }
  }

  if (items.length >= 2) {
    return {
      intro: introLines.join('\n'),
      items,
      outro: outroLines.join('\n')
    };
  }
  return null;
}

export const MatchQuestionView: React.FC<MatchQuestionViewProps> = ({
  stem,
  langMode = 'ta',
  className = ''
}) => {
  // 1. Match the Following (2-Column Grid)
  const parsedMatch = parseMatchQuestion(stem);
  if (parsedMatch) {
    const maxLen = Math.max(parsedMatch.colA.length, parsedMatch.colB.length);
    const rows = Array.from({ length: maxLen }, (_, i) => ({
      a: parsedMatch.colA[i] || '',
      b: parsedMatch.colB[i] || ''
    }));

    return (
      <div className={`space-y-4 ${className}`}>
        {parsedMatch.intro && (
          <div className="font-medium text-slate-800 leading-[1.85] text-[15px] sm:text-[17px] whitespace-pre-line">
            <MathView content={parsedMatch.intro} />
          </div>
        )}

        <div className="border border-emerald-200/90 rounded-2xl overflow-hidden bg-white shadow-2xs">
          <div className="grid grid-cols-2 bg-[#ecfdf5] border-b border-emerald-200/90 text-xs sm:text-sm font-semibold text-emerald-950 px-4 py-3">
            <span className="flex items-center gap-1.5">
              <span className="w-2 h-2 rounded-full bg-emerald-600" />
              <span>{langMode === 'ta' ? 'பட்டியல் I (List I)' : 'List I'}</span>
            </span>
            <span className="flex items-center gap-1.5 pl-2 border-l border-emerald-200">
              <span className="w-2 h-2 rounded-full bg-teal-600" />
              <span>{langMode === 'ta' ? 'பட்டியல் II (List II)' : 'List II'}</span>
            </span>
          </div>

          <div className="divide-y divide-slate-100">
            {rows.map((row, idx) => (
              <div
                key={idx}
                className="grid grid-cols-2 text-xs sm:text-sm leading-relaxed text-slate-800 hover:bg-emerald-50/30 transition-colors"
              >
                <div className="p-3 sm:p-3.5 pr-2 font-medium break-words">
                  <MathView content={row.a} />
                </div>
                <div className="p-3 sm:p-3.5 pl-3 border-l border-slate-100 font-normal text-slate-700 break-words">
                  <MathView content={row.b} />
                </div>
              </div>
            ))}
          </div>
        </div>
      </div>
    );
  }

  // 2. Assertion & Reason Question (Distinct A & R Blocks)
  const parsedAR = parseAssertionReason(stem);
  if (parsedAR) {
    return (
      <div className={`space-y-3.5 ${className}`}>
        {parsedAR.intro && (
          <div className="text-xs sm:text-sm font-medium text-emerald-800 bg-[#ecfdf5] border border-emerald-200/80 px-3 py-1.5 rounded-lg inline-block">
            <MathView content={parsedAR.intro} />
          </div>
        )}
        <div className="space-y-2.5">
          <div className="p-3.5 sm:p-4 rounded-xl bg-slate-50/90 border border-slate-200/90 flex items-start gap-3">
            <span className="px-2 py-0.5 rounded-md bg-emerald-700 text-white text-xs font-semibold shrink-0 mt-0.5">
              A
            </span>
            <div className="text-[15px] sm:text-[16px] leading-[1.75] text-slate-800">
              <span className="font-semibold text-slate-900 mr-1.5">{parsedAR.assertionLabel}:</span>
              <MathView content={parsedAR.assertionText} />
            </div>
          </div>
          <div className="p-3.5 sm:p-4 rounded-xl bg-slate-50/90 border border-slate-200/90 flex items-start gap-3">
            <span className="px-2 py-0.5 rounded-md bg-teal-700 text-white text-xs font-semibold shrink-0 mt-0.5">
              R
            </span>
            <div className="text-[15px] sm:text-[16px] leading-[1.75] text-slate-800">
              <span className="font-semibold text-slate-900 mr-1.5">{parsedAR.reasonLabel}:</span>
              <MathView content={parsedAR.reasonText} />
            </div>
          </div>
        </div>
      </div>
    );
  }

  // 3. Numbered / Lettered Statements Question (1, 2, 3, 4 / a, b, c / i, ii, iii)
  const parsedStmts = parseStatements(stem);
  if (parsedStmts) {
    return (
      <div className={`space-y-3.5 ${className}`}>
        {parsedStmts.intro && (
          <div className="font-medium text-slate-900 leading-[1.8] text-[15px] sm:text-[17px] whitespace-pre-line">
            <MathView content={parsedStmts.intro} />
          </div>
        )}

        <div className="space-y-2 pl-1 sm:pl-2">
          {parsedStmts.items.map((item, idx) => (
            <div
              key={idx}
              className="flex items-start gap-2.5 p-2.5 sm:p-3 rounded-xl bg-slate-50/80 border border-slate-200/70 text-sm sm:text-[15px] leading-relaxed text-slate-800"
            >
              <span className="w-6 h-6 rounded-md bg-emerald-100 text-emerald-900 text-xs font-semibold flex items-center justify-center shrink-0 mt-0.5">
                {item.badge}
              </span>
              <div className="flex-1 min-w-0 font-normal">
                <MathView content={item.text} />
              </div>
            </div>
          ))}
        </div>

        {parsedStmts.outro && (
          <div className="font-medium text-slate-900 leading-[1.8] text-[15px] sm:text-[16px] pt-1 whitespace-pre-line">
            <MathView content={parsedStmts.outro} />
          </div>
        )}
      </div>
    );
  }

  // 4. Standard Question (Preserve newlines cleanly)
  return (
    <div className={`whitespace-pre-line leading-[1.85] ${className}`}>
      <MathView content={stem} />
    </div>
  );
};
