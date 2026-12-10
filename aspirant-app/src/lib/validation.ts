// ==============================================================================
// One Percent Aspirants - Security, Authentication & Input Validation Engine
// ==============================================================================

export const TN_DISTRICTS = [
  'Ariyalur', 'Chengalpattu', 'Chennai', 'Coimbatore', 'Cuddalore', 'Dharmapuri',
  'Dindigul', 'Erode', 'Kallakurichi', 'Kanchipuram', 'Kanyakumari', 'Karur',
  'Krishnagiri', 'Madurai', 'Mayiladuthurai', 'Nagapattinam', 'Namakkal', 'Nilgiris',
  'Perambalur', 'Pudukkottai', 'Puducherry', 'Ramanathapuram', 'Ranipet', 'Salem',
  'Sivaganga', 'Tenkasi', 'Thanjavur', 'Theni', 'Thoothukudi', 'Tiruchirappalli',
  'Tirunelveli', 'Tirupathur', 'Tiruppur', 'Tiruvallur', 'Tiruvannamalai', 'Tiruvarur',
  'Vellore', 'Viluppuram', 'Virudhunagar'
] as const;

export type TNDistrict = typeof TN_DISTRICTS[number];

const COMMON_WEAK_PASSWORDS = new Set([
  '123456',
  'password',
  '12345678',
  '123456789',
  '1234567890',
  'qwerty123',
  'password123',
  'aspirant123',
  'tnpsc123',
  'tnpsc2026',
  'iloveyou',
  'admin123',
  'welcome123'
]);

/**
 * Sanitize untrusted user text by removing dangerous HTML characters and control characters.
 */
export function sanitizeInput(input: string): string {
  if (!input) return '';
  return input
    .trim()
    .replace(/[<>'"&]/g, (char) => {
      switch (char) {
        case '<': return '&lt;';
        case '>': return '&gt;';
        case "'": return '&#39;';
        case '"': return '&quot;';
        case '&': return '&amp;';
        default: return char;
      }
    })
    // Remove control characters except standard whitespace
    .replace(/[\x00-\x08\x0B\x0C\x0E-\x1F\x7F]/g, '');
}

/**
 * Validate RFC 5322 compliant email addresses.
 */
