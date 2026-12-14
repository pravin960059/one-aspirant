import { NextRequest, NextResponse } from 'next/server';
import { dbAdapter } from '@/lib/db-adapter.server';

/** GET /api/subjects/[subjectSlug]/topics — topic list for a subject (P1b). */
export async function GET(
  _request: NextRequest,
  context: { params: Promise<{ subjectSlug: string }> }
) {
  try {
    const { subjectSlug } = await context.params;
    const topics = await dbAdapter.getTopicsBySubject(subjectSlug);
    return NextResponse.json({ success: true, data: topics });
  } catch (err: any) {
    return NextResponse.json(
      { success: false, error: err.message || 'Failed to fetch topics' },
      { status: 500 }
    );
  }
}
