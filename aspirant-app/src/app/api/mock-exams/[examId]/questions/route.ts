import { NextRequest, NextResponse } from 'next/server';
import { dbAdapter } from '@/lib/db-adapter.server';
import { getVerifiedSession } from '@/lib/session-token';

/**
 * GET /api/mock-exams/[examId]/questions (P1b)
 * Mock-exam papers were previously served from the client-bundled seed.
 * They are now served server-side to signed-in users only.
 */
export async function GET(
  request: NextRequest,
  context: { params: Promise<{ examId: string }> }
) {
  try {
    const session = await getVerifiedSession(request);
    if (!session && process.env.NODE_ENV === 'production') {
      return NextResponse.json(
        { success: false, error: 'UNAUTHORIZED', message: 'Sign in required to access mock exams.' },
        { status: 401 }
      );
    }
    const { examId } = await context.params;
    const [meta, questions] = await Promise.all([
      dbAdapter.getMockExamById(examId),
      dbAdapter.getMockExamQuestions(examId),
    ]);
    if (!meta) {
      return NextResponse.json({ success: false, error: 'Exam not found' }, { status: 404 });
    }
    return NextResponse.json({ success: true, data: { meta, questions } });
  } catch (err: any) {
    return NextResponse.json(
      { success: false, error: err.message || 'Failed to load mock exam' },
      { status: 500 }
    );
  }
}
