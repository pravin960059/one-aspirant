import { NextResponse } from 'next/server';
import { dbAdapter } from '@/lib/db-adapter.server';

export async function GET() {
  try {
    const subjects = await dbAdapter.getSubjects();
    const userProfile = await dbAdapter.getUserProfile();

    // Enrich subjects with mastery percentage and topic count
    const enriched = await Promise.all(
      subjects.map(async (subj) => {
        const topics = await dbAdapter.getTopicsBySubject(subj.slug);
        // Estimate mastery percentage based on user telemetry
        const mockMastery = Math.min(100, Math.max(15, Math.round(userProfile.accuracy_percentage * (0.8 + (subj.display_order % 4) * 0.1))));
        return {
          ...subj,
          topic_count: topics.length,
          mastery_percentage: mockMastery
        };
      })
    );

    return NextResponse.json({
      success: true,
      data: enriched,
      user_streak: userProfile.current_streak_days,
      user_solved: userProfile.questions_solved_count,
      user_accuracy: userProfile.accuracy_percentage
    });
  } catch (err: any) {
    return NextResponse.json(
      { success: false, error: err.message || 'Failed to fetch subjects' },
      { status: 500 }
    );
  }
}

