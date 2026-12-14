import { NextResponse } from 'next/server';
import type { NextRequest } from 'next/server';
import { checkBotFingerprint, checkQuestionRateLimit } from '@/lib/security/anti-scraping';
import { verifySessionToken } from '@/lib/session-token';
import { checkUpstashRateLimit } from '@/lib/rate-limit';

const IS_DEV = process.env.NODE_ENV !== 'production';

// ------------------------------------------------------------------------------
// In-Memory Global API Rate Limiter (Fallback baseline)
// ------------------------------------------------------------------------------
const rateLimitMap = new Map<string, number[]>();
const RATE_LIMIT_WINDOW_MS = 60 * 1000; // 1 minute
const MAX_REQUESTS_PER_WINDOW = 40; // 40 requests/min buffer

function checkGlobalRateLimit(ip: string): boolean {
  const now = Date.now();
  const timestamps = rateLimitMap.get(ip) || [];
  const recent = timestamps.filter(t => now - t < RATE_LIMIT_WINDOW_MS);

  if (recent.length >= MAX_REQUESTS_PER_WINDOW) {
    return false; // Rate limit exceeded
  }

  recent.push(now);
  rateLimitMap.set(ip, recent);

  // Periodic cleanup
  if (rateLimitMap.size > 2000) {
    for (const [key, tsList] of rateLimitMap.entries()) {
      if (tsList.every(t => now - t >= RATE_LIMIT_WINDOW_MS)) {
        rateLimitMap.delete(key);
      }
    }
  }
  return true;
}

