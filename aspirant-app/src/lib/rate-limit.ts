/**
 * Shared rate limiting (P2/H5).
 *
 * When UPSTASH_REDIS_REST_URL + UPSTASH_REDIS_REST_TOKEN are configured,
 * limits are enforced in Upstash Redis (survives serverless cold starts
 * and is shared across instances) with a fixed-window INCR counter.
 * Otherwise returns null and callers fall back to their in-memory limiter.
 */

export function isUpstashConfigured(): boolean {
  return Boolean(process.env.UPSTASH_REDIS_REST_URL && process.env.UPSTASH_REDIS_REST_TOKEN);
}

/**
 * Fixed-window counter check.
 * Returns true = allowed, false = limited, null = Upstash unavailable
 * (caller should use its in-memory fallback).
 */
export async function checkUpstashRateLimit(
  key: string,
  limit: number,
  windowMs: number
): Promise<boolean | null> {
  const url = process.env.UPSTASH_REDIS_REST_URL;
  const token = process.env.UPSTASH_REDIS_REST_TOKEN;
  if (!url || !token) return null;

  const redisKey = `rl:${key}`;
  try {
    const res = await fetch(`${url.replace(/\/$/, '')}/pipeline`, {
      method: 'POST',
      headers: {
        Authorization: `Bearer ${token}`,
        'Content-Type': 'application/json',
      },
      body: JSON.stringify([
        ['INCR', redisKey],
        ['PTTL', redisKey],
      ]),
      cache: 'no-store',
    });
    if (!res.ok) return null;
    const results = await res.json();
    const count = Number(results?.[0]?.result ?? 0);
    const pttl = Number(results?.[1]?.result ?? -1);
    if (count === 1 || pttl === -1) {
      // First hit in this window (or missing expiry): set the window TTL.
      await fetch(`${url.replace(/\/$/, '')}/pexpire/${encodeURIComponent(redisKey)}/${windowMs}`, {
        method: 'POST',
        headers: { Authorization: `Bearer ${token}` },
        cache: 'no-store',
      }).catch(() => null);
    }
    return count <= limit;
  } catch {
    return null;
  }
}
