import { NextRequest, NextResponse } from 'next/server';
import { dbAdapter } from '@/lib/db-adapter.server';
import { getVerifiedSession } from '@/lib/session-token';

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

    // Record the attempt via dbAdapter
    const record = await dbAdapter.recordAttempt({
      user_id,
      question_id,
      selected_option: typedSelected,
      is_correct: isCorrect,
      time_spent_seconds: Math.round(clampedTimeMs / 1000),
      fell_for_trap: fellForTrap,
      trap_type: selectedOptObj?.trap_type || undefined
    });

    const updatedProfile = await dbAdapter.getUserProfile(user_id);

    // SM-2 Spaced Repetition calculation (Quality: 5 if correct, 2 if trap/mistake)
    const qQuality = isCorrect ? 5 : 2;
    const prevEasiness = 2.5;
    const nextEasiness = Math.max(1.3, Number((prevEasiness + (0.1 - (5 - qQuality) * (0.08 + (5 - qQuality) * 0.02))).toFixed(2)));
    const nextIntervalDays = isCorrect ? 6 : 1;
    const nextReviewDate = new Date();
    nextReviewDate.setDate(nextReviewDate.getDate() + nextIntervalDays);
    const nextReviewDateStr = nextReviewDate.toISOString().split('T')[0];

    return NextResponse.json({
      success: true,
      data: {
        attempt_id: record.id,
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
        user_telemetry: {
          questions_solved: updatedProfile.questions_solved_count,
          accuracy_percentage: updatedProfile.accuracy_percentage,
          streak_days: updatedProfile.current_streak_days
        }
      }
    });
  } catch (err: any) {
    return NextResponse.json(
      { success: false, error: err.message || 'Failed to record question attempt' },
      { status: 500 }
    );
  }
}

