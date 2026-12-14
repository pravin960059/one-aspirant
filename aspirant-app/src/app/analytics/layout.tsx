import type { Metadata } from 'next';
import React from 'react';

// Private/authenticated area: never index (SEO hygiene).
export const metadata: Metadata = {
  robots: { index: false, follow: false },
};

export default function AnalyticsLayout({ children }: { children: React.ReactNode }) {
  return <>{children}</>;
}
