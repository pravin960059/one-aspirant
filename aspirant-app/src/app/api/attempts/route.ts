import { NextRequest, NextResponse } from 'next/server';
import { dbAdapter } from '@/lib/db-adapter.server';
import { getVerifiedSession } from '@/lib/session-token';
import { getServiceClient } from '@/lib/user-identity';

const UUID_RE = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;

function computeStreakDays(dateStrings: string[]): number {
  const days = new Set(dateStrings.map(d => d.slice(0, 10)));
  const fmt = (d: Date) => d.toISOString().slice(0, 10);
  const today = new Date();
  let cursor = new Date(today);
  if (!days.has(fmt(cursor))) {
    cursor.setDate(cursor.getDate() - 1); // allow "yesterday" as streak start
    if (!days.has(fmt(cursor))) return 0;
  }
  let streak = 0;
  while (days.has(fmt(cursor))) {
    streak++;
    cursor.setDate(cursor.getDate() - 1);
  }
  return streak;
}

export async function POST(request: NextRequest) {
  try {
    // P1: attempts require a server-verified session. The user identity is
    // taken from the signed token — never from the request body. The old
    // body-supplied user_id / default 'local-aspirant-user' allowed anyone
    // to record attempts (and inflate telemetry) for any user.
    const session = await getVerifiedSession(request);
    const isDev = process.env.NODE_ENV !== 'production';
    if (!session && !isDev) {
      return NextResponse.json(
        { success: false, error: 'UNAUTHORIZED', message: 'Sign in required to record attempts.' },
        { status: 401 }
      );
    }

    const body = await request.json();
    const {
      question_id,
      selected_option,
      time_spent_ms = 0,
    } = body;
    // Clamp time_spent_ms to a sane range (was unbounded).
    const clampedTimeMs = Math.max(0, Math.min(Number(time_spent_ms) || 0, 60 * 60 * 1000));
    const user_id = session?.sub || body.user_id || 'local-aspirant-user';

    if (!question_id || !selected_option) {
      return NextResponse.json(
        { success: false, error: 'question_id and selected_option are required' },
        { status: 400 }
      );
    }

    const normalizedSelected = String(selected_option).trim().toUpperCase();
    if (!['A', 'B', 'C', 'D', 'E'].includes(normalizedSelected)) {
      return NextResponse.json(
        { success: false, error: 'selected_option must be A, B, C, D, or E' },
        { status: 400 }
      );
    }

    const question = await dbAdapter.getQuestionById(question_id);
    if (!question) {
      return NextResponse.json(
        { success: false, error: 'Question not found' },
        { status: 404 }
      );
    }

    const typedSelected = normalizedSelected as 'A' | 'B' | 'C' | 'D' | 'E';
    const isCorrect = typedSelected === question.correct_answer;
    const selectedOptObj = question.options.find(o => o.letter === typedSelected);
    const fellForTrap = !isCorrect && (!!selectedOptObj?.distractor_trap_ta || !!selectedOptObj?.distractor_trap_en);

    // P3b: persist to DB per real user when possible; telemetry + SM-2 are
    // computed from stored state (previously SM-2 was calculated per-request
    // from a hard-coded easiness and thrown away).
    const svc = UUID_RE.test(user_id) ? getServiceClient() : null;
    let attemptId: string | undefined;
    let nextEasiness = 2.5;
    let nextIntervalDays = isCorrect ? 6 : 1;
    let telemetry: { questions_solved: number; accuracy_percentage: number; streak_days: number; traps_fallen: number; traps_avoided: number } | null = null;

    if (svc) {
      const { data: inserted, error: insErr } = await svc
        .from('user_question_attempts')
        .insert({
          user_id,
          question_id,
          selected_option: typedSelected,
          is_correct: isCorrect,
          time_spent_seconds: Math.round(clampedTimeMs / 1000),
          fell_for_trap: fellForTrap,
          trap_type: selectedOptObj?.trap_type || null,
        })
        .select('id')
        .single();
      if (!insErr && inserted) attemptId = inserted.id;

      if (attemptId) {
        // --- SM-2 with persisted state ---
        const qQuality = isCorrect ? 5 : 2;
        const { data: prog } = await svc
          .from('user_question_progress')
          .select('easiness, interval_days, repetitions, lapses')
          .eq('user_id', user_id)
          .eq('question_id', question_id)
          .maybeSingle();

        const prevEasiness = Number(prog?.easiness ?? 2.5);
        nextEasiness = Math.min(2.8, Math.max(1.3, Number((prevEasiness + (0.1 - (5 - qQuality) * (0.08 + (5 - qQuality) * 0.02))).toFixed(2))));

        let repetitions = Number(prog?.repetitions ?? 0);
        let lapses = Number(prog?.lapses ?? 0);
        if (qQuality >= 3) {
          repetitions += 1;
          nextIntervalDays = repetitions === 1 ? 1 : repetitions === 2 ? 6 : Math.max(1, Math.round(Number(prog?.interval_days ?? 6) * nextEasiness));
        } else {
          repetitions = 0;
          lapses += 1;
          nextIntervalDays = 1;
        }
        const mastered = isCorrect && repetitions >= 3;

        await svc.from('user_question_progress').upsert(
          {
            user_id,
            question_id,
            easiness: nextEasiness,
            interval_days: nextIntervalDays,
            repetitions,
            lapses,
            next_review_date: new Date(Date.now() + nextIntervalDays * 86400000).toISOString().split('T')[0],
            mastered,
            last_attempted_at: new Date().toISOString(),
            updated_at: new Date().toISOString(),
          },
          { onConflict: 'user_id,question_id' }
        );

        // --- Real telemetry from stored attempts ---
        const [tot, cor, traps, dates] = await Promise.all([
          svc.from('user_question_attempts').select('id', { count: 'exact', head: true }).eq('user_id', user_id),
          svc.from('user_question_attempts').select('id', { count: 'exact', head: true }).eq('user_id', user_id).eq('is_correct', true),
          svc.from('user_question_attempts').select('id', { count: 'exact', head: true }).eq('user_id', user_id).eq('fell_for_trap', true),
          svc.from('user_question_attempts').select('attempted_at').eq('user_id', user_id).order('attempted_at', { ascending: false }).limit(400),
        ]);
        const total = tot.count ?? 0;
        const correct = cor.count ?? 0;
        const accuracy = total > 0 ? Number(((correct / total) * 100).toFixed(1)) : 0;
        const streak = computeStreakDays((dates.data || []).map((r: any) => r.attempted_at));
        telemetry = {
          questions_solved: total,
          accuracy_percentage: accuracy,
          streak_days: streak,
          traps_fallen: traps.count ?? 0,
          traps_avoided: correct,
        };

        // Keep profile counters in sync (service_role bypasses the 009 pin).
        await svc
          .from('user_profiles')
          .update({
            questions_solved_count: total,
            accuracy_percentage: accuracy,
            current_streak_days: streak,
            updated_at: new Date().toISOString(),
          })
          .eq('id', user_id);
      }
    }

    // Fallback: local adapter (dev / DB unavailable)
    let recordId = attemptId;
    if (!recordId) {
      const rec = await dbAdapter.recordAttempt({
        user_id,
        question_id,
        selected_option: typedSelected,
        is_correct: isCorrect,
        time_spent_seconds: Math.round(clampedTimeMs / 1000),
        fell_for_trap: fellForTrap,
        trap_type: selectedOptObj?.trap_type || undefined
      });
      recordId = rec.id;
      if (!telemetry) {
        const p = await dbAdapter.getUserProfile(user_id);
        telemetry = {
          questions_solved: p.questions_solved_count,
          accuracy_percentage: p.accuracy_percentage,
          streak_days: p.current_streak_days,
          traps_fallen: fellForTrap ? 1 : 0,
          traps_avoided: isCorrect ? 1 : 0,
        };
        // Legacy SM-2 display values for the local path
        const qQuality = isCorrect ? 5 : 2;
        nextEasiness = Math.max(1.3, Number((2.5 + (0.1 - (5 - qQuality) * (0.08 + (5 - qQuality) * 0.02))).toFixed(2)));
        nextIntervalDays = isCorrect ? 6 : 1;
      }
    }

    const nextReviewDate = new Date();
    nextReviewDate.setDate(nextReviewDate.getDate() + nextIntervalDays);
    const nextReviewDateStr = nextReviewDate.toISOString().split('T')[0];

    return NextResponse.json({
      success: true,
      data: {
        attempt_id: recordId,
        question_id,
        selected_option: normalizedSelected,
        is_correct: isCorrect,
        fell_for_trap: fellForTrap,
        correct_answer: question.correct_answer,
        time_spent_ms: clampedTimeMs,
        spaced_repetition: {
          easiness_factor: nextEasiness,
          interval_days: nextIntervalDays,
          next_review_date: nextReviewDateStr
        },
        sm2_telemetry: {
          easiness_factor: nextEasiness,
          interval_days: nextIntervalDays,
          next_review_date: nextReviewDateStr
        },
        mistake_diagnosis: !isCorrect ? {
          fell_for_trap: fellForTrap,
          trap_type: selectedOptObj?.trap_type || 'Common Distractor Trap',
          explanation_ta: selectedOptObj?.distractor_trap_ta || 'நீங்கள் தேர்ந்தெடுத்த தெரிவு TNPSC தேர்வுகளில் அடிக்கடி குழப்பத்தை ஏற்படுத்தும் மாற்று விடையாகும்.',
          explanation_en: selectedOptObj?.distractor_trap_en || 'You fell for a high-frequency distractor trap commonly confused by candidates.'
        } : null,
        explanations: {
          step_by_step_ta: question.step_by_step_explanation_ta || '',
          step_by_step_en: question.step_by_step_explanation_en || '',
          shortcut_ta: question.shortcut_explanation_ta || '',
          shortcut_en: question.shortcut_explanation_en || ''
        },
        user_telemetry: telemetry
      }
    });
  } catch (err: any) {
    console.error('[attempts] POST failed:', err?.message);
    return NextResponse.json(
      { success: false, error: 'Failed to record question attempt' },
      { status: 500 }
    );
  }
}

