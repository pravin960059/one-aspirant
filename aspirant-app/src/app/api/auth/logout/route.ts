import { NextResponse } from 'next/server';

/** Clears the httpOnly signed-session cookie (JS cannot clear it directly). */
export async function POST() {
  const response = NextResponse.json({ success: true });
  for (const name of ['aspirant_session_token', 'aspirant_user_role', 'pro_status']) {
    response.cookies.set(name, '', {
      path: '/',
      maxAge: 0,
      httpOnly: name === 'aspirant_session_token',
      sameSite: 'lax',
      secure: process.env.NODE_ENV === 'production',
    });
  }
  return response;
}
