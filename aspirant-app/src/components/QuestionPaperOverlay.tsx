'use client';

import React, { useRef, useEffect, useState, useCallback } from 'react';
import {
  Pencil,
  Highlighter,
  Eraser,
  RotateCcw,
  Trash2,
  Check,
  X,
  Palette
} from 'lucide-react';

export type PaperTool = 'pen' | 'highlighter' | 'eraser';

export interface StrokePoint {
  x: number;
  y: number;
}

export interface PaperStroke {
  tool: PaperTool;
  color: string;
  width: number;
  points: StrokePoint[];
}

interface QuestionPaperOverlayProps {
  questionId: string;
  langMode?: 'en' | 'ta' | 'both';
  children: React.ReactNode;
  /** Global stroke cache keyed by questionId */
  strokesCache: Record<string, PaperStroke[]>;
  onStrokesChange: (questionId: string, strokes: PaperStroke[]) => void;
  isPenActive: boolean;
  onTogglePen: () => void;
}

const PEN_COLORS = [
  { id: '#1d4ed8', name: 'Exam Blue', bgClass: 'bg-blue-700' },
  { id: '#dc2626', name: 'Elimination Red', bgClass: 'bg-red-600' },
  { id: '#0f172a', name: 'Charcoal Black', bgClass: 'bg-slate-900' }
];

