'use client';

import React, { useState, useEffect } from 'react';
import Link from 'next/link';
import { usePathname } from 'next/navigation';
import {
  Shield,
  LayoutDashboard,
  FileQuestion,
  BookOpen,
  UploadCloud,
  Flag,
  ArrowLeft,
  ExternalLink
} from 'lucide-react';
import { dbAdapter } from '@/lib/db-adapter';

export const AdminNav: React.FC = () => {
  const pathname = usePathname();
  const [pendingReportCount, setPendingReportCount] = useState<number>(0);

  useEffect(() => {
    async function loadReports() {
      try {
        const reps = await dbAdapter.getReports();
        setPendingReportCount(reps.filter(r => r.status === 'pending').length);
      } catch (e) {
        // ignore
      }
    }
    loadReports();
  }, []);

  const navItems = [
    { href: '/admin', label: 'Dashboard', icon: <LayoutDashboard className="w-4 h-4" /> },
    { href: '/admin/questions', label: 'Question Studio', icon: <FileQuestion className="w-4 h-4" /> },
    { href: '/admin/topics', label: '5-Pillar CMS', icon: <BookOpen className="w-4 h-4" /> },
    { href: '/admin/import', label: 'Bulk Importer', icon: <UploadCloud className="w-4 h-4" /> },
    {
      href: '/admin/reports',
      label: 'Student Reports',
      icon: <Flag className="w-4 h-4" />,
      badge: pendingReportCount > 0 ? pendingReportCount : undefined
    }
  ];

  return (
    <header className="sticky top-0 z-40 bg-slate-950 text-white border-b border-slate-800 shadow-md font-sans">
      <div className="max-w-[1440px] mx-auto px-4 py-2.5 flex items-center justify-between">
        {/* Brand & Title */}
        <div className="flex items-center gap-3">
          <Link
            href="/"
            className="p-1.5 rounded-lg bg-slate-900 text-slate-300 hover:text-white border border-slate-700 hover:border-slate-500 flex items-center gap-1.5 text-xs font-bold transition-colors"
            title="Return to Student Interface"
          >
            <ArrowLeft className="w-3.5 h-3.5" />
            <span className="hidden sm:inline">Student Portal</span>
          </Link>
          <div className="h-5 w-px bg-slate-800" />
          <div className="flex items-center gap-2">
            <div className="w-7 h-7 rounded-lg bg-rose-600 flex items-center justify-center text-white shadow-xs">
              <Shield className="w-4 h-4" />
            </div>
            <div>
              <span className="text-xs font-black tracking-tight text-white flex items-center gap-1.5">
                One Percent Aspirants • Admin Studio
              </span>
              <p className="text-[10px] text-slate-400">
                TNPSC Admin & Syllabus Studio • Verified HITL Workflow
              </p>
            </div>
          </div>
        </div>

        {/* Navigation Tabs */}
        <nav className="flex items-center gap-1 overflow-x-auto py-1">
          {navItems.map((item) => {
            const isActive =
              item.href === '/admin'
                ? pathname === '/admin'
                : pathname.startsWith(item.href);

            return (
              <Link
                key={item.href}
                href={item.href}
                className={`flex items-center gap-1.5 px-3 py-1.5 rounded-lg text-xs font-bold transition-all whitespace-nowrap ${isActive
                    ? 'bg-rose-600 text-white shadow-xs'
                    : 'text-slate-300 hover:text-white hover:bg-slate-900'
                  }`}
              >
                {item.icon}
                <span>{item.label}</span>
                {item.badge !== undefined && (
                  <span className="ml-1 px-1.5 py-0.2 rounded-full text-[10px] bg-amber-400 text-slate-950 font-black animate-pulse">
                    {item.badge}
                  </span>
                )}
              </Link>
            );
          })}
        </nav>
      </div>
    </header>
  );
};

