import { describe, it, expect, beforeEach } from 'vitest';
import {
  validateEmail,
  validatePhone,
  validateIdentifier,
  validateName,
  validatePassword,
  validateDistrict,
  sanitizeInput,
  ClientRateLimiter,
  TN_DISTRICTS
} from '@/lib/validation';
import { AuthService } from '@/lib/auth';

// Storage & DOM polyfill for vitest Node.js test environment
function createStorageMock() {
  let store: Record<string, string> = {};
  return {
    getItem: (key: string) => store[key] || null,
    setItem: (key: string, value: string) => {
      store[key] = String(value);
    },
    removeItem: (key: string) => {
      delete store[key];
    },
    clear: () => {
      store = {};
    },
    get length() {
      return Object.keys(store).length;
    },
    key: (index: number) => Object.keys(store)[index] || null
  };
}

let cookieStore = '';
if (typeof globalThis.document === 'undefined') {
  (globalThis as any).document = {
    get cookie() {
      return cookieStore;
    },
    set cookie(val: string) {
      cookieStore = val;
    }
  };
}
if (typeof globalThis.sessionStorage === 'undefined') {
  (globalThis as any).sessionStorage = createStorageMock();
}
if (typeof globalThis.localStorage === 'undefined') {
  (globalThis as any).localStorage = createStorageMock();
}
if (typeof globalThis.window === 'undefined') {
  (globalThis as any).window = globalThis;
  (globalThis as any).window.location = { protocol: 'https:' };
}

