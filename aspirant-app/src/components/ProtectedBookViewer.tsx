'use client';

import React, { useState, useEffect } from 'react';
import {
  BookOpen,
  ChevronLeft,
  ChevronRight,
  Lock,
  ShieldCheck,
  FileText
  FileText,
  ZoomIn,
  ZoomOut,
  Maximize2,
  X,
  PenTool
} from 'lucide-react';
import { MathView } from './MathView';
import { QuestionPaperOverlay, PaperStroke } from './QuestionPaperOverlay';

export interface BookSourceItem {
  standard: string;
  subject: string;
  unit_title: string;
  page_numbers: string;
  curated_reference: string;
  pdf_url?: string;
  pages_ta?: string[];
  pages_en?: string[];
}

interface ProtectedBookViewerProps {
  topicTitle: string;
  subjectSlug?: string;
  sources: BookSourceItem[];
  notesMd?: string;
  langMode: 'en' | 'both' | 'ta';
  watermarkLabel?: string;
}

const SUBJECT_PDF_MAP: Record<string, { en: string; ta: string; label: string }> = {
  polity: {
    en: 'standard_10/social_science/english/std10_soc_en.pdf',
    ta: 'standard_10/social_science/tamil/std10_soc_ta.pdf',
    label: 'Std 10 Social Science (Civics)'
  },
  geography: {
    en: 'standard_10/social_science/english/std10_soc_en.pdf',
    ta: 'standard_10/social_science/tamil/std10_soc_ta.pdf',
    label: 'Std 10 Social Science (Geography)'
  },
  inm: {
    en: 'standard_10/social_science/english/std10_soc_en.pdf',
    ta: 'standard_10/social_science/tamil/std10_soc_ta.pdf',
    label: 'Std 10 Social Science (History)'
  },
  economics: {
    en: 'standard_10/social_science/english/std10_soc_en.pdf',
    ta: 'standard_10/social_science/tamil/std10_soc_ta.pdf',
    label: 'Std 10 Social Science (Economics)'
  },
  'tn-history': {
    en: 'standard_09/social_science/english/std09_soc_en.pdf',
    ta: 'standard_09/social_science/tamil/std09_soc_ta.pdf',
    label: 'Std 9 Social Science'
  },
  'tn-admin': {
    en: 'standard_09/social_science/english/std09_soc_en.pdf',
    ta: 'standard_09/social_science/tamil/std09_soc_ta.pdf',
    label: 'Std 9 Social Science'
  },
  'general-science': {
    en: 'standard_10/science/english/std10_sci_en.pdf',
    ta: 'standard_10/science/tamil/std10_sci_ta.pdf',
    label: 'Std 10 Science Textbook'
  },
  aptitude: {
    en: 'standard_10/mathematics/english/std10_mat_en.pdf',
    ta: 'standard_10/mathematics/tamil/std10_mat_ta.pdf',
    label: 'Std 10 Mathematics Textbook'
  },
  reasoning: {
    en: 'standard_08/mathematics/english/std08_mat_en.pdf',
    ta: 'standard_08/mathematics/tamil/std08_mat_ta.pdf',
    label: 'Std 8 Mathematics Textbook'
  },
  'general-tamil': {
    en: 'standard_10/social_science/tamil/std10_soc_ta.pdf',
    ta: 'standard_10/social_science/tamil/std10_soc_ta.pdf',
    label: 'Samacheer Tamil Reference'
  },
  'tn-culture': {
    en: 'standard_08/social_science/english/std08_soc_en.pdf',
    ta: 'standard_08/social_science/tamil/std08_soc_ta.pdf',
    label: 'Std 8 Social Science'
  }
};

/**
 * Non-downloadable, page-by-page protected textbook & notes reader for Pillar 3 (Sources).
 * Disables right-click context menu, text selection, drag, and browser PDF download toolbars.
 * Supports Zoom In/Out, Full-Screen + Exit, and Pen/Highlighter scribbling on pages.
 */
