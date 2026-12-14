import { NextRequest, NextResponse } from 'next/server';
import { getVerifiedSession } from '@/lib/session-token';
import { getServiceClient } from '@/lib/user-identity';

/**
 * Bookmarks (P3a) — synced per user in user_bookmarks.
 * GET  /api/bookmarks            -> { bookmarks: string[] }
 * POST /api/bookmarks {question_id} -> toggles, returns { bookmarked, bookmarks }
 * Identity always comes from the verified signed session.
 */

async function requireUser(request: NextRequest) {
  const session = await getVerifiedSession(request);
  if (!session) return null;
  return session.sub;
}

export async function GET(request: NextRequest) {
  const userId = await requireUser(request);
  if (!userId) {
    return NextResponse.json({ success: false, error: 'UNAUTHORIZED', message: 'Sign in required.' }, { status: 401 });
  }
  const db = getServiceClient();
  if (!db) {
    return NextResponse.json({ success: false, error: 'SERVICE_UNAVAILABLE' }, { status: 503 });
  }
  const { data, error } = await db
    .from('user_bookmarks')
    .select('question_id')
    .eq('user_id', userId)
    .order('created_at', { ascending: true });
  if (error) {
    return NextResponse.json({ success: false, error: 'Failed to load bookmarks.' }, { status: 500 });
  }
  return NextResponse.json({ success: true, bookmarks: (data || []).map((r: any) => r.question_id) });
}

export async function POST(request: NextRequest) {
  const userId = await requireUser(request);
  if (!userId) {
    return NextResponse.json({ success: false, error: 'UNAUTHORIZED', message: 'Sign in required.' }, { status: 401 });
  }
  const db = getServiceClient();
  if (!db) {
    return NextResponse.json({ success: false, error: 'SERVICE_UNAVAILABLE' }, { status: 503 });
  }

  const body = await request.json().catch(() => ({}));
  const questionId = typeof body.question_id === 'string' ? body.question_id.trim() : '';
  if (!questionId || questionId.length > 64) {
    return NextResponse.json({ success: false, error: 'Invalid question_id.' }, { status: 400 });
  }

  const { data: existing } = await db
    .from('user_bookmarks')
    .select('id')
    .eq('user_id', userId)
    .eq('question_id', questionId)
    .maybeSingle();

  let bookmarked: boolean;
  if (existing) {
    const { error } = await db.from('user_bookmarks').delete().eq('id', existing.id);
    if (error) return NextResponse.json({ success: false, error: 'Failed to remove bookmark.' }, { status: 500 });
    bookmarked = false;
  } else {
    const { error } = await db.from('user_bookmarks').insert({ user_id: userId, question_id: questionId });
    if (error) return NextResponse.json({ success: false, error: 'Failed to save bookmark.' }, { status: 500 });
    bookmarked = true;
  }

  const { data: rows } = await db
    .from('user_bookmarks')
    .select('question_id')
    .eq('user_id', userId)
    .order('created_at', { ascending: true });

  return NextResponse.json({
    success: true,
    bookmarked,
    bookmarks: (rows || []).map((r: any) => r.question_id),
  });
}
