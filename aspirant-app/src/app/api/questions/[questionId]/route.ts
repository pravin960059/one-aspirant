import { NextRequest, NextResponse } from 'next/server';
import { dbAdapter } from '@/lib/db-adapter.server';

/** GET /api/questions/[questionId] — single question lookup (P3a; used to resolve bookmarked questions). */
export async function GET(
  _request: NextRequest,
  context: { params: Promise<{ questionId: string }> }
) {
  try {
    const { questionId } = await context.params;
    const question = await dbAdapter.getQuestionById(decodeURIComponent(questionId));
    if (!question) {
      return NextResponse.json({ success: false, error: 'Question not found' }, { status: 404 });
    }
    return NextResponse.json({ success: true, data: question });
  } catch {
    return NextResponse.json({ success: false, error: 'Failed to load question.' }, { status: 500 });
  }
}
