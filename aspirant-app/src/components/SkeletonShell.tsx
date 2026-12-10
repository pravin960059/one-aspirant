'use client';

import React from 'react';

export const QuestionCardSkeleton: React.FC = () => (
  <div className="bg-white rounded-2xl border border-slate-200/80 p-5 space-y-4 animate-pulse shadow-xs">
    <div className="flex items-center justify-between pb-3 border-b border-slate-100">
      <div className="flex items-center gap-2">
        <div className="h-5 w-24 bg-slate-200 rounded-md" />
        <div className="h-5 w-16 bg-emerald-100 rounded-md" />
      </div>
      <div className="h-6 w-8 bg-slate-100 rounded-lg" />
    </div>

    <div className="space-y-2 py-2">
      <div className="h-4 w-11/12 bg-slate-200 rounded" />
      <div className="h-4 w-9/12 bg-slate-200 rounded" />
      <div className="h-4 w-7/12 bg-slate-150 rounded" />
    </div>

    <div className="space-y-2 pt-2">
      {[1, 2, 3, 4, 5].map((i) => (
        <div key={i} className="h-11 w-full bg-slate-100 rounded-xl border border-slate-200/60" />
      ))}
    </div>
  </div>
);

export const TopicSidebarSkeleton: React.FC = () => (
  <div className="p-3 space-y-3 animate-pulse">
    <div className="h-9 w-full bg-slate-200/80 rounded-xl" />
    <div className="space-y-2 pt-2">
      {[1, 2, 3, 4, 5, 6].map((i) => (
        <div key={i} className="p-3 bg-white rounded-xl border border-slate-200/60 flex items-center justify-between">
          <div className="space-y-1.5 flex-1">
            <div className="h-3.5 w-3/4 bg-slate-200 rounded" />
            <div className="h-2.5 w-1/2 bg-slate-150 rounded" />
          </div>
          <div className="h-4 w-10 bg-slate-100 rounded-full" />
        </div>
      ))}
    </div>
  </div>
);

export const WorkspaceSkeleton: React.FC = () => (
  <div className="min-h-screen bg-[#f3f6f4] flex flex-col font-sans">
    {/* Top Navbar Placeholder */}
    <div className="h-14 bg-[#0b2a20] border-b border-[#14532d] flex items-center px-4 justify-between animate-pulse">
      <div className="flex items-center gap-3">
        <div className="w-9 h-9 bg-emerald-500/30 rounded-xl" />
        <div className="h-4 w-36 bg-emerald-500/20 rounded" />
      </div>
      <div className="flex items-center gap-2">
        <div className="h-8 w-24 bg-emerald-900/60 rounded-full" />
        <div className="h-8 w-20 bg-emerald-900/60 rounded-full" />
      </div>
    </div>

    {/* Subject Ribbon Placeholder */}
    <div className="h-10 bg-[#071f17] border-b border-[#1d4d3c] flex items-center px-4 gap-2 overflow-hidden">
      {[1, 2, 3, 4, 5, 6, 7].map((i) => (
        <div key={i} className="h-6 w-24 bg-emerald-900/40 rounded-full shrink-0" />
      ))}
    </div>

    {/* Main Layout Grid Placeholder */}
    <div className="max-w-[1440px] w-full mx-auto p-4 flex gap-5 flex-1">
      <div className="w-80 hidden lg:block bg-white rounded-2xl border border-slate-200 p-4 shrink-0">
        <TopicSidebarSkeleton />
      </div>
      <div className="flex-1 space-y-4">
        <div className="h-12 bg-white rounded-xl border border-slate-200" />
        <QuestionCardSkeleton />
      </div>
    </div>
  </div>
);
