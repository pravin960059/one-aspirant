import { NextRequest, NextResponse } from 'next/server';
import { getVerifiedSession } from '@/lib/session-token';
import { getServiceClient } from '@/lib/user-identity';

/** GET /api/activity — per-day attempt counts for the last N days (P3b, profile heatmap). */
export async function GET(request: NextRequest) {
  const session = await getVerifiedSession(request);
  if (!session) {
    return NextResponse.json({ success: false, error: 'UNAUTHORIZED', message: 'Sign in required.' }, { status: 401 });
  }
  const db = getServiceClient();
  if (!db) {
    return NextResponse.json({ success: false, error: 'SERVICE_UNAVAILABLE' }, { status: 503 });
  }
  const daysParam = Number(request.nextUrl.searchParams.get('days') || '84');
  const days = Math.min(180, Math.max(7, Number.isFinite(daysParam) ? daysParam : 84));
  const since = new Date(Date.now() - days * 86400000).toISOString();

  const { data, error } = await db
    .from('user_question_attempts')
    .select('attempted_at')
    .eq('user_id', session.sub)
    .gte('attempted_at', since)
    .limit(10000);
  if (error) {
    return NextResponse.json({ success: false, error: 'Failed to load activity.' }, { status: 500 });
  }
  const byDate: Record<string, number> = {};
  for (const r of data || []) {
    const d = String((r as any).attempted_at).slice(0, 10);
    byDate[d] = (byDate[d] || 0) + 1;
  }
  return NextResponse.json({ success: true, data: byDate, days });
}
