import { NextRequest, NextResponse } from 'next/server';
import { OtpService } from '@/lib/otp-service';
import { dbAdapter } from '@/lib/db-adapter.server';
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

    // P0: every OTP login starts as a FREE student. The local mock profile
    // (previously role student_pro) must never silently grant Pro.
    // Stable per-identifier identity + persisted profiles arrive in the
    // identity/telemetry fix (next step).
    const existingProfile = await dbAdapter.getUserProfile();
    const user: UserProfile = {
      ...existingProfile,
      id: existingProfile.id && existingProfile.id !== 'local-aspirant-user'
        ? existingProfile.id
        : `usr_${Buffer.from(cleanId).toString('hex').slice(0, 16)}`,
      email: isEmail ? cleanId : existingProfile.email,
      phone: !isEmail ? cleanId : existingProfile.phone,
      role: 'student_free',
      subscription_tier: 'free',
    };

    // Server-signed session token (HMAC). This is the ONLY credential the
    // middleware and API routes trust.
    const sessionToken = await signSessionToken({
      sub: user.id,
      email: user.email,
      role: 'student_free',
      tier: 'free',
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
