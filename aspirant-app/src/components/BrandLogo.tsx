'use client';

import React from 'react';
import Link from 'next/link';

interface BrandLogoProps {
  size?: 'sm' | 'md' | 'lg';
  showTagline?: boolean;
  clickable?: boolean;
  variant?: 'light' | 'dark';
  className?: string;
}

export const BrandLogo: React.FC<BrandLogoProps> = ({
  size = 'md',
  showTagline = true,
  clickable = true,
  variant = 'light',
  className = ''
}) => {
  const crestSizes = {
    sm: 'w-7 h-7 text-xs rounded-lg',
    md: 'w-9 h-9 text-sm rounded-xl',
    lg: 'w-11 h-11 text-base rounded-2xl'
  };

  const titleSizes = {
    sm: 'text-sm font-extrabold',
    md: 'text-base font-extrabold',
    lg: 'text-xl font-black'
  };

  const isDark = variant === 'dark';

  const content = (
    <div className={`flex items-center gap-2.5 ${className}`}>
      {/* 1% Emerald / Slate Crest Logo */}
      <div
        className={`${crestSizes[size]} relative bg-gradient-to-br from-[#062017] via-[#0b2a20] to-[#041a12] border border-emerald-500/40 shadow-sm flex items-center justify-center font-black tracking-tighter text-emerald-400 select-none group-hover:border-emerald-400 transition-all shrink-0`}
      >
        <span className="bg-gradient-to-r from-emerald-300 via-emerald-400 to-teal-300 bg-clip-text text-transparent font-black drop-shadow-xs">
          1%
        </span>
        <div className="absolute -top-0.5 -right-0.5 w-1.5 h-1.5 bg-amber-400 rounded-full shadow-xs shadow-amber-400/50" />
      </div>

      {/* Brand Typography & Tagline */}
      <div className="flex flex-col leading-tight select-none">
        <div className="flex items-center gap-1.5 sm:gap-2">
          <span
            className={`${titleSizes[size]} tracking-tight hidden sm:inline ${
              isDark ? 'text-white' : 'text-slate-900'
            }`}
          >
            One Percent Aspirants
          </span>
          <span
            className={`text-xs font-black tracking-tight sm:hidden ${
              isDark ? 'text-white' : 'text-slate-900'
            }`}
          >
            1% Aspirants
          </span>
          <span
            className={`hidden sm:inline-flex text-[9px] font-black uppercase tracking-wider px-1.5 py-0.5 rounded shadow-2xs border ${
              isDark
                ? 'bg-emerald-950/80 text-emerald-300 border-emerald-600/50'
                : 'bg-emerald-100/90 text-emerald-900 border-emerald-300/80'
            }`}
          >
            TNPSC W3Prep
          </span>
        </div>
        {showTagline && (
          <p
            className={`text-[10px] hidden sm:block font-medium tracking-tight ${
              isDark ? 'text-emerald-300/75' : 'text-emerald-800/80'
            }`}
          >
            The 1% Circle for TNPSC Mastery
          </p>
        )}
      </div>
    </div>
  );

  if (clickable) {
    return (
      <Link href="/" className="group inline-flex items-center hover:opacity-95 transition-opacity">
        {content}
      </Link>
    );
  }

  return content;
};