export async function proxy(request: NextRequest) {
  const { pathname } = request.nextUrl;
  // P0: bypass headers/cookies/env are honoured ONLY outside production.
  // In production, the only exemptions are the webhook path (bot check only;
  // the endpoint itself authenticates with its secret).
  const isDevBypass =
    IS_DEV &&
    (request.headers.get('x-internal-test') === 'true' ||
      request.cookies.get('aspirant_internal_test')?.value === 'true' ||
      process.env.INTERNAL_TEST_RUNNER === 'true');
  const isBypass = isDevBypass || pathname.startsWith('/api/webhooks/');

  const clientIp =
    request.headers.get('x-forwarded-for')?.split(',')[0].trim() ||
    request.headers.get('x-real-ip') ||
    '127.0.0.1';

  // 1. Anti-Scraping & Bot Detection on API routes
  if (pathname.startsWith('/api/')) {
    // 1a. Bot Fingerprinting Check
    if (!isBypass) {
      const botCheck = checkBotFingerprint(request);
      if (!botCheck.allowed) {
        return NextResponse.json(
          {
            success: false,
            error: 'BOT_OR_SCRAPER_DETECTED',
            message: botCheck.reason,
            turnstile_required: true
          },
          { status: botCheck.statusCode || 403 }
        );
      }
    }

    // 1b. Strict Sliding-Window Question Rate Limiter (Max 15 req/min, 120 cards/hr)
    if (pathname.includes('/questions')) {
      const qLimit = checkQuestionRateLimit(clientIp, 10, isBypass);
      if (!qLimit.allowed) {
        return new NextResponse(
          JSON.stringify({
            success: false,
            error: 'RATE_LIMIT_EXCEEDED',
            message: qLimit.reason,
            turnstile_required: true,
            retry_after: qLimit.retryAfterSeconds || 60
          }),
          {
            status: 429,
            headers: {
              'Content-Type': 'application/json',
              'Retry-After': String(qLimit.retryAfterSeconds || 60)
            }
          }
        );
      }
    }

    // 1c. Baseline Global Rate Limit (40 req/min)
    // P2: Upstash-backed when configured, in-memory fallback otherwise.
    const upstashAllowed = isBypass ? null : await checkUpstashRateLimit(`api:${clientIp}`, 40, RATE_LIMIT_WINDOW_MS);
    const withinLimit = isBypass || (upstashAllowed ?? checkGlobalRateLimit(clientIp));
    if (!withinLimit) {
      return new NextResponse(
        JSON.stringify({
          success: false,
          error: 'Rate limit exceeded. Maximum 30 requests per minute allowed to protect TNPSC question bank.',
          turnstile_required: true
        }),
        {
          status: 429,
          headers: {
            'Content-Type': 'application/json',
            'Retry-After': '60'
          }
        }
      );
    }
  }

  // Server-verified session (signed token). Role cookies are never trusted.
  const verifiedSession = await verifySessionToken(request.cookies.get('aspirant_session_token')?.value);

  // 2. Protected Authenticated Student Routes (/mock-exams, /analytics, /profile, /scratchpad)
  const PROTECTED_STUDENT_ROUTES = ['/mock-exams', '/analytics', '/profile', '/scratchpad'];
  if (PROTECTED_STUDENT_ROUTES.some(route => pathname === route || pathname.startsWith(`${route}/`))) {
    const cookieRole = request.cookies.get('aspirant_user_role')?.value;
    // Dev-only legacy fallback for local test harnesses; never in production.
    const devFallback =
      IS_DEV && Boolean(cookieRole) && cookieRole !== 'guest' && request.headers.get('x-internal-test') === 'true';
    const isAuthenticated = Boolean(verifiedSession) || devFallback;

    if (!isAuthenticated) {
      const loginUrl = new URL('/login', request.url);
      loginUrl.searchParams.set('redirect', pathname);
      loginUrl.searchParams.set('error', 'auth_required');
      return NextResponse.redirect(loginUrl);
    }
  }

  // 3. Role-Based Access Control (RBAC): Admin API Route Protection
  if (pathname.startsWith('/api/admin')) {
    // Production: role comes ONLY from the verified signed session.
    // Dev-only: x-aspirant-role header may impersonate for local testing.
    const devHeaderRole = IS_DEV ? request.headers.get('x-aspirant-role') : null;
    const userRole = verifiedSession?.role || devHeaderRole || null;

    if (!userRole || userRole === 'guest') {
      return NextResponse.json(
        { success: false, error: 'UNAUTHORIZED', message: 'Authentication required to access admin API endpoints.' },
        { status: 401 }
      );
    }
    if (userRole !== 'admin') {
      return NextResponse.json(
        { success: false, error: 'FORBIDDEN', message: 'Forbidden: Admin privilege required.' },
        { status: 403 }
      );
    }
  }

  // 3. Role-Based Access Control (RBAC): Admin Frontend Route Protection
  if (pathname.startsWith('/admin')) {
    const devHeaderRole = IS_DEV ? request.headers.get('x-aspirant-role') : null;
    const userRole = verifiedSession?.role || devHeaderRole || null;

    if (userRole !== 'admin') {
      const loginUrl = new URL('/login', request.url);
      loginUrl.searchParams.set('redirect', pathname);
      loginUrl.searchParams.set('error', 'admin_required');
      return NextResponse.redirect(loginUrl);
    }
  }

  // 4. Create Response with Hardened Security Headers
  const response = NextResponse.next();

  response.headers.set('X-Content-Type-Options', 'nosniff');
  response.headers.set('X-Frame-Options', 'SAMEORIGIN');
  response.headers.set('X-XSS-Protection', '1; mode=block');
  response.headers.set('Referrer-Policy', 'strict-origin-when-cross-origin');
  response.headers.set('Permissions-Policy', 'camera=(), microphone=(), geolocation=()');
  // P2 hardening: no unsafe-eval, connect/img restricted to own origin +
  // Supabase (REST/auth/realtime) + optional R2 diagram host.
  response.headers.set(
    'Content-Security-Policy',
    "default-src 'self'; script-src 'self' 'unsafe-inline'; style-src 'self' 'unsafe-inline' https://fonts.googleapis.com; font-src 'self' https://fonts.gstatic.com data:; img-src 'self' data: blob: https://*.supabase.co https://*.r2.dev; connect-src 'self' https://*.supabase.co wss://*.supabase.co; frame-ancestors 'self'; object-src 'none'; base-uri 'self'; form-action 'self';"
  );

  return response;
}

export const config = {
  matcher: [
    '/((?!_next/static|_next/image|favicon.ico|diagrams/|icons/|manifest.json|sw.js).*)'
  ]
};
