'use client';

import React, { useState } from 'react';
import { ZoomIn, X, Maximize2 } from 'lucide-react';
import { DiagramWatermark } from './security/ContentShield';

interface DiagramLightboxProps {
  src: string;
  alt?: string;
  caption?: string;
  watermarkText?: string;
}

export const DiagramLightbox: React.FC<DiagramLightboxProps> = ({
  src,
  alt = 'Question Diagram',
  caption,
  watermarkText = 'TNPSC 1% Aspirant • Protected'
}) => {
  const [isOpen, setIsOpen] = useState(false);

  return (
    <>
      <div className="relative group my-3 inline-block cursor-pointer select-none">
        {/* Thumbnail Preview with Dynamic Watermark */}
        <div className="relative overflow-hidden rounded-lg">
          {/* eslint-disable-next-line @next/next/no-img-element */}
          <img
            src={src}
            alt={alt}
            onClick={() => setIsOpen(true)}
            className="max-h-60 max-w-full rounded-lg border border-slate-200 bg-white p-2 shadow-xs transition-transform group-hover:scale-[1.01]"
          />
          <DiagramWatermark userText={watermarkText} />
        </div>

        <button
          type="button"
          onClick={() => setIsOpen(true)}
          className="absolute bottom-3 right-3 bg-slate-900/80 text-white p-1.5 rounded-md backdrop-blur-xs opacity-0 group-hover:opacity-100 transition-opacity flex items-center gap-1 text-[11px] z-20"
          title="Click to Zoom Diagram"
        >
          <ZoomIn className="w-3.5 h-3.5" />
          <span>Zoom</span>
        </button>
      </div>

      {/* Full-Screen Lightbox Modal */}
      {isOpen && (
        <div
          role="dialog"
          aria-modal="true"
          className="fixed inset-0 z-50 bg-slate-950/80 backdrop-blur-xs flex items-center justify-center p-4 animate-fadeIn select-none"
          onClick={() => setIsOpen(false)}
        >
          <div
            className="relative max-w-4xl max-h-[90vh] bg-white rounded-xl shadow-2xl p-4 flex flex-col items-center overflow-hidden"
            onClick={(e) => e.stopPropagation()}
          >
            <div className="w-full flex items-center justify-between pb-2 border-b border-slate-100 mb-2">
              <span className="text-xs font-semibold text-slate-700 flex items-center gap-1.5">
                <Maximize2 className="w-4 h-4 text-emerald-600" />
                {caption || 'TNPSC Official Question Diagram (வினா படம்)'}
              </span>
              <button
                type="button"
                onClick={() => setIsOpen(false)}
                className="p-1 rounded-md text-slate-400 hover:text-slate-800 hover:bg-slate-100 transition-colors"
              >
                <X className="w-5 h-5" />
              </button>
            </div>

            <div className="relative overflow-auto max-h-[75vh] w-full flex items-center justify-center p-2 bg-slate-50 rounded-lg">
              {/* eslint-disable-next-line @next/next/no-img-element */}
              <img
                src={src}
                alt={alt}
                className="max-h-full max-w-full object-contain rounded"
              />
              <DiagramWatermark userText={watermarkText} />
            </div>
          </div>
        </div>
      )}
    </>
  );
};
