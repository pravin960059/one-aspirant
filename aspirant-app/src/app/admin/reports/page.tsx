'use client';

import React, { useState, useEffect, useMemo } from 'react';
import Link from 'next/link';
import {
  Flag,
  CheckCircle2,
  Clock,
  ExternalLink,
  Edit3,
  Filter,
  Check,
  Search,
  AlertTriangle,
  ArrowRight
} from 'lucide-react';
import { dbAdapter } from '@/lib/db-adapter';
import { QuestionReport, ReportIssueType } from '@/types';
import { AdminNav } from '@/components/AdminNav';

export default function AdminReportsQueuePage() {
  const [reports, setReports] = useState<QuestionReport[]>([]);
  const [loading, setLoading] = useState<boolean>(true);
  const [statusFilter, setStatusFilter] = useState<'all' | 'pending' | 'resolved'>('all');
  const [issueTypeFilter, setIssueTypeFilter] = useState<string>('all');
  const [resolvingId, setResolvingId] = useState<string | null>(null);

  useEffect(() => {
    async function loadReports() {
      setLoading(true);
      const reps = await dbAdapter.getReports();
      setReports(reps);
      setLoading(false);
    }
    loadReports();
  }, []);

  const handleResolveReport = async (reportId: string) => {
    setResolvingId(reportId);
    await dbAdapter.resolveReport(reportId);
    setReports(prev =>
      prev.map(r =>
        r.id === reportId
          ? { ...r, status: 'resolved', resolved_at: new Date().toISOString() }
          : r
      )
    );
    setResolvingId(null);
  };

  const filteredReports = useMemo(() => {
    return reports.filter(r => {
      if (statusFilter !== 'all' && r.status !== statusFilter) return false;
      if (issueTypeFilter !== 'all' && r.issue_type !== issueTypeFilter) return false;
      return true;
    });
  }, [reports, statusFilter, issueTypeFilter]);

  const pendingCount = reports.filter(r => r.status === 'pending').length;
  const resolvedCount = reports.filter(r => r.status === 'resolved').length;

  const issueLabels: Record<ReportIssueType, { label: string; color: string }> = {
    typo: { label: 'Typo / Spelling', color: 'bg-blue-50 text-blue-700 border-blue-200' },
    incorrect_key: { label: 'Incorrect Key', color: 'bg-rose-50 text-rose-700 border-rose-200' },
    bad_formula: { label: 'KaTeX / Formula', color: 'bg-purple-50 text-purple-700 border-purple-200' },
    missing_diagram: { label: 'Missing Diagram', color: 'bg-amber-50 text-amber-700 border-amber-200' },
    other: { label: 'Other Feedback', color: 'bg-slate-50 text-slate-700 border-slate-200' }
  };

  return (
    <div className="min-h-screen bg-[#f3f6f4] text-slate-900 flex flex-col font-sans">
      <AdminNav />

      <main className="flex-1 max-w-[1440px] w-full mx-auto p-4 md:p-6 space-y-4">
        {/* Header */}
        <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-3">
          <div>
            <h1 className="text-xl font-black text-slate-900 flex items-center gap-2">
              <Flag className="w-6 h-6 text-rose-600" />
              Student Question Error Reports Queue
            </h1>
            <p className="text-xs text-slate-500 mt-0.5">
              Triage crowd-sourced mistake reports from candidates with 1-click studio links and resolution tracking.
            </p>
          </div>

          <div className="flex items-center gap-2">
            <span className="text-xs font-bold px-3 py-1 rounded-full bg-rose-100 text-rose-800 border border-rose-200">
              {pendingCount} Pending Resolution
            </span>
            <span className="text-xs font-bold px-3 py-1 rounded-full bg-emerald-100 text-emerald-800 border border-emerald-200">
              {resolvedCount} Resolved
            </span>
          </div>
        </div>

        {/* Filter Bar */}
        <div className="bg-white p-3.5 rounded-2xl border border-slate-200 shadow-xs flex flex-wrap items-center justify-between gap-3 text-xs">
          <div className="flex items-center gap-2">
            <span className="font-bold text-slate-500 flex items-center gap-1 text-[11px]">
              <Filter className="w-3.5 h-3.5" /> Filter Status:
            </span>
            <div className="flex bg-slate-100 p-0.5 rounded-lg border border-slate-200 font-bold">
              <button
                onClick={() => setStatusFilter('all')}
                className={`px-3 py-1 rounded-md transition-all ${
                  statusFilter === 'all' ? 'bg-white text-slate-900 shadow-2xs' : 'text-slate-600'
                }`}
              >
                All ({reports.length})
              </button>
              <button
                onClick={() => setStatusFilter('pending')}
                className={`px-3 py-1 rounded-md transition-all ${
                  statusFilter === 'pending' ? 'bg-rose-600 text-white shadow-2xs' : 'text-slate-600'
                }`}
              >
                Pending ({pendingCount})
              </button>
              <button
                onClick={() => setStatusFilter('resolved')}
                className={`px-3 py-1 rounded-md transition-all ${
                  statusFilter === 'resolved' ? 'bg-emerald-600 text-white shadow-2xs' : 'text-slate-600'
                }`}
              >
                Resolved ({resolvedCount})
              </button>
            </div>
          </div>

          {/* Issue Type selector */}
          <div className="flex items-center gap-2">
            <span className="font-bold text-slate-500 text-[11px]">Issue Category:</span>
            <select
              value={issueTypeFilter}
              onChange={e => setIssueTypeFilter(e.target.value)}
              className="p-1.5 px-3 bg-slate-50 border border-slate-200 rounded-lg font-bold text-slate-800 text-xs"
            >
              <option value="all">All Categories</option>
              <option value="typo">Typo / Spelling</option>
              <option value="incorrect_key">Incorrect Key</option>
              <option value="bad_formula">KaTeX / Formula</option>
              <option value="missing_diagram">Missing Diagram</option>
              <option value="other">Other</option>
            </select>
          </div>
        </div>

        {/* Reports Queue List */}
        <div className="space-y-3">
          {filteredReports.length === 0 ? (
            <div className="bg-white p-12 text-center rounded-2xl border border-slate-200 text-slate-400 space-y-2">
              <CheckCircle2 className="w-10 h-10 text-emerald-500 mx-auto" />
              <p className="font-bold text-sm text-slate-800">No reports in this category.</p>
              <p className="text-xs">All student issues have been verified and resolved!</p>
            </div>
          ) : (
            filteredReports.map(report => {
              const meta = issueLabels[report.issue_type] || issueLabels.other;
              const isResolved = report.status === 'resolved';

              return (
                <div
                  key={report.id}
                  className={`p-4 rounded-2xl border shadow-xs transition-all flex flex-col md:flex-row md:items-center justify-between gap-4 ${
                    isResolved
                      ? 'bg-white border-slate-200 opacity-80'
                      : 'bg-white border-rose-200 hover:border-rose-300'
                  }`}
                >
                  {/* Left: Info */}
                  <div className="space-y-1.5 flex-1">
                    <div className="flex flex-wrap items-center gap-2 text-xs">
                      <span className="font-mono text-[11px] font-bold text-slate-400">
                        {report.id}
                      </span>
                      <span className="font-black text-slate-900 text-sm">
                        Question #{report.question_number}
                      </span>
                      <span className="text-[11px] text-slate-500 font-semibold">
                        • {report.exam_name || report.exam_id || 'TNPSC Paper'}
                      </span>
                      <span className={`px-2 py-0.5 rounded-full text-[10px] font-extrabold border ${meta.color}`}>
                        {meta.label}
                      </span>
                      <span
                        className={`px-2 py-0.5 rounded-full text-[10px] font-extrabold ${
                          isResolved
                            ? 'bg-emerald-100 text-emerald-800'
                            : 'bg-rose-100 text-rose-800 animate-pulse'
                        }`}
                      >
                        {isResolved ? 'Resolved' : 'Pending Review'}
                      </span>
                    </div>

                    <p className="text-xs text-slate-800 font-medium bg-slate-50 p-2.5 rounded-xl border border-slate-100">
                      "{report.description}"
                    </p>

                    <div className="flex items-center gap-3 text-[11px] text-slate-400 font-medium">
                      <span>Reported by: <strong className="text-slate-600">{report.reporter_name || 'Aspirant'}</strong></span>
                      <span>•</span>
                      <span>Time: {new Date(report.created_at).toLocaleString()}</span>
                      {report.resolved_at && (
                        <>
                          <span>•</span>
                          <span className="text-emerald-600">Resolved at: {new Date(report.resolved_at).toLocaleTimeString()}</span>
                        </>
                      )}
                    </div>
                  </div>

                  {/* Right: Actions */}
                  <div className="flex items-center gap-2 shrink-0">
                    <Link
                      href={`/admin/questions/${report.question_id}`}
                      className="inline-flex items-center gap-1.5 px-3 py-2 rounded-xl bg-emerald-700 hover:bg-emerald-800 text-white font-bold text-xs shadow-2xs transition-all hover:scale-105"
                      title="Open in HITL Split-Screen Studio"
                    >
                      <Edit3 className="w-3.5 h-3.5" />
                      <span>Fix in Studio</span>
                    </Link>

                    {!isResolved && (
                      <button
                        onClick={() => handleResolveReport(report.id)}
                        disabled={resolvingId === report.id}
                        className="inline-flex items-center gap-1.5 px-3 py-2 rounded-xl bg-slate-100 hover:bg-emerald-100 text-slate-700 hover:text-emerald-900 border border-slate-300 font-bold text-xs transition-colors"
                      >
                        <Check className="w-3.5 h-3.5 text-emerald-600" />
                        <span>{resolvingId === report.id ? 'Saving...' : 'Mark Resolved'}</span>
                      </button>
                    )}
                  </div>
                </div>
              );
            })
          )}
        </div>
      </main>
    </div>
  );
}