describe('Authentication & Profile Validation Engine', () => {
  beforeEach(() => {
    // Clear storage and cookies before each test
    sessionStorage.clear();
    localStorage.clear();
    cookieStore = '';
  });

  describe('1. Email Validation (RFC 5322 Compliant)', () => {
    it('accepts valid email addresses', () => {
      const validEmails = [
        'aspirant@gmail.com',
        'kavitha.sundaram@tamilnadu.gov.in',
        'student+tnpsc@domain.co.in',
        'user_123@sub.college.edu'
      ];
      for (const email of validEmails) {
        const result = validateEmail(email);
        expect(result.valid).toBe(true);
        expect(result.clean).toBe(email.toLowerCase().trim());
      }
    });

    it('rejects invalid email formats', () => {
      const invalidEmails = [
        '',
        'notanemail',
        '@missinguser.com',
        'user@',
        'user@nodot',
        'spaces in@email.com',
        'double@@domain.com'
      ];
      for (const email of invalidEmails) {
        const result = validateEmail(email);
        expect(result.valid).toBe(false);
        expect(result.error).toBeDefined();
      }
    });
  });

  describe('2. Indian Mobile Number Validation & Normalization', () => {
    it('accepts and normalizes valid Indian 10-digit mobile numbers', () => {
      // Must start with 6, 7, 8, or 9
      const validCases = [
        { input: '9840123456', expected: '+91 98401 23456' },
        { input: '+91 98401 23456', expected: '+91 98401 23456' },
        { input: '919840123456', expected: '+91 98401 23456' },
        { input: '09840123456', expected: '+91 98401 23456' },
        { input: '8765432109', expected: '+91 87654 32109' },
        { input: '7654321098', expected: '+91 76543 21098' },
        { input: '6345678901', expected: '+91 63456 78901' },
        { input: ' 98401-23456 ', expected: '+91 98401 23456' }
      ];

      for (const { input, expected } of validCases) {
        const result = validatePhone(input);
        expect(result.valid).toBe(true);
        expect(result.formatted).toBe(expected);
      }
    });

    it('rejects invalid or non-Indian mobile numbers', () => {
      const invalidNumbers = [
        '',
        '1234567890', // Starts with 1
        '5551234567', // Starts with 5
        '0442435678', // Landline format starting with 044
        '984012345',  // 9 digits (too short)
        '98401234567', // 11 digits (too long)
        'abcdefghij', // Letters
        '98401abcd0'  // Mixed characters
      ];

      for (const phone of invalidNumbers) {
        const result = validatePhone(phone);
        expect(result.valid).toBe(false);
        expect(result.error).toBeDefined();
      }
    });
  });

  describe('3. Unified Identifier Dispatcher (Email or Phone)', () => {
    it('routes email input to email validator', () => {
      const res = validateIdentifier('aspirant@onepercent.org');
      expect(res.valid).toBe(true);
      expect(res.type).toBe('email');
    });

    it('routes phone input to phone validator', () => {
      const res = validateIdentifier('9840123456');
      expect(res.valid).toBe(true);
      expect(res.type).toBe('phone');
    });

    it('rejects ambiguous or empty input', () => {
      const res = validateIdentifier('');
      expect(res.valid).toBe(false);
      expect(res.error).toBeDefined();
    });
  });

  describe('4. Full Name Validation & XSS Defense', () => {
    it('accepts valid English and Tamil Unicode names with initials', () => {
      const validNames = [
        'Kavitha Sundaram',
        'கவிதா சுந்தரம்',
        'S. Ramanathan',
        'A. P. J. Abdul Kalam',
        'மு. கருணாநிதி',
        'Mary Ann O\'Connor'
      ];

      for (const name of validNames) {
        const res = validateName(name);
        expect(res.valid).toBe(true);
        expect(res.clean).toBeDefined();
      }
    });

    it('blocks XSS payloads and script tags in name input', () => {
      const maliciousNames = [
        '<script>alert("xss")</script>',
        '<img src=x onerror=alert(1)>',
        'javascript:void(0)',
        'onclick=alert(1)',
        'Drop Table users;'
      ];

      for (const malicious of maliciousNames) {
        const res = validateName(malicious);
        expect(res.valid).toBe(false);
        expect(res.error).toBeDefined();
      }
    });

    it('enforces length boundaries (2 to 70 characters)', () => {
      expect(validateName('A').valid).toBe(false); // Too short
      expect(validateName('A'.repeat(71)).valid).toBe(false); // Too long
      expect(validateName('Al').valid).toBe(true); // Min boundary
    });
  });

  describe('5. Password Strength & Vulnerability Shield', () => {
    it('rejects passwords shorter than 8 characters', () => {
      const res = validatePassword('Pass1!');
      expect(res.valid).toBe(false);
      expect(res.error).toContain('at least 8 characters');
    });

    it('blocks commonly compromised and predictable passwords', () => {
      const weakPasswords = [
        'password',
        '12345678',
        'password123',
        'admin123',
        'qwerty123',
        'iloveyou',
        'tnpsc2026'
      ];

      for (const weak of weakPasswords) {
        const res = validatePassword(weak);
        expect(res.valid).toBe(false);
        expect(res.error).toContain('common');
      }
    });

    it('scores password complexity accurately', () => {
      // 8 chars lower only -> score 1
      const p1 = validatePassword('abcdefgh');
      expect(p1.valid).toBe(true);
      expect(p1.score).toBe(1);

      // Mixed case + numbers -> score 3
      const p2 = validatePassword('Passw0rd2026');
      expect(p2.valid).toBe(true);
      expect(p2.score).toBe(3);

      // High entropy: upper + lower + numbers + symbols + length >= 10 -> score 4
      const p3 = validatePassword('Tnp$c_Rank_1#2026!');
      expect(p3.valid).toBe(true);
      expect(p3.score).toBe(4);
    });
  });

  describe('6. Tamil Nadu District Validation', () => {
    it('accepts all 38 official TN districts and Puducherry', () => {
      expect(TN_DISTRICTS.length).toBe(39);
      for (const d of ['Chennai', 'Madurai', 'Coimbatore', 'Tiruchirappalli', 'Puducherry']) {
        const res = validateDistrict(d);
        expect(res.valid).toBe(true);
      }
    });

    it('rejects non-Tamil Nadu or arbitrary injected values', () => {
      const invalid = ['New York', 'London', 'Karnataka', '<script>', 'unknown_district'];
      for (const d of invalid) {
        const res = validateDistrict(d);
        expect(res.valid).toBe(false);
        expect(res.error).toBeDefined();
      }
    });
  });

  describe('7. Input Sanitization (Anti-XSS)', () => {
    it('escapes dangerous HTML characters', () => {
      const input = '<div class="alert">Hello & Welcome! \'Test\'</div>';
      const clean = sanitizeInput(input);
      expect(clean).not.toContain('<');
      expect(clean).not.toContain('>');
      expect(clean).toContain('&lt;');
      expect(clean).toContain('&gt;');
      expect(clean).toContain('&quot;');
    });
  });

  describe('8. Client Rate Limiter & Brute-Force Shield', () => {
    it('allows requests within threshold and locks out on breach', () => {
      const key = 'test_login';
      const maxAttempts = 3;
      const windowMs = 5000;

      // 1st attempt: OK
      let lock = ClientRateLimiter.checkRateLimit(key, maxAttempts, windowMs);
      expect(lock.isLocked).toBe(false);
      ClientRateLimiter.recordAttempt(key, maxAttempts, windowMs);

      // 2nd attempt: OK
      lock = ClientRateLimiter.checkRateLimit(key, maxAttempts, windowMs);
      expect(lock.isLocked).toBe(false);
      ClientRateLimiter.recordAttempt(key, maxAttempts, windowMs);

      // 3rd attempt: OK (locks after 3rd recorded failure)
      ClientRateLimiter.recordAttempt(key, maxAttempts, windowMs);

      // 4th check: Locked out!
      lock = ClientRateLimiter.checkRateLimit(key, maxAttempts, windowMs);
      expect(lock.isLocked).toBe(true);
      expect(lock.remainingSeconds).toBeGreaterThan(0);

      // Reset clears lock
      ClientRateLimiter.reset(key);
      lock = ClientRateLimiter.checkRateLimit(key, maxAttempts, windowMs);
      expect(lock.isLocked).toBe(false);
    });
  });

  describe('9. Session Security & Expiration Enforcement', () => {
    it('discards expired sessions automatically on retrieval', () => {
      // Mock an expired session
      const expiredSession = {
        user: {
          id: 'test_user',
          display_name: 'Test Aspirant',
          role: 'student_free',
          target_exam: 'Group 4',
          preferred_language: 'en',
          daily_goal_questions: 50,
          current_streak_days: 1,
          questions_solved_count: 10,
          accuracy_percentage: 80,
          subscription_tier: 'free'
        },
        token: 'expired_jwt_token',
        expires_at: Date.now() - 1000 // 1 second in the past
      };

      localStorage.setItem('aspirant_auth_session', JSON.stringify(expiredSession));

      const session = AuthService.getClientSession();
      expect(session).toBeNull();
      // Storage should have been purged or marked as guest
      expect(localStorage.getItem('aspirant_auth_session')).toBe('guest');
    });

    it('retains and parses valid active sessions', () => {
      const activeSession = {
        user: {
          id: 'valid_user',
          display_name: 'Kavitha Sundaram',
          role: 'student_pro',
          target_exam: 'Group 4',
          preferred_language: 'en',
          daily_goal_questions: 50,
          current_streak_days: 14,
          questions_solved_count: 38,
          accuracy_percentage: 84.2,
          subscription_tier: 'pro'
        },
        session_token: 'active_jwt_token',
        expires_at: Date.now() + 24 * 60 * 60 * 1000 // 24 hours in the future
      };

      localStorage.setItem('aspirant_auth_session', JSON.stringify(activeSession));

      const session = AuthService.getClientSession();
      expect(session).not.toBeNull();
      expect(session?.user.display_name).toBe('Kavitha Sundaram');
      expect(session?.user.role).toBe('student_pro');
    });

    it('updateUserProfile persists updates to active session and profile', async () => {
      // Setup initial session
      const initialSession = {
        user: {
          id: 'valid_user',
          display_name: 'Original Name',
          role: 'student_free',
          target_exam: 'Group 4',
          preferred_language: 'en',
          district: 'Chennai',
          daily_goal_questions: 50,
          current_streak_days: 5,
          questions_solved_count: 20,
          accuracy_percentage: 75,
          subscription_tier: 'free'
        },
        session_token: 'active_jwt_token',
        expires_at: Date.now() + 3600 * 1000
      };
      localStorage.setItem('aspirant_auth_session', JSON.stringify(initialSession));

      const updated = await AuthService.updateUserProfile({
        display_name: 'Kavitha Sundaram, Deputy Collector',
        district: 'Madurai',
        daily_goal_questions: 100
      });

      expect(updated.display_name).toBe('Kavitha Sundaram, Deputy Collector');
      expect(updated.district).toBe('Madurai');
      expect(updated.daily_goal_questions).toBe(100);

      const refreshed = AuthService.getClientSession();
      expect(refreshed?.user.display_name).toBe('Kavitha Sundaram, Deputy Collector');
      expect(refreshed?.user.district).toBe('Madurai');
    });
  });
});
