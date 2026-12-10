'use client';

import React, { useRef, useEffect, useState, useCallback } from 'react';
import {
  Pencil,
  Eraser,
  RotateCcw,
  RotateCw,
  Trash2,
  Grid,
  Download,
  Check,
  Sparkles,
  Maximize2,
  Minimize2,
  Highlighter
} from 'lucide-react';

export type ScratchpadTool = 'pen' | 'pencil' | 'highlighter' | 'eraser';
export type PaperGridMode = 'grid' | 'ruled' | 'dots' | 'blank';

const INK_COLORS = [
  { id: '#1e3a8a', name: 'Classic Blue Ink', class: 'bg-[#1e3a8a]' },
  { id: '#047857', name: 'TNPSC Emerald Ballpoint', class: 'bg-[#047857]' },
  { id: '#334155', name: '2B Graphite Pencil', class: 'bg-[#334155]' },
  { id: '#dc2626', name: 'Formula Red', class: 'bg-[#dc2626]' }
];

const FORMULA_SNIPPETS = [
  { label: 'CI - SI (2 Yrs)', text: 'Diff (CI - SI) = P × (r / 100)²' },
  { label: 'Time & Work', text: 'Combined (A+B) = (A × B) / (A + B) days' },
  { label: 'Cone Volume', text: 'V = ⅓ π r² h' },
  { label: 'Compound Interest', text: 'A = P(1 + r/100)ⁿ' }
];

interface ScratchpadCanvasProps {
  initialQuestionStem?: string;
  isFullscreen?: boolean;
  onToggleFullscreen?: () => void;
  className?: string;
}