export function QuestionPaperOverlay({
  questionId,
  langMode = 'en',
  children,
  strokesCache,
  onStrokesChange,
  isPenActive,
  onTogglePen
}: QuestionPaperOverlayProps) {
  const containerRef = useRef<HTMLDivElement | null>(null);
  const canvasRef = useRef<HTMLCanvasElement | null>(null);

  // Active Drawing Tool State
  const [activeTool, setActiveTool] = useState<PaperTool>('pen');
  const [penColor, setPenColor] = useState<string>('#1d4ed8');
  const [isDrawing, setIsDrawing] = useState(false);
  const currentStrokeRef = useRef<PaperStroke | null>(null);

  // Local copy of strokes for the active question
  const currentStrokes = strokesCache[questionId] || [];

  // Redraw all strokes on canvas
  const redrawCanvas = useCallback(() => {
    const canvas = canvasRef.current;
    if (!canvas) return;
    const ctx = canvas.getContext('2d');
    if (!ctx) return;

    const dpr = typeof window !== 'undefined' ? window.devicePixelRatio || 1 : 1;
    ctx.clearRect(0, 0, canvas.width, canvas.height);

    ctx.save();
    ctx.scale(dpr, dpr);

    const strokesToRender = currentStrokeRef.current
      ? [...currentStrokes, currentStrokeRef.current]
      : currentStrokes;

    for (const stroke of strokesToRender) {
      if (stroke.points.length < 1) continue;

      ctx.save();
      if (stroke.tool === 'eraser') {
        ctx.globalCompositeOperation = 'destination-out';
        ctx.lineWidth = stroke.width || 22;
        ctx.lineCap = 'round';
        ctx.lineJoin = 'round';
      } else if (stroke.tool === 'highlighter') {
        ctx.globalCompositeOperation = 'source-over';
        ctx.globalAlpha = 0.38;
        ctx.strokeStyle = '#fde047'; // Soft yellow highlighter
        ctx.lineWidth = stroke.width || 14;
        ctx.lineCap = 'round';
        ctx.lineJoin = 'round';
      } else {
        // Pen
        ctx.globalCompositeOperation = 'source-over';
        ctx.globalAlpha = 1.0;
        ctx.strokeStyle = stroke.color || '#1d4ed8';
        ctx.lineWidth = stroke.width || 2.5;
        ctx.lineCap = 'round';
        ctx.lineJoin = 'round';
      }

      ctx.beginPath();
      const pts = stroke.points;
      ctx.moveTo(pts[0].x, pts[0].y);

      if (pts.length === 1) {
        ctx.lineTo(pts[0].x + 0.1, pts[0].y + 0.1);
      } else {
        // Smooth quadratic curves for natural handwriting
        for (let i = 1; i < pts.length; i++) {
          const xc = (pts[i].x + pts[i - 1].x) / 2;
          const yc = (pts[i].y + pts[i - 1].y) / 2;
          ctx.quadraticCurveTo(pts[i - 1].x, pts[i - 1].y, xc, yc);
        }
        ctx.lineTo(pts[pts.length - 1].x, pts[pts.length - 1].y);
      }

      ctx.stroke();
      ctx.restore();
    }

    ctx.restore();
  }, [currentStrokes]);

  // Handle Resize & Canvas Initialization
  const syncCanvasDimensions = useCallback(() => {
    const canvas = canvasRef.current;
    const container = containerRef.current;
    if (!canvas || !container) return;

    const rect = container.getBoundingClientRect();
    const dpr = typeof window !== 'undefined' ? window.devicePixelRatio || 1 : 1;
    const width = Math.max(rect.width, 300);
    const height = Math.max(rect.height, 200);

    if (canvas.width !== width * dpr || canvas.height !== height * dpr) {
      canvas.width = width * dpr;
      canvas.height = height * dpr;
      canvas.style.width = `${width}px`;
      canvas.style.height = `${height}px`;
      redrawCanvas();
    }
  }, [redrawCanvas]);

  useEffect(() => {
    syncCanvasDimensions();

    const container = containerRef.current;
    if (!container || typeof ResizeObserver === 'undefined') return;

    const observer = new ResizeObserver(() => {
      syncCanvasDimensions();
    });
    observer.observe(container);

    return () => observer.disconnect();
  }, [syncCanvasDimensions, questionId]);

  // Redraw when current question or strokes change
  useEffect(() => {
    redrawCanvas();
  }, [questionId, currentStrokes, redrawCanvas]);

  // Pointer Event Handlers for Freehand Drawing
  const getCoordinates = (e: React.PointerEvent<HTMLCanvasElement>): StrokePoint | null => {
    const canvas = canvasRef.current;
    if (!canvas) return null;
    const rect = canvas.getBoundingClientRect();
    return {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    };
  };

  const handlePointerDown = (e: React.PointerEvent<HTMLCanvasElement>) => {
    if (!isPenActive) return;
    const pt = getCoordinates(e);
    if (!pt) return;

    try {
      e.currentTarget.setPointerCapture(e.pointerId);
    } catch {
      // Fallback for browsers that don't support pointer capture
    }

    setIsDrawing(true);
    let strokeWidth = 2.5;
    if (activeTool === 'highlighter') strokeWidth = 14;
    if (activeTool === 'eraser') strokeWidth = 22;

    currentStrokeRef.current = {
      tool: activeTool,
      color: activeTool === 'highlighter' ? '#fde047' : penColor,
      width: strokeWidth,
      points: [pt]
    };

    redrawCanvas();
  };

  const handlePointerMove = (e: React.PointerEvent<HTMLCanvasElement>) => {
    if (!isDrawing || !currentStrokeRef.current || !isPenActive) return;
    const pt = getCoordinates(e);
    if (!pt) return;

    currentStrokeRef.current.points.push(pt);
    redrawCanvas();
  };

  const handlePointerUp = (e: React.PointerEvent<HTMLCanvasElement>) => {
    if (!isDrawing) return;
    setIsDrawing(false);

    try {
      if (e.currentTarget.hasPointerCapture(e.pointerId)) {
        e.currentTarget.releasePointerCapture(e.pointerId);
      }
    } catch {
      // Ignore
    }

    if (currentStrokeRef.current && currentStrokeRef.current.points.length > 0) {
      const updated = [...currentStrokes, currentStrokeRef.current];
      onStrokesChange(questionId, updated);
      currentStrokeRef.current = null;
    }
  };

  // Undo last stroke
  const handleUndo = () => {
    if (currentStrokes.length === 0) return;
    const updated = currentStrokes.slice(0, -1);
    onStrokesChange(questionId, updated);
  };

  // Clear all strokes for this question
  const handleClear = () => {
    onStrokesChange(questionId, []);
  };

  return (
    <div className="space-y-3">
      {/* ================================================================== */}
      {/* FLOATING / INLINE PAPER MARKUP TOOLBAR                             */}
      {/* ================================================================== */}
      {isPenActive && (
        <div
          id="paper-markup-toolbar"
          className="flex flex-wrap items-center justify-between gap-2 p-2.5 bg-gradient-to-r from-emerald-50 via-teal-50 to-emerald-50 border border-emerald-300 rounded-2xl shadow-sm animate-fadeIn text-xs"
        >
          {/* Tool Selector: Pen, Highlighter, Eraser */}
          <div className="flex items-center gap-1 bg-white p-1 rounded-xl border border-emerald-200 shadow-2xs">
            <button
              type="button"
              id="tool-pen-btn"
              onClick={() => setActiveTool('pen')}
              className={`flex items-center gap-1 px-2.5 py-1.5 rounded-lg font-bold transition-all cursor-pointer ${
                activeTool === 'pen'
                  ? 'bg-emerald-700 text-white shadow-2xs'
                  : 'text-slate-700 hover:bg-slate-100'
              }`}
              title="Ballpoint Pen (Write / Underline)"
            >
              <Pencil className="w-3.5 h-3.5" />
              <span>{langMode === 'ta' ? 'பேனா' : 'Pen'}</span>
            </button>

            <button
              type="button"
              id="tool-highlighter-btn"
              onClick={() => setActiveTool('highlighter')}
              className={`flex items-center gap-1 px-2.5 py-1.5 rounded-lg font-bold transition-all cursor-pointer ${
                activeTool === 'highlighter'
                  ? 'bg-amber-400 text-amber-950 shadow-2xs'
                  : 'text-slate-700 hover:bg-slate-100'
              }`}
              title="Yellow Highlighter"
            >
              <Highlighter className="w-3.5 h-3.5 text-amber-600" />
              <span>{langMode === 'ta' ? 'ஹைலைட்டர்' : 'Highlight'}</span>
            </button>

            <button
              type="button"
              id="tool-eraser-btn"
              onClick={() => setActiveTool('eraser')}
              className={`flex items-center gap-1 px-2.5 py-1.5 rounded-lg font-bold transition-all cursor-pointer ${
                activeTool === 'eraser'
                  ? 'bg-slate-800 text-white shadow-2xs'
                  : 'text-slate-700 hover:bg-slate-100'
              }`}
              title="Eraser"
            >
              <Eraser className="w-3.5 h-3.5" />
              <span>{langMode === 'ta' ? 'அழிப்பான்' : 'Eraser'}</span>
            </button>
          </div>

          {/* Color Palette (When Pen is Active) */}
          {activeTool === 'pen' && (
            <div className="flex items-center gap-1.5 bg-white px-2 py-1.5 rounded-xl border border-emerald-200">
              <span className="text-[11px] font-bold text-slate-500 mr-0.5">
                {langMode === 'ta' ? 'வண்ணம்:' : 'Color:'}
              </span>
              {PEN_COLORS.map((col) => (
                <button
                  type="button"
                  key={col.id}
                  onClick={() => setPenColor(col.id)}
                  className={`w-5 h-5 rounded-full ${col.bgClass} transition-transform cursor-pointer ${
                    penColor === col.id ? 'ring-2 ring-offset-1 ring-emerald-600 scale-110' : 'opacity-70 hover:opacity-100'
                  }`}
                  title={col.name}
                />
              ))}
            </div>
          )}

          {/* Actions: Undo, Clear, Done */}
          <div className="flex items-center gap-1.5 ml-auto">
            <button
              type="button"
              onClick={handleUndo}
              disabled={currentStrokes.length === 0}
              className="p-1.5 rounded-lg border border-slate-200 hover:bg-white text-slate-600 disabled:opacity-40 disabled:cursor-not-allowed transition-all cursor-pointer"
              title="Undo Last Mark"
            >
              <RotateCcw className="w-3.5 h-3.5" />
            </button>

            <button
              type="button"
              onClick={handleClear}
              disabled={currentStrokes.length === 0}
              className="p-1.5 rounded-lg border border-rose-200 hover:bg-rose-50 text-rose-600 disabled:opacity-40 disabled:cursor-not-allowed transition-all cursor-pointer"
              title="Clear All Markings on this Question"
            >
              <Trash2 className="w-3.5 h-3.5" />
            </button>

            <button
              type="button"
              id="exit-paper-pen-btn"
              onClick={onTogglePen}
              className="px-3 py-1.5 rounded-xl bg-[#005d42] hover:bg-[#004a34] text-white font-black text-xs shadow-2xs flex items-center gap-1.5 transition-all cursor-pointer"
              title="Finish Drawing & Tap Options"
            >
              <Check className="w-3.5 h-3.5" />
              <span>{langMode === 'ta' ? 'முடிந்தது (தேர்வு செய்க)' : 'Done (Select Option)'}</span>
            </button>
          </div>
        </div>
      )}

      {/* Helper Guidance Banner while Drawing */}
      {isPenActive && (
        <div className="text-[11px] text-emerald-800 bg-emerald-50/90 border border-emerald-200/80 px-3 py-1.5 rounded-xl flex items-center justify-between gap-2">
          <span>
            {langMode === 'ta'
              ? '✍️ காகிதப் பயன்முறை செயலில் உள்ளது: வினா மற்றும் தெரிவுகளில் அடிக்கோடிட்டு எழுதலாம். விடையளிக்க "முடிந்தது" பொத்தானை அழுத்தவும்.'
              : '✍️ Pen Active: Underline keywords, cross out wrong options, or scribble rough steps. Tap "Done" to select answers.'}
          </span>
          <span className="font-bold text-emerald-700 shrink-0">
            {currentStrokes.length} {currentStrokes.length === 1 ? 'mark' : 'marks'}
          </span>
        </div>
      )}

      {/* ================================================================== */}
      {/* QUESTION CONTENT WRAPPER + CANVAS OVERLAY LAYER                    */}
      {/* ================================================================== */}
      <div ref={containerRef} className="relative w-full rounded-xl">
        {/* The Underlying Question Paper Content (Stem, Diagrams, Options) */}
        <div className="relative z-0 select-text">
          {children}
        </div>

        {/* The Transparent Ink Canvas Overlay */}
        <canvas
          ref={canvasRef}
          data-testid="paper-markup-canvas"
          className={`absolute inset-0 z-10 w-full h-full rounded-xl transition-opacity ${
            isPenActive
              ? 'pointer-events-auto cursor-crosshair touch-none ring-2 ring-emerald-400/50 bg-emerald-500/[0.015]'
              : 'pointer-events-none'
          }`}
          onPointerDown={handlePointerDown}
          onPointerMove={handlePointerMove}
          onPointerUp={handlePointerUp}
          onPointerCancel={handlePointerUp}
        />
      </div>
    </div>
  );
}