export function validateEmail(email: string): { valid: boolean; clean: string; error?: string } {
  const clean = email.trim().toLowerCase();
  if (!clean) {
    return { valid: false, clean: '', error: 'Email address cannot be empty.' };
  }
  if (clean.length > 254) {
    return { valid: false, clean, error: 'Email address is too long (maximum 254 characters).' };
  }
  
  // RFC 5322 compliant regex
  const emailRegex = /^[a-zA-Z0-9.!#$%&'*+/=?^_`{|}~-]+@[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?(?:\.[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?)+$/;
  if (!emailRegex.test(clean)) {
    return { valid: false, clean, error: 'Please enter a valid email address (e.g., student@example.com).' };
  }
  return { valid: true, clean };
}

/**
 * Validate Indian 10-digit mobile phone numbers.
 * Supports: "+91 9876543210", "9876543210", "09876543210".
 */
export function validatePhone(phone: string): { valid: boolean; formatted: string; raw: string; error?: string } {
  const raw = phone.trim();
  if (!raw) {
    return { valid: false, formatted: '', raw: '', error: 'Mobile number cannot be empty.' };
  }

  // Strip spaces, dashes, parentheses, dots
  let digits = raw.replace(/[\s\-\(\)\.]/g, '');

  // Strip leading +91 or 91 if present
  if (digits.startsWith('+91')) {
    digits = digits.substring(3);
  } else if (digits.startsWith('91') && digits.length === 12) {
    digits = digits.substring(2);
  } else if (digits.startsWith('0') && digits.length === 11) {
    digits = digits.substring(1);
  }

  // Must be exactly 10 digits and begin with 6, 7, 8, or 9
  if (!/^[6-9]\d{9}$/.test(digits)) {
    return {
      valid: false,
      formatted: raw,
      raw: digits,
      error: 'Please enter a valid 10-digit Indian mobile number starting with 6, 7, 8, or 9.'
    };
  }

  const formatted = `+91 ${digits.slice(0, 5)} ${digits.slice(5)}`;
  return { valid: true, formatted, raw: digits };
}

/**
 * Validate an identifier that can be either an Email or a Phone number.
 */
export function validateIdentifier(input: string): {
  type: 'email' | 'phone';
  clean: string;
  valid: boolean;
  error?: string;
} {
  const trimmed = input.trim();
  if (!trimmed) {
    return { type: 'email', clean: '', valid: false, error: 'Please enter your email or mobile number.' };
  }

  if (trimmed.includes('@')) {
    const res = validateEmail(trimmed);
    return { type: 'email', clean: res.clean, valid: res.valid, error: res.error };
  } else {
    const res = validatePhone(trimmed);
    return { type: 'phone', clean: res.raw, valid: res.valid, error: res.error };
  }
}

/**
 * Validate full name as per Tamil Nadu official OTR (One Time Registration) records.
 * Supports English letters, Tamil Unicode (\u0B80-\u0BFF), initials, dots and spaces.
 */
export function validateName(name: string): { valid: boolean; clean: string; error?: string } {
  const clean = name.trim();
  if (!clean) {
    return { valid: false, clean: '', error: 'Full Name is required.' };
  }
  if (clean.length < 2) {
    return { valid: false, clean, error: 'Name must be at least 2 characters long.' };
  }
  if (clean.length > 70) {
    return { valid: false, clean, error: 'Name cannot exceed 70 characters.' };
  }

  // Allow English letters, Tamil letters, spaces, dots, hyphens, apostrophes, and commas (e.g. S. Vignesh, கவிதா சுந்தரம், A-K-Raman, O'Connor, Ramanathan, B.E.)
  const nameRegex = /^[a-zA-Z\u0B80-\u0BFF\s\.\-',]+$/;
  if (!nameRegex.test(clean)) {
    return {
      valid: false,
      clean,
      error: 'Name contains invalid characters. Only English letters, Tamil letters, and initials are allowed.'
    };
  }
  return { valid: true, clean };
}

/**
 * Validate password strength and security.
 */
export function validatePassword(password: string): {
  valid: boolean;
  score: number; // 1 to 4
  strength: 'weak' | 'fair' | 'good' | 'strong';
  error?: string;
} {
  if (!password) {
    return { valid: false, score: 0, strength: 'weak', error: 'Password cannot be empty.' };
  }
  if (password.length < 8) {
    return {
      valid: false,
      score: 1,
      strength: 'weak',
      error: 'Password must be at least 8 characters long for account security.'
    };
  }

  const lower = password.toLowerCase();
  if (COMMON_WEAK_PASSWORDS.has(lower)) {
    return {
      valid: false,
      score: 1,
      strength: 'weak',
      error: 'This password is too common. Please choose a more secure password.'
    };
  }

  let score = 0;
  if (/[a-z]/.test(password)) score++;
  if (/[A-Z]/.test(password)) score++;
  if (/[0-9]/.test(password)) score++;
  if (/[^a-zA-Z0-9]/.test(password)) score++;

  let strength: 'weak' | 'fair' | 'good' | 'strong' = 'weak';
  if (score >= 4 && password.length >= 10) strength = 'strong';
  else if (score >= 3) strength = 'good';
  else if (score >= 2) strength = 'fair';

  return { valid: true, score, strength };
}

/**
 * Validate whether district is one of the valid 38 TN districts + Puducherry.
 */
export function validateDistrict(district: string): { valid: boolean; clean: string; error?: string } {
  const clean = district.trim();
  if (!clean) {
    return { valid: false, clean: 'Chennai', error: 'Please select your district.' };
  }
  const match = TN_DISTRICTS.find((d) => d.toLowerCase() === clean.toLowerCase());
  if (!match) {
    return { valid: false, clean: 'Chennai', error: 'Please choose a valid Tamil Nadu district from the list.' };
  }
  return { valid: true, clean: match };
}

/**
 * Client-Side Brute-Force Rate Limiter (Protects against automated credential & OTP guessing)
 */
interface RateLimitRecord {
  attempts: number;
  lockedUntil: number;
}

const RATE_LIMIT_PREFIX = 'rate_limit_';

export class ClientRateLimiter {
  static checkRateLimit(
    actionKey: string,
    maxAttempts = 5,
    lockDurationMs = 5 * 60 * 1000 // 5 minutes
  ): { isLocked: boolean; remainingSeconds: number } {
    if (typeof window === 'undefined') return { isLocked: false, remainingSeconds: 0 };
    try {
      const key = `${RATE_LIMIT_PREFIX}${actionKey}`;
      const raw = sessionStorage.getItem(key);
      if (!raw) return { isLocked: false, remainingSeconds: 0 };

      const record: RateLimitRecord = JSON.parse(raw);
      const now = Date.now();

      if (record.lockedUntil > now) {
        const remainingSeconds = Math.ceil((record.lockedUntil - now) / 1000);
        return { isLocked: true, remainingSeconds };
      }

      // Lock expired, reset
      if (record.lockedUntil > 0 && record.lockedUntil <= now) {
        sessionStorage.removeItem(key);
      }
    } catch {
      // ignore storage read issues
    }
    return { isLocked: false, remainingSeconds: 0 };
  }

  static recordAttempt(
    actionKey: string,
    maxAttempts = 5,
    lockDurationMs = 5 * 60 * 1000
  ): { isNowLocked: boolean; remainingAttempts: number; remainingSeconds: number } {
    return this.recordFailure(actionKey, maxAttempts, lockDurationMs);
  }

  static recordFailure(
    actionKey: string,
    maxAttempts = 5,
    lockDurationMs = 5 * 60 * 1000
  ): { isNowLocked: boolean; remainingAttempts: number; remainingSeconds: number } {
    if (typeof window === 'undefined') return { isNowLocked: false, remainingAttempts: maxAttempts, remainingSeconds: 0 };
    try {
      const key = `${RATE_LIMIT_PREFIX}${actionKey}`;
      const raw = sessionStorage.getItem(key);
      const record: RateLimitRecord = raw ? JSON.parse(raw) : { attempts: 0, lockedUntil: 0 };
      const now = Date.now();

      record.attempts += 1;

      if (record.attempts >= maxAttempts) {
        record.lockedUntil = now + lockDurationMs;
        sessionStorage.setItem(key, JSON.stringify(record));
        return { isNowLocked: true, remainingAttempts: 0, remainingSeconds: Math.ceil(lockDurationMs / 1000) };
      }

      sessionStorage.setItem(key, JSON.stringify(record));
      return {
        isNowLocked: false,
        remainingAttempts: maxAttempts - record.attempts,
        remainingSeconds: 0
      };
    } catch {
      return { isNowLocked: false, remainingAttempts: maxAttempts, remainingSeconds: 0 };
    }
  }

  static reset(actionKey: string): void {
    if (typeof window === 'undefined') return;
    try {
      sessionStorage.removeItem(`${RATE_LIMIT_PREFIX}${actionKey}`);
    } catch {}
  }
}
