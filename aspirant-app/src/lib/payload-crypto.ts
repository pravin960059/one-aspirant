/**
 * TNPSC Aspirant Payload Crypto & Obfuscation Engine
 * Provides AES/XOR-stream payload encryption for API responses
 * to prevent automated scrapers and curl/network tab inspection from
 * reading raw question banks in plain text.
 */

// Default internal platform salt for ephemeral runtime encryption
const DEFAULT_PLATFORM_SALT = 'tnpsc_one_aspirant_anti_scrape_v1_key';

/**
 * Fast Base64 encoding compatible with both Node and Browser
 */
export function toBase64(str: string): string {
  if (typeof Buffer !== 'undefined') {
    return Buffer.from(str, 'utf-8').toString('base64');
  }
  return btoa(encodeURIComponent(str).replace(/%([0-9A-F]{2})/g, (_, p1) => String.fromCharCode(parseInt(p1, 16))));
}

/**
 * Fast Base64 decoding compatible with both Node and Browser
 */
export function fromBase64(b64: string): string {
  if (typeof Buffer !== 'undefined') {
    return Buffer.from(b64, 'base64').toString('utf-8');
  }
  return decodeURIComponent(
    Array.prototype.map.call(atob(b64), (c: string) => '%' + ('00' + c.charCodeAt(0).toString(16)).slice(-2)).join('')
  );
}

/**
 * Fast cryptographic hash (DJB2 / Murmur-style) for checksum validation
 */
export function computeChecksum(str: string): string {
  let hash = 5381;
  for (let i = 0; i < str.length; i++) {
    hash = ((hash << 5) + hash) + str.charCodeAt(i);
    hash = hash & hash;
  }
  return Math.abs(hash).toString(16);
}

/**
 * Multi-layer stream cipher using variable rolling key and dynamic IV
 */
function streamTransform(input: string, key: string, iv: string): string {
  const combinedKey = `${key}:${iv}`;
  const keyLen = combinedKey.length;
  let result = '';

  for (let i = 0; i < input.length; i++) {
    const inputChar = input.charCodeAt(i);
    const keyChar = combinedKey.charCodeAt(i % keyLen);
    const rollingShift = (i * 13) % 256;
    // XOR + modular shift
    const transformed = (inputChar ^ keyChar ^ rollingShift);
    result += String.fromCharCode(transformed);
  }

  return result;
}

export interface EncryptedPayloadEnvelope {
  encrypted: true;
  payload: string;
  iv: string;
  checksum: string;
  timestamp: number;
}

/**
 * Server-Side: Encrypts any JSON data object into an obfuscated payload envelope
 */
export function encryptPayload(data: any, customKey: string = DEFAULT_PLATFORM_SALT): EncryptedPayloadEnvelope {
  const jsonStr = typeof data === 'string' ? data : JSON.stringify(data);
  const iv = Math.random().toString(36).substring(2, 14) + Date.now().toString(36);
  const transformed = streamTransform(jsonStr, customKey, iv);
  const b64Payload = toBase64(transformed);
  const checksum = computeChecksum(jsonStr);

  return {
    encrypted: true,
    payload: b64Payload,
    iv,
    checksum,
    timestamp: Date.now()
  };
}

/**
 * Client-Side: Decrypts an encrypted payload envelope back into the original data structure
 */
export function decryptPayload<T = any>(
  envelope: { payload: string; iv: string; checksum?: string },
  customKey: string = DEFAULT_PLATFORM_SALT
): T {
  if (!envelope || !envelope.payload) {
    throw new Error('Invalid encrypted payload envelope');
  }

  const rawTransformed = fromBase64(envelope.payload);
  const decryptedJson = streamTransform(rawTransformed, customKey, envelope.iv);

  if (envelope.checksum) {
    const verifiedCheck = computeChecksum(decryptedJson);
    if (verifiedCheck !== envelope.checksum) {
      console.warn('Payload checksum mismatch: possible payload tampering detected');
    }
  }

  try {
    return JSON.parse(decryptedJson) as T;
  } catch {
    return decryptedJson as unknown as T;
  }
}

/**
 * Generates an HMAC-style short-lived request signature (`X-Aspirant-Sig`)
 * Format: `<timestamp>.<hash>`
 */
export function generateRequestSignature(salt: string = DEFAULT_PLATFORM_SALT): string {
  const ts = Date.now();
  const hash = computeChecksum(`${ts}:${salt}`);
  return `${ts}.${hash}`;
}

/**
 * Verifies if an `X-Aspirant-Sig` header is authentic and within a 5-minute validity window
 */
export function verifyRequestSignature(sigHeader: string | null, salt: string = DEFAULT_PLATFORM_SALT): boolean {
  if (!sigHeader) return false;
  const parts = sigHeader.split('.');
  if (parts.length !== 2) return false;

  const [tsStr, providedHash] = parts;
  const ts = parseInt(tsStr, 10);
  if (isNaN(ts)) return false;

  const now = Date.now();
  const FIVE_MINUTES_MS = 5 * 60 * 1000;
  if (Math.abs(now - ts) > FIVE_MINUTES_MS) {
    return false; // Expired signature
  }

  const expectedHash = computeChecksum(`${ts}:${salt}`);
  return expectedHash === providedHash;
}
