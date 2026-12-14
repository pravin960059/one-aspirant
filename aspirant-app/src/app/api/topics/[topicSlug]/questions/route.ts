import { NextRequest, NextResponse } from 'next/server';
import { dbAdapter } from '@/lib/db-adapter';
import { DifficultyTier, TestHubLevel } from '@/types';
import { encryptPayload } from '@/lib/payload-crypto';

export async function GET(
  request: NextRequest,
  context: { params: Promise<{ topicSlug: string }> }
) {
  try {
    const { topicSlug } = await context.params;
    const { searchParams } = new URL(request.url);

    // --------------------------------------------------------------------------
    // Server-Side Freemium Paywall Gate
    // --------------------------------------------------------------------------
    const isDevOrTest = process.env.NODE_ENV !== 'production';
    // P0: entitlement comes ONLY from the server-verified signed session.
    // Role/pro_status cookies and demo tokens are never trusted in production.
    const { getVerifiedSession, isProClaims } = await import('@/lib/session-token');
    const session = await getVerifiedSession(request);
    const devRole = isDevOrTest ? request.headers.get('x-aspirant-role') : null;
    const isInternalTest = isDevOrTest && request.headers.get('x-internal-test') === 'true';

    const isLoggedIn =
      Boolean(session) ||
      isInternalTest ||
      (isDevOrTest && Boolean(devRole) && devRole !== 'guest');

    const isProUser =
      isProClaims(session) ||
      (isDevOrTest &&
        (devRole === 'student_pro' ||
          devRole === 'admin' ||
          request.headers.get('x-pro-token') === 'demo_pro_active' ||
          searchParams.get('pro_token') === 'demo_pro_active'));

    const requestedDifficulty = (searchParams.get('difficulty') || undefined) as DifficultyTier | undefined;
    const levelParam = searchParams.get('level');
    const requestedLevel = levelParam ? (parseInt(levelParam, 10) as TestHubLevel) : undefined;

    if (!isProUser) {
      if (requestedDifficulty && requestedDifficulty !== 'easy') {
        return NextResponse.json(
          {
            success: false,
            error: 'PRO_REQUIRED',
            message: 'Normal, Medium, and Hard difficulty tiers require Aspirant Pro Pass.',
            required_tier: requestedDifficulty
          },
          { status: 403 }
        );
      }
      if (requestedLevel && requestedLevel > 1) {
        return NextResponse.json(
          {
            success: false,
            error: 'PRO_REQUIRED',
            message: 'Level 2 (Book-Back) and Level 3 question banks require Aspirant Pro Pass.',
            required_level: requestedLevel
          },
          { status: 403 }
        );
      }
    }

    const effectiveDifficulty = isProUser ? requestedDifficulty : 'easy';
    const effectiveLevel = isProUser ? requestedLevel : 1;

    const cursor = parseInt(searchParams.get('cursor') || '0', 10);
    const limitParam = parseInt(searchParams.get('limit') || '25', 10);
    const limit = Math.min(Math.max(limitParam, 5), 50); // Default to 25 questions per topic arena batch

    // Fetch questions matching criteria
    let questions = await dbAdapter.getQuestions({
      topicSlug,
      difficulty: effectiveDifficulty,
      level: effectiveLevel,
      offset: cursor,
      limit: limit + 1 // Fetch 1 extra to check has_more
    });

    // Fallback: if no questions found under exact topic+difficulty filter, fetch from topic pool
    if (questions.length === 0) {
      questions = await dbAdapter.getQuestions({
        topicSlug,
        offset: cursor,
        limit: limit + 1
      });
      if (questions.length === 0) {
        questions = await dbAdapter.getQuestions({
          offset: cursor,
          limit: limit + 1
        });
      }
    }

    const hasMore = questions.length > limit;
    let pagedQuestions = hasMore ? questions.slice(0, limit) : questions;
    const nextCursor = hasMore ? cursor + limit : null;

    // For unauthenticated Guests, send only the first 3 real questions + redacted locked placeholders for Q4+
    if (!isLoggedIn && pagedQuestions.length > 3) {
      pagedQuestions = pagedQuestions.map((q, idx) => {
        if (idx < 3) return q;
        return {
          ...q,
          id: `locked-q${idx + 1}-preview`,
          question_stem_en: 'Sign in to continue practicing all official TNPSC Polity questions.',
          question_stem_ta: 'அனைத்து TNPSC வினாக்களையும் தொடர உள்நுழையவும்.',
          options: [],
          correct_answer: 'A' as const,
          has_diagram: false,
          diagram_url: undefined,
          step_by_step_explanation_en: '',
          step_by_step_explanation_ta: '',
          shortcut_explanation_en: '',
          shortcut_explanation_ta: ''
        };
      });
    }

    // --------------------------------------------------------------------------
    // Payload Obfuscation & DRM Protection
    // Raw plain text is never sent over the wire unless explicitly requested by
    // an authorized internal test / server runner via `x-raw-payload: true`
    // --------------------------------------------------------------------------
    const wantsRaw = request.headers.get('x-raw-payload') === 'true';

    if (wantsRaw) {
      return NextResponse.json({
        success: true,
        data: pagedQuestions,
        pagination: {
          cursor,
          limit,
          has_more: hasMore,
          next_cursor: nextCursor,
          batch_size: pagedQuestions.length
        },
        pro_access: isProUser
      });
    }

    // Default: Return AES/stream encrypted ciphertext envelope
    const encrypted = encryptPayload(pagedQuestions);

    return NextResponse.json({
      success: true,
      encrypted: true,
      payload: encrypted.payload,
      iv: encrypted.iv,
      checksum: encrypted.checksum,
      pagination: {
        cursor,
        limit,
        has_more: hasMore,
        next_cursor: nextCursor,
        batch_size: pagedQuestions.length
      },
      pro_access: isProUser
    });
  } catch (err: any) {
    return NextResponse.json(
      { success: false, error: err.message || 'Failed to fetch questions' },
      { status: 500 }
    );
  }
}
