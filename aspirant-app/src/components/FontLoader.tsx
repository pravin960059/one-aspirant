'use client';

import React, { useEffect, useState } from 'react';

interface FontLoaderProps {
  needsTamil: boolean;
}

/**
 * Lazy font loader for 4G performance optimization.
 * Defers loading the ~400KB Noto Sans Tamil font until the user explicitly
 * selects Tamil or Bilingual language mode, or enters a Tamil syllabus page.
 */
export const FontLoader: React.FC<FontLoaderProps> = ({ needsTamil }) => {
  const [loaded, setLoaded] = useState(false);

  useEffect(() => {
    if (!needsTamil || loaded) return;

    // Check if font is already linked
    if (document.getElementById('noto-sans-tamil-font')) {
      setLoaded(true);
      return;
    }

    const preconnect1 = document.createElement('link');
    preconnect1.rel = 'preconnect';
    preconnect1.href = 'https://fonts.googleapis.com';

    const preconnect2 = document.createElement('link');
    preconnect2.rel = 'preconnect';
    preconnect2.href = 'https://fonts.gstatic.com';
    preconnect2.crossOrigin = 'anonymous';

    const link = document.createElement('link');
    link.id = 'noto-sans-tamil-font';
    link.rel = 'stylesheet';
    link.href = 'https://fonts.googleapis.com/css2?family=Noto+Sans+Tamil:wght@400;500;600;700;800&display=swap';

    document.head.appendChild(preconnect1);
    document.head.appendChild(preconnect2);
    document.head.appendChild(link);

    link.onload = () => setLoaded(true);
  }, [needsTamil, loaded]);

  return null;
};
