import { NextRequest, NextResponse } from 'next/server';
import { signSessionToken } from '@/lib/session-token';
import { UserProfile, AuthSession } from '@/types';

/**
 * POST /api/auth/session { accessToken }
 * Exchanges a verified Supabase Auth access token for our signed
 * server session cookie. Used after Supabase password / OTP / OAuth
 * sign-in on the client. The browser can never mint this token itself.
 */
export async function POST(req: NextRequest) {
  try {
    const { accessToken } = await req.json().catch(() => ({}));
    if (!accessToken || typeof accessToken !== 'string') {
      return NextResponse.json({ success: false, error: 'accessToken is required.' }, { status: 400 });
    }

    const supabaseUrl = process.env.NEXT_PUBLIC_SUPABASE_URL;
    const anonKey = process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY;
    if (!supabaseUrl || !anonKey) {
      return NextResponse.json({ success: false, error: 'Supabase Auth is not configured.' }, { status: 503 });
    }

    // Verify the Supabase access token with Supabase itself.
    const userRes = await fetch(`${supabaseUrl}/auth/v1/user`, {
      headers: { apikey: anonKey, Authorization: `Bearer ${accessToken}` },
    });
    if (!userRes.ok) {
      return NextResponse.json({ success: false, error: 'Invalid or expired Supabase session.' }, { status: 401 });
    }
    const sbUser = await userRes.json();
    const userId: string = sbUser.id;
    const email: string | undefined = sbUser.email;

    // Best-effort profile read (RLS: own row with the user's own token).
    let role: UserProfile['role'] = 'student_free';
    let tier: 'free' | 'pro' = 'free';
    let displayName: string | undefined;
    try {
      const profRes = await fetch(`${supabaseUrl}/rest/v1/user_profiles?id=eq.${userId}&select=role,subscription_tier,display_name`, {
        headers: { apikey: anonKey, Authorization: `Bearer ${accessToken}` },
      });
      if (profRes.ok) {
        const rows = await profRes.json();
        const p = Array.isArray(rows) ? rows[0] : undefined;
        if (p) {
          if (p.role === 'admin' || p.role === 'student_pro' || p.role === 'student_free') role = p.role;
          if (p.subscription_tier === 'pro' || role === 'admin' || role === 'student_pro') tier = 'pro';
          displayName = p.display_name;
        }
      }
    } catch {
      // Defaults above stand.
    }

    const sessionToken = await signSessionToken({ sub: userId, email, role, tier });

    const user: UserProfile = {
      id: userId,
      email,
      display_name: displayName ?? email?.split('@')[0],
      role,
      subscription_tier: tier,
      active_session_token: sessionToken,
    } as UserProfile;

    const session: AuthSession = {
      user,
      session_token: sessionToken,
      expires_at: Date.now() + 7 * 24 * 60 * 60 * 1000,
    };

    const response = NextResponse.json({ success: true, session, user });
    response.cookies.set('aspirant_session_token', sessionToken, {
      path: '/',
      maxAge: 7 * 24 * 60 * 60,
      httpOnly: true,
      sameSite: 'lax',
      secure: process.env.NODE_ENV === 'production',
    });
    return response;
  } catch (err: any) {
    return NextResponse.json(
      { success: false, error: err.message || 'Failed to establish session.' },
      { status: 500 }
    );
  }
}