export const ProtectedBookViewer: React.FC<ProtectedBookViewerProps> = ({
  topicTitle,
  subjectSlug = 'polity',
  sources,
  notesMd = '',
  langMode,
  watermarkLabel = '1% Aspirant • Protected Copy'
}) => {
  const [selectedSourceIdx, setSelectedSourceIdx] = useState(0);
  const [currentPage, setCurrentPage] = useState(1);
  const [viewMode, setViewMode] = useState<'pages' | 'pdf'>('pdf');
  const [zoomPercent, setZoomPercent] = useState<number>(100);
  const [isFullscreen, setIsFullscreen] = useState<boolean>(false);
  const [isPenActive, setIsPenActive] = useState<boolean>(false);
  const [strokesMap, setStrokesMap] = useState<Record<string, PaperStroke[]>>({});

  const activeSource = sources[selectedSourceIdx] || sources[0];
  const mappedPdf = SUBJECT_PDF_MAP[subjectSlug] || SUBJECT_PDF_MAP.polity;
  const resolvedPdfUrl = activeSource?.pdf_url
    || `/api/sources/pdf?file=${encodeURIComponent(langMode === 'ta' ? mappedPdf.ta : mappedPdf.en)}`;

  // Build page-by-page book content from explicit pages, PDF, or split notes/citations
  const pages: { title: string; body: string }[] = React.useMemo(() => {
    if (!activeSource) {
      return [
        {
          title: topicTitle,
          body: notesMd || 'Samacheer Kalvi textbook extract for this topic is being curated.'
        }
      ];
    }

    const explicitPages = langMode === 'ta' ? activeSource.pages_ta : activeSource.pages_en;
    if (explicitPages && explicitPages.length > 0) {
      return explicitPages.map((p, idx) => ({
        title: `${activeSource.standard} • ${activeSource.unit_title} (Page ${idx + 1})`,
        body: p
      }));
    }

    // Split curated reference + topic notes into clean readable book pages
    const rawChunks = [
      `${activeSource.curated_reference}`,
      ...notesMd
        .split(/\n(?=###?\s|---)/g)
        .map(s => s.trim())
        .filter(Boolean)
    ].filter(Boolean);

    if (rawChunks.length === 0) {
      return [
        {
          title: `${activeSource.standard} • ${activeSource.unit_title}`,
          body: activeSource.curated_reference
        }
      ];
    }

    return rawChunks.map((chunk, idx) => ({
      title: `${activeSource.standard} • ${activeSource.unit_title}`,
      body: chunk,
      pageNum: idx + 1
    }));
  }, [activeSource, notesMd, langMode, topicTitle]);

  useEffect(() => {
    setCurrentPage(1);
  }, [selectedSourceIdx, topicTitle]);

  useEffect(() => {
    if (!isFullscreen) return;
    const onKeyDown = (e: KeyboardEvent) => {
      if (e.key === 'Escape') setIsFullscreen(false);
    };
    window.addEventListener('keydown', onKeyDown);
    return () => window.removeEventListener('keydown', onKeyDown);
  }, [isFullscreen]);

  const totalPages = viewMode === 'pdf' ? Math.max(pages.length, 25) : pages.length;
  const safePage = Math.min(Math.max(1, currentPage), totalPages);
  const pageData = pages[Math.min(safePage - 1, pages.length - 1)];
  const pageOverlayKey = `book-${subjectSlug}-${viewMode}-p${safePage}`;

  return (
  const renderBookContent = (fullscreenMode: boolean) => (
    <div
      className="rounded-2xl border border-emerald-200/90 bg-white shadow-xs overflow-hidden select-none"
      className={`${
        fullscreenMode
          ? 'w-full h-full max-w-6xl mx-auto rounded-2xl border border-emerald-200 bg-white shadow-2xl flex flex-col overflow-hidden select-none'
          : 'rounded-2xl border border-emerald-200/90 bg-white shadow-xs overflow-hidden select-none'
      }`}
      onContextMenu={(e) => e.preventDefault()}
      onDragStart={(e) => e.preventDefault()}
      data-testid="protected-book-viewer"
      data-testid={fullscreenMode ? 'protected-book-viewer-fullscreen' : 'protected-book-viewer'}
    >
      {/* Book Viewer Header */}
      <div className="bg-[#ecfdf5] border-b border-emerald-200/80 px-4 sm:px-5 py-3 flex flex-wrap items-center justify-between gap-2">
      {/* Book Viewer Header & Controls */}
      <div className="bg-[#ecfdf5] border-b border-emerald-200/80 px-4 sm:px-5 py-3 flex flex-wrap items-center justify-between gap-2.5 shrink-0">
        <div className="flex items-center gap-2 min-w-0">
          <div className="w-8 h-8 rounded-xl bg-emerald-700 text-white flex items-center justify-center shrink-0">
            <BookOpen className="w-4 h-4" />
          </div>
          <div className="min-w-0">
            <h4 className="text-xs sm:text-sm font-semibold text-emerald-950 truncate">
              {activeSource
                ? `${activeSource.standard} • ${activeSource.unit_title}`
                : topicTitle}
            </h4>
            <p className="text-[11px] text-emerald-800/80 flex items-center gap-1">
              <Lock className="w-3 h-3 shrink-0" />
              <span>
                {langMode === 'ta'
                  ? 'பதிவிறக்கம் செய்ய இயலாத பக்கப் புத்தகம் (Protected View Only)'
                  : 'View-Only Textbook Reader • Downloads Disabled'}
              </span>
            </p>
          </div>
        </div>

        {/* View Mode Switcher + Source Selector */}
        {/* Controls: View Mode, Zoom, Pen/Highlight, Full-Screen / Exit */}
        <div className="flex items-center gap-1.5 flex-wrap">
          {/* Mode Switch */}
          <div className="flex items-center p-0.5 bg-white border border-emerald-200 rounded-lg text-[11px]">
            <button
              type="button"
              id="book-mode-pdf-btn"
              id={fullscreenMode ? undefined : 'book-mode-pdf-btn'}
              onClick={() => setViewMode('pdf')}
              className={`px-2.5 py-1 rounded-md font-medium transition-all cursor-pointer ${
              className={`px-2 py-1 rounded-md font-medium transition-all cursor-pointer ${
                viewMode === 'pdf'
                  ? 'bg-emerald-700 text-white shadow-2xs'
                  : 'text-emerald-900 hover:bg-emerald-50'
              }`}
            >
              {langMode === 'ta' ? 'PDF புத்தகம்' : 'PDF Book'}
            </button>
            <button
              type="button"
              id="book-mode-pages-btn"
              id={fullscreenMode ? undefined : 'book-mode-pages-btn'}
              onClick={() => setViewMode('pages')}
              className={`px-2.5 py-1 rounded-md font-medium transition-all cursor-pointer ${
              className={`px-2 py-1 rounded-md font-medium transition-all cursor-pointer ${
                viewMode === 'pages'
                  ? 'bg-emerald-700 text-white shadow-2xs'
                  : 'text-emerald-900 hover:bg-emerald-50'
              }`}
            >
              {langMode === 'ta' ? 'பக்கக் குறிப்புகள்' : 'Notes Pages'}
            </button>
          </div>
          {sources.length > 1 && sources.map((src, idx) => (

          {/* Zoom Controls */}
          <div className="flex items-center bg-white border border-emerald-200 rounded-lg p-0.5 text-[11px]">
            <button
              key={idx}
              type="button"
              onClick={() => setSelectedSourceIdx(idx)}
              className={`px-2.5 py-1 rounded-lg text-[11px] font-medium transition-all cursor-pointer ${
                selectedSourceIdx === idx
                  ? 'bg-emerald-700 text-white shadow-2xs'
                  : 'bg-white border border-emerald-200 text-emerald-900 hover:bg-emerald-50'
              }`}
              onClick={() => setZoomPercent(z => Math.max(75, z - 25))}
              disabled={zoomPercent <= 75}
              className="p-1 rounded hover:bg-emerald-50 text-emerald-900 disabled:opacity-40 cursor-pointer"
              title="Zoom Out"
            >
              {src.standard}
              <ZoomOut className="w-3.5 h-3.5" />
            </button>
          ))}
            <button
              type="button"
              onClick={() => setZoomPercent(100)}
              className="px-1.5 font-medium text-emerald-950 cursor-pointer"
              title="Reset Zoom to 100%"
            >
              {zoomPercent}%
            </button>
            <button
              type="button"
              onClick={() => setZoomPercent(z => Math.min(200, z + 25))}
              disabled={zoomPercent >= 200}
              className="p-1 rounded hover:bg-emerald-50 text-emerald-900 disabled:opacity-40 cursor-pointer"
              title="Zoom In"
            >
              <ZoomIn className="w-3.5 h-3.5" />
            </button>
          </div>

          {/* Pen / Highlight Scribble Button */}
          <button
            type="button"
            id={fullscreenMode ? 'book-fs-pen-btn' : 'book-pen-btn'}
            onClick={() => setIsPenActive(p => !p)}
            className={`px-2.5 py-1 rounded-lg border text-[11px] font-medium flex items-center gap-1 transition-all cursor-pointer ${
              isPenActive
                ? 'bg-[#005d42] border-[#005d42] text-white shadow-2xs'
                : 'bg-white border-emerald-200 text-emerald-900 hover:bg-emerald-50'
            }`}
            title="Write or Highlight on PDF / Notes Page"
          >
            <PenTool className="w-3.5 h-3.5" />
            <span className="hidden sm:inline">{isPenActive ? 'Pen ON' : 'Write / Highlight'}</span>
          </button>

          {/* Full Screen / Exit Full Screen Button */}
          {fullscreenMode ? (
            <button
              type="button"
              id="book-exit-fullscreen-btn"
              onClick={() => setIsFullscreen(false)}
              className="px-3 py-1 rounded-lg bg-rose-600 hover:bg-rose-700 text-white text-[11px] font-semibold flex items-center gap-1 cursor-pointer shadow-xs"
              title="Exit Full Screen (Esc)"
            >
              <X className="w-3.5 h-3.5" />
              <span>Exit</span>
            </button>
          ) : (
            <button
              type="button"
              id="book-fullscreen-btn"
              onClick={() => setIsFullscreen(true)}
              className="px-2.5 py-1 rounded-lg bg-white border border-emerald-200 hover:bg-emerald-50 text-emerald-900 text-[11px] font-medium flex items-center gap-1 cursor-pointer"
              title="Open Full Screen"
            >
              <Maximize2 className="w-3.5 h-3.5" />
              <span className="hidden sm:inline">Full Screen</span>
            </button>
          )}
        </div>
      </div>

      {/* Book Page Canvas (Protected, Watermarked, No Download) */}
      <div className="relative bg-[#fcfdfb] p-5 sm:p-8 min-h-[280px] sm:min-h-[340px] flex flex-col justify-between overflow-hidden">
      {/* Book Page Canvas with Pen/Highlight Overlay */}
      <div className={`relative bg-[#fcfdfb] p-4 sm:p-6 flex-1 flex flex-col justify-between overflow-auto ${fullscreenMode ? 'min-h-0' : 'min-h-[340px]'}`}>
        {/* Subtle Anti-Screenshot Watermark */}
        <div
          aria-hidden="true"
          className="pointer-events-none absolute inset-0 flex items-center justify-center opacity-[0.045] -rotate-12 select-none"
        >
          <span className="text-xl sm:text-3xl font-bold tracking-widest text-emerald-950 whitespace-nowrap">
            {watermarkLabel} • {activeSource?.page_numbers || `Page ${safePage}`}
          </span>
        </div>

        {/* Protected Page-by-Page PDF Viewer (No Toolbar / No Download) */}
        {viewMode === 'pdf' && resolvedPdfUrl ? (
          <div className="relative z-10 w-full h-[460px] rounded-xl border border-slate-200 overflow-hidden bg-slate-100">
            <iframe
              key={`${resolvedPdfUrl}-${safePage}`}
              src={`${resolvedPdfUrl}#page=${safePage}&toolbar=0&navpanes=0&scrollbar=0&view=FitH`}
              title={activeSource?.unit_title || mappedPdf.label}
              className="w-full h-full border-0 pointer-events-none"
            />
            {/* Transparent shield prevents right-click save-as or PDF toolbar interaction */}
        <QuestionPaperOverlay
          questionId={pageOverlayKey}
          langMode={langMode}
          strokesCache={strokesMap}
          onStrokesChange={(id, strokes) => setStrokesMap(prev => ({ ...prev, [id]: strokes }))}
          isPenActive={isPenActive}
          onTogglePen={() => setIsPenActive(p => !p)}
        >
          {viewMode === 'pdf' && resolvedPdfUrl ? (
            <div className={`relative z-10 w-full rounded-xl border border-slate-200 overflow-auto bg-slate-100 ${fullscreenMode ? 'h-[68vh]' : 'h-[460px]'}`}>
              <div
                style={{
                  width: `${zoomPercent}%`,
                  height: `${zoomPercent}%`,
                  minWidth: '100%',
                  minHeight: '100%'
                }}
                className="relative"
              >
                <iframe
                  key={`${resolvedPdfUrl}-${safePage}`}
                  src={`${resolvedPdfUrl}#page=${safePage}&toolbar=0&navpanes=0&scrollbar=0&view=FitH`}
                  title={activeSource?.unit_title || mappedPdf.label}
                  className="w-full h-full border-0 pointer-events-none"
                />
                {/* Transparent shield prevents right-click save-as or PDF toolbar interaction */}
                <div
                  className="absolute inset-0 z-20 bg-transparent"
                  onContextMenu={(e) => e.preventDefault()}
                />
              </div>
            </div>
          ) : (
            <div
              className="absolute inset-0 z-20 bg-transparent"
              onContextMenu={(e) => e.preventDefault()}
            />
          </div>
        ) : (
          /* Structured Page-by-Page Samacheer Book Extract */
          <div className="relative z-10 space-y-4 max-w-2xl mx-auto w-full">
            <div className="flex items-center justify-between text-[11px] text-slate-400 border-b border-slate-200/80 pb-2">
              <span className="flex items-center gap-1.5 font-medium text-emerald-800">
                <FileText className="w-3.5 h-3.5" />
                <span>{pageData?.title}</span>
              </span>
              <span>{activeSource?.page_numbers || `Ref Page ${safePage}`}</span>
            </div>
              className="relative z-10 space-y-4 max-w-2xl mx-auto w-full origin-top transition-transform"
              style={{ fontSize: `${Math.round((zoomPercent / 100) * 15)}px` }}
            >
              <div className="flex items-center justify-between text-[11px] text-slate-400 border-b border-slate-200/80 pb-2">
                <span className="flex items-center gap-1.5 font-medium text-emerald-800">
                  <FileText className="w-3.5 h-3.5" />
                  <span>{pageData?.title}</span>
                </span>
                <span>{activeSource?.page_numbers || `Ref Page ${safePage}`}</span>
              </div>

            <div className="text-sm sm:text-[15px] leading-[1.85] text-slate-800 whitespace-pre-line font-normal">
              <MathView content={pageData?.body || ''} />
              <div className="leading-[1.85] text-slate-800 whitespace-pre-line font-normal">
                <MathView content={pageData?.body || ''} />
              </div>
            </div>
          </div>
        )}
          )}
        </QuestionPaperOverlay>

        {/* Bottom Book Footer */}
        <div className="relative z-10 pt-5 mt-5 border-t border-slate-200/70 flex items-center justify-between text-[11px] text-slate-400">
        <div className="relative z-10 pt-4 mt-4 border-t border-slate-200/70 flex items-center justify-between text-[11px] text-slate-400 shrink-0">
          <span className="flex items-center gap-1">
            <ShieldCheck className="w-3.5 h-3.5 text-emerald-600" />
            <span>Samacheer Kalvi Verified Extract</span>
          </span>
          <span>
            Page {safePage} of {totalPages}
          </span>
        </div>
      </div>

      {/* Page-by-Page Turning Bar */}
      <div className="bg-slate-50 border-t border-slate-200/80 px-4 py-3 flex items-center justify-between gap-3">
      <div className="bg-slate-50 border-t border-slate-200/80 px-4 py-3 flex items-center justify-between gap-3 shrink-0">
        <button
          type="button"
          id="book-prev-page-btn"
          id={fullscreenMode ? undefined : 'book-prev-page-btn'}
          onClick={() => setCurrentPage(p => Math.max(1, p - 1))}
          disabled={safePage <= 1}
          className="px-3.5 py-1.5 rounded-xl bg-white border border-slate-200 hover:bg-emerald-50 hover:border-emerald-300 text-xs font-medium text-slate-700 disabled:opacity-40 disabled:cursor-not-allowed flex items-center gap-1 transition-all cursor-pointer"
        >
          <ChevronLeft className="w-4 h-4" />
          <span>{langMode === 'ta' ? 'முந்தைய பக்கம்' : 'Prev Page'}</span>
        </button>

        <div className="flex items-center gap-1.5 text-xs font-medium text-slate-600">
          <span>
            {langMode === 'ta' ? `பக்கம் ${safePage} / ${totalPages}` : `Page ${safePage} of ${totalPages}`}
          </span>
        </div>

        <button
          type="button"
          id="book-next-page-btn"
          id={fullscreenMode ? undefined : 'book-next-page-btn'}
          onClick={() => setCurrentPage(p => Math.min(totalPages, p + 1))}
          disabled={safePage >= totalPages}
          className="px-3.5 py-1.5 rounded-xl bg-[#005d42] hover:bg-[#004a34] text-white text-xs font-medium disabled:opacity-40 disabled:cursor-not-allowed flex items-center gap-1 transition-all cursor-pointer"
        >
          <span>{langMode === 'ta' ? 'அடுத்த பக்கம்' : 'Next Page'}</span>
          <ChevronRight className="w-4 h-4" />
        </button>
      </div>
    </div>
  );

  return (
    <>
      {renderBookContent(false)}

      {/* Full-Screen Modal Overlay with Exit Button */}
      {isFullscreen && (
        <div
          id="book-fullscreen-overlay"
          className="fixed inset-0 z-50 bg-slate-950/85 backdrop-blur-xs p-2 sm:p-5 flex items-center justify-center animate-fadeIn"
        >
          {renderBookContent(true)}
        </div>
      )}
    </>
  );
};
