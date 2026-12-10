'use client';

import React, { useEffect, useMemo, useState } from 'react';

interface ContentShieldProps {
  children: React.ReactNode;
  className?: string;
  userId?: string;
  userPhone?: string;
  userEmail?: string;
  watermarkMode?: 'none' | 'subtle' | 'inline-honeypot';
}

/**
 * Encodes a user identifier string into a sequence of invisible zero-width characters.
 * \u200B = Zero-Width Space (binary '0')
 * \u200C = Zero-Width Non-Joiner (binary '1')
 * \u200D = Zero-Width Joiner (delimiter)
 */
export function generateZeroWidthWatermark(identifier: string): string {
  if (!identifier) identifier = 'aspirant_session';
  let binary = '';
  for (let i = 0; i < identifier.length; i++) {
    const binChar = identifier.charCodeAt(i).toString(2).padStart(8, '0');
    binary += binChar;
  }
  let zeroWidthStr = '\u200D'; // Delimiter start
  for (let i = 0; i < binary.length; i++) {
    zeroWidthStr += binary[i] === '0' ? '\u200B' : '\u200C';
  }
  zeroWidthStr += '\u200D'; // Delimiter end
  return zeroWidthStr;
}

/**
 * Injects invisible zero-width honeypot characters into a string between words.
 */
export function injectZeroWidthWatermark(text: string, identifier: string): string {
  if (!text || typeof text !== 'string') return text;
  const watermark = generateZeroWidthWatermark(identifier);
  const words = text.split(' ');
  if (words.length <= 3) {
    return text + watermark;
  }
  // Inject watermark after the 3rd word
  words[2] = words[2] + watermark;
  return words.join(' ');
}

/**
 * Client-Side Content DRM & Anti-Copy Shield Component
 * - Disables user-select, drag, cut, copy, right-click context menu
 * - Blocks dev shortcuts (F12, Ctrl+U, Ctrl+S, Ctrl+P, Ctrl+C, Ctrl+Shift+I/J/C)
 * - Injects invisible honeypot elements with traceable digital watermark
 * - Renders @media print protection preventing "Print to PDF" theft
 */
