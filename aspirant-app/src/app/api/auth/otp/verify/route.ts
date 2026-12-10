import { NextRequest, NextResponse } from 'next/server';
import { OtpService } from '@/lib/otp-service';
import { dbAdapter } from '@/lib/db-adapter';
import { UserProfile, AuthSession } from '@/types';
import crypto from 'crypto';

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

    // Create or retrieve user profile
    const existingProfile = await dbAdapter.getUserProfile();
    const sessionToken = `sess_otp_${crypto.randomUUID()}`;

    const user: UserProfile = {
      ...existingProfile,
      id: `usr_${crypto.randomBytes(8).toString('hex')}`,
      email: isEmail ? cleanId : existingProfile.email,
      phone: !isEmail ? cleanId : existingProfile.phone,
      active_session_token: sessionToken
    };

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

    // Set secure HTTP cookie
    response.cookies.set('aspirant_user_role', user.role || 'student_free', {
      path: '/',
      maxAge: 7 * 24 * 60 * 60,
      httpOnly: false,
      sameSite: 'lax',
      secure: process.env.NODE_ENV === 'production'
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
