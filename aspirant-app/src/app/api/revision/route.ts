import { NextRequest, NextResponse } from 'next/server';
import { dbAdapter } from '@/lib/db-adapter.server';
import { getVerifiedSession } from '@/lib/session-token';
import { getServiceClient } from '@/lib/user-identity';

/**
 * Revision queue (P3b) — due SM-2 items per user from user_question_progress.
 * GET  /api/revision -> due items (joined with question stems server-side)
 * POST /api/revision { action: 'mastered', question_id } -> mark mastered
 */
export async function GET(request: NextRequest) {
  const session = await getVerifiedSession(request);
  if (!session) {
    return NextResponse.json({ success: false, error: 'UNAUTHORIZED', message: 'Sign in required.' }, { status: 401 });
  }
  const db = getServiceClient();
  if (!db) {
    return NextResponse.json({ success: false, error: 'SERVICE_UNAVAILABLE' }, { status: 503 });
  }

  const today = new Date().toISOString().split('T')[0];
  const { data, error } = await db
    .from('user_question_progress')
    .select('question_id, easiness, interval_days, repetitions, lapses, next_review_date, mastered, last_attempted_at')
    .eq('user_id', session.sub)
    .eq('mastered', false)
    .or(`next_review_date.is.null,next_review_date.lte.${today}`)
    .order('next_review_date', { ascending: true, nullsFirst: true })
    .limit(200);

  if (error) {
    return NextResponse.json({ success: false, error: 'Failed to load revision queue.' }, { status: 500 });
  }

  const items = await Promise.all(
    (data || []).map(async (row: any) => {
      const q = await dbAdapter.getQuestionById(row.question_id).catch(() => null);
      return {
        question_id: row.question_id,
        question_number: q?.question_number ?? 0,
        exam_name: q?.exam_name,
        question_stem_ta: q?.question_stem_ta || '',
        question_stem_en: q?.question_stem_en || '',
        correct_answer: q?.correct_answer || 'A',
        selected_wrong_option: null,
        trap_type: 'Spaced Repetition',
        mistake_explanation_ta: q?.step_by_step_explanation_ta || '',
        mistake_explanation_en: q?.step_by_step_explanation_en || '',
        times_mistaken: (row.lapses ?? 0) + 1,
        last_attempted_at: row.last_attempted_at,
        mastered: false,
        next_review_date: row.next_review_date,
        interval_days: row.interval_days,
        easiness: Number(row.easiness),
        repetitions: row.repetitions,
      };
    })
  );

  return NextResponse.json({ success: true, data: items });
}

export async function POST(request: NextRequest) {
  const session = await getVerifiedSession(request);
  if (!session) {
    return NextResponse.json({ success: false, error: 'UNAUTHORIZED', message: 'Sign in required.' }, { status: 401 });
  }
  const db = getServiceClient();
  if (!db) {
    return NextResponse.json({ success: false, error: 'SERVICE_UNAVAILABLE' }, { status: 503 });
  }
  const body = await request.json().catch(() => ({}));
  if (body.action !== 'mastered' || typeof body.question_id !== 'string' || !body.question_id) {
    return NextResponse.json({ success: false, error: 'Expected { action: "mastered", question_id }.' }, { status: 400 });
  }
  const { error } = await db
    .from('user_question_progress')
    .upsert(
      {
        user_id: session.sub,
        question_id: body.question_id,
        mastered: true,
        last_attempted_at: new Date().toISOString(),
        updated_at: new Date().toISOString(),
      },
      { onConflict: 'user_id,question_id' }
    );
  if (error) {
    return NextResponse.json({ success: false, error: 'Failed to update revision item.' }, { status: 500 });
  }
  return NextResponse.json({ success: true });
}
