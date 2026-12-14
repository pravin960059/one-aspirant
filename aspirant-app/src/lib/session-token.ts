/**
 * Server-verified session tokens (P0 security fix).
 *
 * Format: base64url(payloadJSON) "." base64url(HMAC-SHA256(payload, secret))
 * Issued ONLY by server routes after a real sign-in (OTP verify, or a
 * Supabase access token exchanged at /api/auth/session). Verified in
 * middleware (src/proxy.ts) and API routes. Client-set cookies such as
 * aspirant_user_role / pro_status are never trusted.
 *
 * Secret: SESSION_SECRET, falling back to OTP_HASH_SECRET /
 * SUPABASE_SERVICE_ROLE_KEY (both server-only). In production there is no
 * fallback secret: if none is configured, signing throws and verification
 * fails closed.
 */

export interface SessionClaims {
  sub: string;
  email?: string;
  role: 'student_free' | 'student_pro' | 'admin';
  tier: 'free' | 'pro';
  iat: number;
  exp: number;
  jti: string;
}

const DEV_SECRET = 'dev-only-session-secret-not-for-production';
const SESSION_TTL_SECONDS = 7 * 24 * 60 * 60;

function getSecret(): string {
  const secret =
    process.env.SESSION_SECRET ||
    process.env.OTP_HASH_SECRET ||
    process.env.SUPABASE_SERVICE_ROLE_KEY;
  if (secret) return secret;
  if (process.env.NODE_ENV === 'production') {
    throw new Error('Session secret is not configured');
  }
  return DEV_SECRET;
}

function b64urlEncode(bytes: Uint8Array): string {
  let bin = '';
  for (const b of bytes) bin += String.fromCharCode(b);
  return btoa(bin).replace(/\+/g, '-').replace(/\//g, '_').replace(/=+$/, '');
}

function b64urlDecode(str: string): Uint8Array {
  const b64 = str.replace(/-/g, '+').replace(/_/g, '/');
  const padded = b64 + '='.repeat((4 - (b64.length % 4)) % 4);
  const bin = atob(padded);
  const bytes = new Uint8Array(bin.length);
  for (let i = 0; i < bin.length; i++) bytes[i] = bin.charCodeAt(i);
  return bytes;
}

async function hmacKey(secret: string): Promise<CryptoKey> {
  return crypto.subtle.importKey(
    'raw',
    new TextEncoder().encode(secret),
    { name: 'HMAC', hash: 'SHA-256' },
    false,
    ['sign', 'verify']
  );
}

export async function signSessionToken(input: {
  sub: string;
  email?: string;
  role: SessionClaims['role'];
  tier: SessionClaims['tier'];
}): Promise<string> {
  const now = Math.floor(Date.now() / 1000);
  const claims: SessionClaims = {
    sub: input.sub,
    email: input.email,
    role: input.role,
    tier: input.tier,
    iat: now,
    exp: now + SESSION_TTL_SECONDS,
    jti: crypto.randomUUID(),
  };
  const payloadPart = b64urlEncode(new TextEncoder().encode(JSON.stringify(claims)));
  const key = await hmacKey(getSecret());
  const sig = await crypto.subtle.sign('HMAC', key, new TextEncoder().encode(payloadPart));
  return `${payloadPart}.${b64urlEncode(new Uint8Array(sig))}`;
}

export async function verifySessionToken(token: string | undefined | null): Promise<SessionClaims | null> {
  if (!token) return null;
  const dot = token.indexOf('.');
  if (dot <= 0) return null;
  const payloadPart = token.slice(0, dot);
  const sigPart = token.slice(dot + 1);
  if (!sigPart || sigPart.includes('.')) return null;

  try {
    const key = await hmacKey(getSecret());
    const sigBytes = b64urlDecode(sigPart);
    const ok = await crypto.subtle.verify(
      'HMAC',
      key,
      sigBytes as BufferSource,
      new TextEncoder().encode(payloadPart)
    );
    if (!ok) return null;

    const claims = JSON.parse(new TextDecoder().decode(b64urlDecode(payloadPart))) as SessionClaims;
    if (!claims.sub || !claims.role || !claims.exp) return null;
    if (claims.exp < Math.floor(Date.now() / 1000)) return null;
    return claims;
  } catch {
    return null;
  }
}

/** Reads the signed session cookie from a NextRequest-like object (headers.get('cookie') compatible). */
export async function getVerifiedSessionFromCookieHeader(
  cookieHeader: string | null | undefined
): Promise<SessionClaims | null> {
  if (!cookieHeader) return null;
  const match = cookieHeader.match(/(?:^|;\s*)aspirant_session_token=([^;]+)/);
  if (!match) return null;
  return verifySessionToken(decodeURIComponent(match[1]));
}

export async function getVerifiedSession(request: {
  cookies: { get(name: string): { value: string } | undefined };
}): Promise<SessionClaims | null> {
  return verifySessionToken(request.cookies.get('aspirant_session_token')?.value);
}

export function isProClaims(claims: SessionClaims | null): boolean {
  return Boolean(claims && (claims.role === 'admin' || claims.role === 'student_pro' || claims.tier === 'pro'));
}
