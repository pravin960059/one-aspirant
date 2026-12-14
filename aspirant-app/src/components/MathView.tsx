'use client';

import React, { useMemo } from 'react';
import katex from 'katex';

interface MathViewProps {
  content: string;
  className?: string;
}

function escHtml(s: string): string {
  return s
    .replace(/&/g, '&amp;')
    .replace(/</g, '&lt;')
    .replace(/>/g, '&gt;')
    .replace(/"/g, '&quot;')
    .replace(/'/g, '&#39;');
}

/**
 * Renders $...$ / $$...$$ math via KaTeX. All non-math text is HTML-escaped
 * first (P2/H6: previously raw content was injected via innerHTML, so any
 * imported/AI question containing markup would execute as stored XSS).
 * KaTeX runs with trust:false so math content cannot emit raw HTML either.
 */
export const MathView: React.FC<MathViewProps> = ({ content, className = '' }) => {
  const renderedHtml = useMemo(() => {
    if (!content) return '';

    const parts: string[] = [];
    const MATH_RE = /\$\$([\s\S]+?)\$\$|\$([^\$\n]+?)\$/g;
    let last = 0;
    let m: RegExpExecArray | null;
    while ((m = MATH_RE.exec(content)) !== null) {
      if (m.index > last) parts.push(escHtml(content.slice(last, m.index)));
      const isBlock = m[1] !== undefined;
      const math = (isBlock ? m[1] : m[2]).trim();
      try {
        parts.push(
          katex.renderToString(math, {
            displayMode: isBlock,
            throwOnError: false,
            trust: false,
          })
        );
      } catch {
        parts.push(escHtml(m[0]));
      }
      last = m.index + m[0].length;
    }
    if (last < content.length) parts.push(escHtml(content.slice(last)));
    return parts.join('');
  }, [content]);

  return (
    <span
      className={`prose-math ${className}`}
      dangerouslySetInnerHTML={{ __html: renderedHtml }}
    />
  );
};
