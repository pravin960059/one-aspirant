import { NextRequest, NextResponse } from 'next/server';
import { dbAdapter } from '@/lib/db-adapter.server';
import { getVerifiedSession } from '@/lib/session-token';
import { getServiceClient, getUserById } from '@/lib/user-identity';

/**
 * GET /api/subjects (P3b)
 * Guest: subjects with mastery 0, no telemetry fields.
 * Signed-in: real per-user telemetry from user_profiles + per-subject
 * mastery computed from stored attempts (seed subject mapping server-side).
 */
export async function GET(request: NextRequest) {
  try {
    const subjects = await dbAdapter.getSubjects();
    const session = await getVerifiedSession(request);

    let userFields: Record<string, number> = {};
    const masteryBySlug = new Map<string, number>();

    if (session) {
      const profile = await getUserById(session.sub).catch(() => null);
      if (profile) {
        userFields = {
          user_streak: profile.current_streak_days,
          user_solved: profile.questions_solved_count,
          user_accuracy: profile.accuracy_percentage,
        };

        // Per-subject mastery from real attempts.
        const svc = getServiceClient();
        if (svc) {
          const { data: attempts } = await svc
            .from('user_question_attempts')
            .select('question_id, is_correct')
            .eq('user_id', session.sub)
            .limit(5000);
          if (attempts && attempts.length > 0) {
            const allQ = await dbAdapter.getQuestions({});
            const subjByQ = new Map(allQ.map(q => [q.id, q.subject_slug]));
            const perSubj = new Map<string, { total: number; correct: number }>();
            for (const a of attempts as any[]) {
              const slug = subjByQ.get(a.question_id);
              if (!slug) continue;
              const cur = perSubj.get(slug) || { total: 0, correct: 0 };
              cur.total++;
              if (a.is_correct) cur.correct++;
              perSubj.set(slug, cur);
            }
            perSubj.forEach((v, slug) => {
              masteryBySlug.set(slug, v.total > 0 ? Math.round((v.correct / v.total) * 100) : 0);
            });
          }
        }
      }
    }

    const enriched = await Promise.all(
      subjects.map(async (subj) => {
        const topics = await dbAdapter.getTopicsBySubject(subj.slug);
        return {
          ...subj,
          topic_count: topics.length,
          mastery_percentage: masteryBySlug.get(subj.slug) ?? 0,
        };
      })
    );

    return NextResponse.json({
      success: true,
      data: enriched,
      ...userFields,
    });
  } catch (err: any) {
    return NextResponse.json(
      { success: false, error: 'Failed to fetch subjects' },
      { status: 500 }
    );
  }
}
