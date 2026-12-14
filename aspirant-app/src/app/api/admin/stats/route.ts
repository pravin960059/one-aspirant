import { NextRequest, NextResponse } from 'next/server';
import { dbAdapter } from '@/lib/db-adapter.server';

export async function GET(request: NextRequest) {
  try {
    const [questions, subjects, reports] = await Promise.all([
      dbAdapter.getQuestions(),
      dbAdapter.getSubjects(),
      dbAdapter.getReports()
    ]);

    return NextResponse.json({
      success: true,
      data: {
        total_questions: questions.length,
        total_subjects: subjects.length,
        total_reports: reports.length,
        pending_reports: reports.filter(r => r.status === 'pending').length
      }
    });
  } catch (err: any) {
    console.error('[admin/stats] failed:', err?.message);
    return NextResponse.json(
      { success: false, error: 'Failed to fetch admin stats' },
      { status: 500 }
    );
  }
}

