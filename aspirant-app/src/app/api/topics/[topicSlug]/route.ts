import { NextRequest, NextResponse } from 'next/server';
import { dbAdapter } from '@/lib/db-adapter.server';

export async function GET(
  request: NextRequest,
  context: { params: Promise<{ topicSlug: string }> }
) {
  try {
    const { topicSlug } = await context.params;
    const topic = await dbAdapter.getTopicBySlug(topicSlug);

    if (!topic) {
      return NextResponse.json(
        { success: false, error: `Topic '${topicSlug}' not found` },
        { status: 404 }
      );
    }

    // Fetch study pillars in both Tamil and English
    const [pillarTa, pillarEn] = await Promise.all([
      dbAdapter.getStudyPillars(topicSlug, 'ta'),
      dbAdapter.getStudyPillars(topicSlug, 'en')
    ]);

    return NextResponse.json({
      success: true,
      data: {
        topic,
        pillars: {
          ta: pillarTa || null,
          en: pillarEn || null
        }
      }
    });
  } catch (err: any) {
    return NextResponse.json(
      { success: false, error: err.message || 'Failed to fetch topic details' },
      { status: 500 }
    );
  }
}

