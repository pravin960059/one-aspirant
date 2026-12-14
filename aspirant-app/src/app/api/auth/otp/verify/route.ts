import { NextRequest, NextResponse } from 'next/server';
import { OtpService } from '@/lib/otp-service';
import { getOrCreateUserByIdentifier } from '@/lib/user-identity';
import { signSessionToken } from '@/lib/session-token';
import { UserProfile, AuthSession } from '@/types';

export async function POST(req: NextRequest) {
  try {
    const body = await req.json();
    const { identifier, otp } = body;

    if (!identifier || !otp) {
      return NextResponse.json(
        { success: false, error: 'Identifier and 6-digit OTP code are required.' },
        { status: 400 }
      );
    }

    const verification = await OtpService.verifyOtp(identifier, otp);
    const cleanId = verification.identifier;
    const isEmail = cleanId.includes('@');

    // P3a: stable identity — one persisted profile per email/phone, so
    // progress/bookmarks accumulate across logins and devices. New users
    // start FREE (never the old mock Pro profile). If the database is not
    // configured (local dev only), fall back to a deterministic dev id.
    let user: UserProfile | null = null;
    try {
      user = await getOrCreateUserByIdentifier(cleanId, isEmail);
    } catch (dbErr: any) {
      if (process.env.NODE_ENV === 'production') {
        return NextResponse.json(
          { success: false, error: 'Could not establish your account. Please try again.' },
          { status: 503 }
        );
      }
      console.warn('[OTP verify] DB identity unavailable, dev fallback:', dbErr?.message);
    }
    if (!user) {
      if (process.env.NODE_ENV === 'production') {
        return NextResponse.json(
          { success: false, error: 'Sign-in service is unavailable right now.' },
          { status: 503 }
        );
      }
      user = {
        id: `usr_${Buffer.from(cleanId).toString('hex').slice(0, 16)}`,
        email: isEmail ? cleanId : undefined,
        phone: !isEmail ? cleanId : undefined,
        display_name: isEmail ? cleanId.split('@')[0] : 'Aspirant',
        role: 'student_free',
        subscription_tier: 'free',
        target_exam: 'TNPSC Group 4',
        preferred_language: 'en',
        daily_goal_questions: 50,
        current_streak_days: 0,
        questions_solved_count: 0,
        accuracy_percentage: 0,
      };
    }

    // Server-signed session token (HMAC). This is the ONLY credential the
    // middleware and API routes trust.
    const sessionToken = await signSessionToken({
      sub: user.id,
      email: user.email,
      role: user.role,
      tier: user.subscription_tier,
    });
    user.active_session_token = sessionToken;

    const session: AuthSession = {
      user,
      session_token: sessionToken,
      expires_at: Date.now() + 7 * 24 * 60 * 60 * 1000 // 7 days
    };

    const response = NextResponse.json({
      success: true,
      message: 'Authentication successful.',
      session,
      user
    });

    response.cookies.set('aspirant_session_token', sessionToken, {
      path: '/',
      maxAge: 7 * 24 * 60 * 60,
      httpOnly: true,
      sameSite: 'lax',
      secure: process.env.NODE_ENV === 'production'
    });

    return response;
  } catch (err: any) {
    return NextResponse.json(
      { success: false, error: err.message || 'OTP verification failed.' },
      { status: 400 }
    );
  }
}