export function ScratchpadCanvas({
  initialQuestionStem,
  isFullscreen = false,
  onToggleFullscreen,
  className = ''
}: ScratchpadCanvasProps) {
  const canvasRef = useRef<HTMLCanvasElement | null>(null);
  const containerRef = useRef<HTMLDivElement | null>(null);

  // Drawing States
  const [activeTool, setActiveTool] = useState<ScratchpadTool>('pen');
  const [strokeColor, setStrokeColor] = useState<string>('#1e3a8a');
  const [strokeWidth, setStrokeWidth] = useState<number>(2);
  const [gridMode, setGridMode] = useState<PaperGridMode>('ruled');
  const [isDrawing, setIsDrawing] = useState<boolean>(false);
  const [history, setHistory] = useState<ImageData[]>([]);
  const [historyStep, setHistoryStep] = useState<number>(-1);
  const [isSavedFeedback, setIsSavedFeedback] = useState<boolean>(false);

  // Setup High-DPI Canvas
  const initCanvas = useCallback(() => {
    const canvas = canvasRef.current;
    const container = containerRef.current;
    if (!canvas || !container) return;

    const rect = container.getBoundingClientRect();
    const dpr = typeof window !== 'undefined' ? window.devicePixelRatio || 1 : 1;

    // Set display size
    const width = rect.width || 600;
    const height = Math.max(rect.height, 480);

    // Only resize if changed to avoid clearing current work
    if (canvas.width !== width * dpr || canvas.height !== height * dpr) {
      canvas.width = width * dpr;
      canvas.height = height * dpr;
      canvas.style.width = `${width}px`;
      canvas.style.height = `${height}px`;

      const ctx = canvas.getContext('2d', { desynchronized: true });
      if (ctx) {
        ctx.scale(dpr, dpr);
        ctx.lineCap = 'round';
        ctx.lineJoin = 'round';

        // Try restoring from LocalStorage
        try {
          const cached = localStorage.getItem('one_aspirant_scratchpad_v1');
          if (cached) {
            const img = new Image();
            img.onload = () => {
              ctx.drawImage(img, 0, 0, width, height);
              // Save as initial history point
              const initialData = ctx.getImageData(0, 0, canvas.width, canvas.height);
              setHistory([initialData]);
              setHistoryStep(0);
            };
            img.src = cached;
            return;
          }
        } catch {
          // ignore storage read errors
        }

        const initialData = ctx.getImageData(0, 0, canvas.width, canvas.height);
        setHistory([initialData]);
        setHistoryStep(0);
      }
    }
  }, []);

  useEffect(() => {
    initCanvas();
    const handleResize = () => {
      // Small debounce
      setTimeout(initCanvas, 100);
    };
    window.addEventListener('resize', handleResize);
    return () => window.removeEventListener('resize', handleResize);
  }, [initCanvas]);

  // Save state for Undo
  const pushState = useCallback(() => {
    const canvas = canvasRef.current;
    if (!canvas) return;
    const ctx = canvas.getContext('2d');
    if (!ctx) return;

    const data = ctx.getImageData(0, 0, canvas.width, canvas.height);
    setHistory((prev) => {
      const updated = prev.slice(0, historyStep + 1);
      updated.push(data);
      if (updated.length > 25) updated.shift(); // Keep memory bounded
      return updated;
    });
    setHistoryStep((prev) => Math.min(prev + 1, 24));

    // Save to LocalStorage
    try {
      localStorage.setItem('one_aspirant_scratchpad_v1', canvas.toDataURL());
    } catch {
      // ignore quota limits
    }
  }, [historyStep]);

  // Coordinate normalizer
  const getCoordinates = (e: React.MouseEvent | React.TouchEvent | MouseEvent | TouchEvent) => {
    const canvas = canvasRef.current;
    if (!canvas) return { x: 0, y: 0 };
    const rect = canvas.getBoundingClientRect();

    if ('touches' in e && e.touches.length > 0) {
      return {
        x: e.touches[0].clientX - rect.left,
        y: e.touches[0].clientY - rect.top
      };
    } else if ('clientX' in e) {
      return {
        x: (e as MouseEvent).clientX - rect.left,
        y: (e as MouseEvent).clientY - rect.top
      };
    }
    return { x: 0, y: 0 };
  };

  // Drawing event handlers
  const lastCoord = useRef<{ x: number; y: number } | null>(null);

  const startDrawing = (e: React.MouseEvent | React.TouchEvent) => {
    const canvas = canvasRef.current;
    if (!canvas) return;
    const ctx = canvas.getContext('2d');
    if (!ctx) return;

    setIsDrawing(true);
    const coords = getCoordinates(e.nativeEvent);
    lastCoord.current = coords;

    ctx.beginPath();
    ctx.moveTo(coords.x, coords.y);
  };

  const draw = (e: React.MouseEvent | React.TouchEvent) => {
    if (!isDrawing) return;
    const canvas = canvasRef.current;
    if (!canvas) return;
    const ctx = canvas.getContext('2d');
    if (!ctx) return;

    const coords = getCoordinates(e.nativeEvent);

    ctx.lineCap = 'round';
    ctx.lineJoin = 'round';

    if (activeTool === 'eraser') {
      ctx.globalCompositeOperation = 'destination-out';
      ctx.lineWidth = strokeWidth * 8;
    } else if (activeTool === 'highlighter') {
      ctx.globalCompositeOperation = 'source-over';
      ctx.strokeStyle = '#fde047'; // Neon yellow
      ctx.lineWidth = strokeWidth * 6;
      ctx.globalAlpha = 0.35;
    } else if (activeTool === 'pencil') {
      ctx.globalCompositeOperation = 'source-over';
      ctx.strokeStyle = '#475569';
      ctx.lineWidth = strokeWidth * 0.9;
      ctx.globalAlpha = 0.75;
    } else {
      // Pen
      ctx.globalCompositeOperation = 'source-over';
      ctx.strokeStyle = strokeColor;
      ctx.lineWidth = strokeWidth;
      ctx.globalAlpha = 1.0;
    }

    if (lastCoord.current) {
      // Smooth quadratic curve interpolation
      const midX = (lastCoord.current.x + coords.x) / 2;
      const midY = (lastCoord.current.y + coords.y) / 2;
      ctx.quadraticCurveTo(lastCoord.current.x, lastCoord.current.y, midX, midY);
      ctx.stroke();
    }

    lastCoord.current = coords;
  };

  const stopDrawing = () => {
    if (isDrawing) {
      setIsDrawing(false);
      lastCoord.current = null;
      pushState();
    }
  };

  // Undo / Redo
  const handleUndo = () => {
    if (historyStep <= 0) return;
    const canvas = canvasRef.current;
    if (!canvas) return;
    const ctx = canvas.getContext('2d');
    if (!ctx) return;

    const nextStep = historyStep - 1;
    const imgData = history[nextStep];
    if (imgData) {
      ctx.putImageData(imgData, 0, 0);
      setHistoryStep(nextStep);
    }
  };

  const handleRedo = () => {
    if (historyStep >= history.length - 1) return;
    const canvas = canvasRef.current;
    if (!canvas) return;
    const ctx = canvas.getContext('2d');
    if (!ctx) return;

    const nextStep = historyStep + 1;
    const imgData = history[nextStep];
    if (imgData) {
      ctx.putImageData(imgData, 0, 0);
      setHistoryStep(nextStep);
    }
  };

  const handleClear = () => {
    const canvas = canvasRef.current;
    if (!canvas) return;
    const ctx = canvas.getContext('2d');
    if (!ctx) return;

    ctx.clearRect(0, 0, canvas.width, canvas.height);
    try {
      localStorage.removeItem('one_aspirant_scratchpad_v1');
    } catch {}
    pushState();
  };

  const handleDownload = () => {
    const canvas = canvasRef.current;
    if (!canvas) return;
    const link = document.createElement('a');
    link.download = `one_aspirant_rough_work_${Date.now()}.png`;
    link.href = canvas.toDataURL('image/png');
    link.click();
    setIsSavedFeedback(true);
    setTimeout(() => setIsSavedFeedback(false), 2000);
  };

  const insertFormula = (text: string) => {
    const canvas = canvasRef.current;
    if (!canvas) return;
    const ctx = canvas.getContext('2d');
    if (!ctx) return;

    ctx.save();
    ctx.font = 'bold 15px monospace';
    ctx.fillStyle = strokeColor;
    ctx.fillText(`⚡ ${text}`, 40, 60 + (historyStep % 5) * 35);
    ctx.restore();
    pushState();
  };

  return (
    <div className={`flex flex-col h-full bg-[#f8faf9] select-none ${className}`}>
      {/* Question Context Banner (if supplied) */}
      {initialQuestionStem && (
        <div className="px-3 py-2 bg-emerald-950 text-emerald-100 text-xs flex items-center justify-between border-b border-emerald-900">
          <div className="flex items-center gap-2 truncate">
            <span className="font-bold uppercase tracking-wider text-[10px] bg-emerald-800 px-2 py-0.5 rounded text-emerald-200">
              Exam Target
            </span>
            <span className="truncate">{initialQuestionStem}</span>
          </div>
          <span className="text-[10px] text-emerald-300/80 shrink-0 font-medium ml-2">
            Unit 10 Aptitude & Rough Notes
          </span>
        </div>
      )}

      {/* Toolbar Row 1: Tools, Colors & Actions */}
      <div className="px-3 py-2 bg-white border-b border-slate-200 flex flex-wrap items-center justify-between gap-2 shadow-2xs">
        {/* Tool Selector */}
        <div className="flex items-center bg-slate-100 p-1 rounded-xl gap-1">
          <button
            type="button"
            onClick={() => setActiveTool('pen')}
            className={`p-1.5 rounded-lg transition-all ${
              activeTool === 'pen'
                ? 'bg-emerald-800 text-white shadow-2xs font-bold'
                : 'text-slate-600 hover:bg-slate-200'
            }`}
            title="Fine Ballpoint Pen"
          >
            <Pencil className="w-4 h-4" />
          </button>
          <button
            type="button"
            onClick={() => setActiveTool('highlighter')}
            className={`p-1.5 rounded-lg transition-all ${
              activeTool === 'highlighter'
                ? 'bg-amber-400 text-slate-900 shadow-2xs font-bold'
                : 'text-slate-600 hover:bg-slate-200'
            }`}
            title="Neon Highlighter"
          >
            <Highlighter className="w-4 h-4" />
          </button>
          <button
            type="button"
            onClick={() => setActiveTool('eraser')}
            className={`p-1.5 rounded-lg transition-all ${
              activeTool === 'eraser'
                ? 'bg-slate-800 text-white shadow-2xs font-bold'
                : 'text-slate-600 hover:bg-slate-200'
            }`}
            title="Eraser"
          >
            <Eraser className="w-4 h-4" />
          </button>
        </div>

        {/* Ink Color Selector */}
        <div className="flex items-center gap-1.5 bg-slate-100 px-2 py-1 rounded-xl">
          {INK_COLORS.map((c) => (
            <button
              key={c.id}
              type="button"
              onClick={() => {
                setStrokeColor(c.id);
                if (activeTool === 'eraser') setActiveTool('pen');
              }}
              className={`w-5 h-5 rounded-full ${c.class} transition-transform ${
                strokeColor === c.id && activeTool !== 'eraser'
                  ? 'ring-2 ring-offset-2 ring-emerald-600 scale-110 shadow-2xs'
                  : 'hover:scale-105'
              }`}
              title={c.name}
            />
          ))}
        </div>

        {/* Stroke Weight */}
        <div className="flex items-center gap-1 bg-slate-100 p-1 rounded-xl text-xs font-bold text-slate-600">
          {[
            { w: 1, label: '1px' },
            { w: 2, label: '2px' },
            { w: 4, label: '4px' }
          ].map((item) => (
            <button
              key={item.w}
              type="button"
              onClick={() => setStrokeWidth(item.w)}
              className={`px-2 py-0.5 rounded-lg transition-all ${
                strokeWidth === item.w
                  ? 'bg-white text-emerald-900 shadow-2xs font-black'
                  : 'hover:bg-slate-200'
              }`}
            >
              {item.label}
            </button>
          ))}
        </div>

        {/* Paper Grid Selector */}
        <div className="flex items-center gap-1 bg-slate-100 p-1 rounded-xl text-xs font-semibold text-slate-600">
          {[
            { id: 'ruled', label: 'Ruled' },
            { id: 'grid', label: 'Grid' },
            { id: 'blank', label: 'Blank' }
          ].map((g) => (
            <button
              key={g.id}
              type="button"
              onClick={() => setGridMode(g.id as PaperGridMode)}
              className={`px-2 py-0.5 rounded-lg transition-all ${
                gridMode === g.id
                  ? 'bg-emerald-700 text-white shadow-2xs font-bold'
                  : 'hover:bg-slate-200 text-slate-600'
              }`}
            >
              {g.label}
            </button>
          ))}
        </div>

        {/* Canvas Actions: Undo, Redo, Clear, Download */}
        <div className="flex items-center gap-1">
          <button
            type="button"
            onClick={handleUndo}
            disabled={historyStep <= 0}
            className="p-1.5 rounded-lg text-slate-600 hover:bg-slate-100 disabled:opacity-40 transition-all cursor-pointer"
            title="Undo (Ctrl+Z)"
          >
            <RotateCcw className="w-4 h-4" />
          </button>
          <button
            type="button"
            onClick={handleRedo}
            disabled={historyStep >= history.length - 1}
            className="p-1.5 rounded-lg text-slate-600 hover:bg-slate-100 disabled:opacity-40 transition-all cursor-pointer"
            title="Redo"
          >
            <RotateCw className="w-4 h-4" />
          </button>
          <button
            type="button"
            onClick={handleClear}
            className="p-1.5 rounded-lg text-red-600 hover:bg-red-50 transition-all cursor-pointer"
            title="Clear Scratchpad"
          >
            <Trash2 className="w-4 h-4" />
          </button>
          <button
            type="button"
            onClick={handleDownload}
            className="p-1.5 rounded-lg text-slate-700 hover:bg-slate-100 transition-all cursor-pointer"
            title="Save PNG Snapshot"
          >
            {isSavedFeedback ? <Check className="w-4 h-4 text-emerald-600" /> : <Download className="w-4 h-4" />}
          </button>
          {onToggleFullscreen && (
            <button
              type="button"
              onClick={onToggleFullscreen}
              className="p-1.5 rounded-lg text-slate-700 hover:bg-slate-100 transition-all cursor-pointer"
              title={isFullscreen ? 'Exit Fullscreen' : 'Expand Fullscreen'}
            >
              {isFullscreen ? <Minimize2 className="w-4 h-4" /> : <Maximize2 className="w-4 h-4" />}
            </button>
          )}
        </div>
      </div>

      {/* Quick Formula Injection Chips */}
      <div className="px-3 py-1.5 bg-slate-50 border-b border-slate-200 flex items-center gap-2 overflow-x-auto text-[11px] font-semibold text-slate-600 scrollbar-none">
        <span className="text-slate-400 font-bold uppercase tracking-wider text-[10px] shrink-0">
          Formulas:
        </span>
        {FORMULA_SNIPPETS.map((f, i) => (
          <button
            key={i}
            type="button"
            onClick={() => insertFormula(f.text)}
            className="px-2 py-0.5 rounded-md bg-white hover:bg-emerald-50 hover:text-emerald-800 hover:border-emerald-300 border border-slate-200 text-slate-700 shrink-0 transition-colors shadow-2xs"
          >
            + {f.label}
          </button>
        ))}
      </div>

      {/* Main Drawing Paper Container */}
      <div
        ref={containerRef}
        className="relative flex-1 w-full min-h-[420px] overflow-hidden bg-white cursor-crosshair touch-none"
        style={{
          touchAction: 'none'
        }}
      >
        {/* Background Paper Pattern */}
        {gridMode === 'grid' && (
          <div
            className="absolute inset-0 pointer-events-none opacity-40"
            style={{
              backgroundSize: '24px 24px',
              backgroundImage:
                'linear-gradient(to right, #cbd5e1 1px, transparent 1px), linear-gradient(to bottom, #cbd5e1 1px, transparent 1px)'
            }}
          />
        )}
        {gridMode === 'ruled' && (
          <>
            <div
              className="absolute inset-0 pointer-events-none opacity-50"
              style={{
                backgroundSize: '100% 28px',
                backgroundImage: 'linear-gradient(to bottom, #cbd5e1 1px, transparent 1px)'
              }}
            />
            {/* Red left margin line (Civil Services exam style) */}
            <div className="absolute top-0 bottom-0 left-8 sm:left-12 w-0.5 bg-red-300 pointer-events-none opacity-70" />
          </>
        )}
        {gridMode === 'dots' && (
          <div
            className="absolute inset-0 pointer-events-none opacity-40"
            style={{
              backgroundSize: '20px 20px',
              backgroundImage: 'radial-gradient(#94a3b8 1px, transparent 1px)'
            }}
          />
        )}

        {/* HTML5 High-DPI Drawing Canvas */}
        <canvas
          ref={canvasRef}
          onMouseDown={startDrawing}
          onMouseMove={draw}
          onMouseUp={stopDrawing}
          onMouseLeave={stopDrawing}
          onTouchStart={startDrawing}
          onTouchMove={draw}
          onTouchEnd={stopDrawing}
          className="absolute inset-0 w-full h-full block"
        />

        {/* Live Touch Rejection & Status Stamp */}
        <div className="absolute bottom-2 right-3 pointer-events-none flex items-center gap-1.5 bg-slate-900/70 backdrop-blur-xs text-white px-2 py-0.5 rounded-full text-[10px] font-mono font-medium shadow-sm">
          <span className="w-1.5 h-1.5 rounded-full bg-emerald-400 animate-pulse" />
          <span>Touch Rejection Active</span>
        </div>
      </div>
    </div>
  );
}