export const ContentShield: React.FC<ContentShieldProps> = ({
  children,
  className = '',
  userId = 'aspirant-user',
  userPhone,
  userEmail,
  watermarkMode = 'inline-honeypot'
}) => {
  const [isClient, setIsClient] = useState(false);

  useEffect(() => {
    setIsClient(true);

    // Global keyboard listener to prevent inspect / copy / print shortcuts
    const handleKeyDown = (e: KeyboardEvent) => {
      const isCtrlOrMeta = e.ctrlKey || e.metaKey;

      // F12 -> DevTools
      if (e.key === 'F12') {
        e.preventDefault();
        e.stopPropagation();
        return false;
      }

      // Ctrl/Cmd + Shift + I / J / C -> DevTools Inspect
      if (isCtrlOrMeta && e.shiftKey && ['I', 'J', 'C', 'i', 'j', 'c'].includes(e.key)) {
        e.preventDefault();
        e.stopPropagation();
        return false;
      }

      // Ctrl/Cmd + U -> View Source
      if (isCtrlOrMeta && (e.key === 'u' || e.key === 'U')) {
        e.preventDefault();
        e.stopPropagation();
        return false;
      }

      // Ctrl/Cmd + S -> Save Page
      if (isCtrlOrMeta && (e.key === 's' || e.key === 'S')) {
        e.preventDefault();
        e.stopPropagation();
        return false;
      }

      // Ctrl/Cmd + P -> Print to PDF
      if (isCtrlOrMeta && (e.key === 'p' || e.key === 'P')) {
        e.preventDefault();
        e.stopPropagation();
        return false;
      }

      // Ctrl/Cmd + C -> Copy content
      if (isCtrlOrMeta && (e.key === 'c' || e.key === 'C')) {
        // If inside shield, block copy
        const activeEl = document.activeElement;
        const isInput = activeEl?.tagName === 'INPUT' || activeEl?.tagName === 'TEXTAREA';
        if (!isInput) {
          e.preventDefault();
          e.stopPropagation();
          return false;
        }
      }
    };

    window.addEventListener('keydown', handleKeyDown, { capture: true });
    return () => {
      window.removeEventListener('keydown', handleKeyDown, { capture: true });
    };
  }, []);

  const maskedIdentifier = useMemo(() => {
    if (userEmail) {
      const [name, domain] = userEmail.split('@');
      return `${name.slice(0, 2)}***@${domain || 'aspirant.in'}`;
    }
    if (userPhone) {
      return `${userPhone.slice(0, 2)}***${userPhone.slice(-3)}`;
    }
    return `ASPIRANT-${userId.slice(0, 6)}`;
  }, [userId, userEmail, userPhone]);

  const zeroWidthMark = useMemo(() => {
    return generateZeroWidthWatermark(maskedIdentifier);
  }, [maskedIdentifier]);

  return (
    <div
      className={`content-shield-protected relative select-none ${className}`}
      style={{
        WebkitUserSelect: 'none',
        MozUserSelect: 'none',
        msUserSelect: 'none',
        userSelect: 'none',
        WebkitTouchCallout: 'none'
      }}
      onContextMenu={(e) => {
        e.preventDefault();
        e.stopPropagation();
        return false;
      }}
      onCopy={(e) => {
        e.preventDefault();
        e.stopPropagation();
        return false;
      }}
      onCut={(e) => {
        e.preventDefault();
        e.stopPropagation();
        return false;
      }}
      onDragStart={(e) => {
        e.preventDefault();
        e.stopPropagation();
        return false;
      }}
    >
      {/* Print Shield: completely hides content when attempting Print to PDF */}
      <style
        dangerouslySetInnerHTML={{
          __html: `
            @media print {
              body {
                display: none !important;
                visibility: hidden !important;
              }
              .content-shield-protected {
                display: none !important;
              }
            }
          `
        }}
      />

      {/* Invisible Zero-Width Honeypot Trace Element */}
      {watermarkMode === 'inline-honeypot' && (
        <span
          aria-hidden="true"
          className="sr-only-honeypot pointer-events-none absolute w-0 h-0 opacity-0 overflow-hidden text-[0px] leading-none"
          style={{ position: 'absolute', width: 0, height: 0, overflow: 'hidden' }}
        >
          {zeroWidthMark}
          {` [TNPSC-ASPIRANT-DRM-WATERMARK:ID#${maskedIdentifier}] `}
          {zeroWidthMark}
        </span>
      )}

      {children}
    </div>
  );
};

/**
 * HoneypotText: Wraps plain text and automatically embeds zero-width honeypot
 * characters between words for forensic tracing if text is copied from DevTools DOM.
 */
export const HoneypotText: React.FC<{
  text: string;
  identifier?: string;
  className?: string;
}> = ({ text, identifier = 'aspirant', className = '' }) => {
  const watermarkedText = useMemo(() => {
    return injectZeroWidthWatermark(text, identifier);
  }, [text, identifier]);

  return <span className={className}>{watermarkedText}</span>;
};

/**
 * DiagramWatermark: Renders an SVG canvas watermark pattern at 6% opacity
 * across diagram images displaying the aspirant's masked phone/email ID.
 */
export const DiagramWatermark: React.FC<{
  userText?: string;
  className?: string;
}> = ({ userText = 'TNPSC 1% Aspirant • Protected', className = '' }) => {
  return (
    <div
      aria-hidden="true"
      className={`absolute inset-0 pointer-events-none select-none overflow-hidden rounded-lg z-10 ${className}`}
      style={{
        opacity: 0.06,
        mixBlendMode: 'multiply'
      }}
    >
      <svg
        className="w-full h-full"
        xmlns="http://www.w3.org/2000/svg"
        width="100%"
        height="100%"
      >
        <defs>
          <pattern
            id="diagram-watermark-pattern"
            width="220"
            height="120"
            patternUnits="userSpaceOnUse"
            patternTransform="rotate(-25)"
          >
            <text
              x="10"
              y="40"
              fill="#000000"
              fontSize="12"
              fontWeight="900"
              fontFamily="monospace"
              letterSpacing="1"
            >
              {userText}
            </text>
            <text
              x="50"
              y="90"
              fill="#000000"
              fontSize="10"
              fontWeight="700"
              fontFamily="sans-serif"
            >
              DO NOT DISTRIBUTE
            </text>
          </pattern>
        </defs>
        <rect width="100%" height="100%" fill="url(#diagram-watermark-pattern)" />
      </svg>
    </div>
  );
};
