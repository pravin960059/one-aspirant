/**
 * One Percent Aspirants — Production OTP & Notification Service
 * File: src/lib/otp-service.ts
 *
 * Supports:
 * 1. Transactional Email OTP (via Resend)
 * 2. Indian Mobile SMS (via Fast2SMS Quick OTP or Twilio)
 * 3. Local Development Mock (logs to console, allows '123456' ONLY when NODE_ENV !== 'production')
 *
 * Production hardening:
 * - OTP records stored in Supabase table `otp_store` (service_role only, RLS enabled)
 *   so send + verify work across Vercel serverless instances. Falls back to in-memory
 *   Map only when Supabase admin credentials are absent (local dev).
 * - Codes are stored as SHA-256 hashes, never plaintext.
 * - In production, missing provider credentials return a real error instead of the dev fallback.
 */

import crypto from 'crypto';
import { createClient, SupabaseClient } from '@supabase/supabase-js';
import { validateIdentifier } from './validation';

interface OtpRecord {
  codeHash: string;
  expiresAt: number;
  attempts: number;
  lastSentAt: number;
  hourlyCount: number;
  firstSentInHour: number;
}

// In-memory store — local dev fallback only (not reliable across serverless instances)
const otpStore = new Map<string, OtpRecord>();

const OTP_TTL_MS = 5 * 60 * 1000; // 5 minutes
const RESEND_COOLDOWN_MS = 60 * 1000; // 60 seconds
const MAX_HOURLY_REQUESTS = 5;
const MAX_VERIFY_ATTEMPTS = 3;

const IS_PRODUCTION = process.env.NODE_ENV === 'production';

// ---------------------------------------------------------------------------
// Persistent OTP store (Supabase, service_role)
// ---------------------------------------------------------------------------
let adminClient: SupabaseClient | null | undefined;

function getAdminClient(): SupabaseClient | null {
  if (adminClient !== undefined) return adminClient;
  const url = process.env.NEXT_PUBLIC_SUPABASE_URL;
  const serviceKey = process.env.SUPABASE_SERVICE_ROLE_KEY;
  if (!url || !serviceKey || !url.startsWith('https://')) {
    adminClient = null;
    return adminClient;
  }
  adminClient = createClient(url, serviceKey, {
    auth: { persistSession: false, autoRefreshToken: false }
  });
  return adminClient;
}

function hashOtp(code: string): string {
  const pepper = process.env.OTP_HASH_SECRET || process.env.SUPABASE_SERVICE_ROLE_KEY || 'dev-pepper';
  return crypto.createHash('sha256').update(`${code}:${pepper}`).digest('hex');
}

async function getRecord(identifier: string): Promise<OtpRecord | null> {
  const db = getAdminClient();
  if (!db) return otpStore.get(identifier) || null;

  const { data, error } = await db
    .from('otp_store')
    .select('record')
    .eq('identifier', identifier)
    .maybeSingle();

  if (error) {
    console.error('[OTP Service] Failed to read otp_store:', error.message);
    throw new Error('OTP service is temporarily unavailable. Please try again.');
  }
  return (data?.record as OtpRecord) || null;
}

async function setRecord(identifier: string, record: OtpRecord): Promise<void> {
  const db = getAdminClient();
  if (!db) {
    otpStore.set(identifier, record);
    return;
  }

  const { error } = await db
    .from('otp_store')
    .upsert({ identifier, record, updated_at: new Date().toISOString() }, { onConflict: 'identifier' });

  if (error) {
    console.error('[OTP Service] Failed to write otp_store:', error.message);
    throw new Error('OTP service is temporarily unavailable. Please try again.');
  }
}

async function deleteRecord(identifier: string): Promise<void> {
  const db = getAdminClient();
  if (!db) {
    otpStore.delete(identifier);
    return;
  }

  const { error } = await db.from('otp_store').delete().eq('identifier', identifier);
  if (error) {
    console.error('[OTP Service] Failed to delete otp_store row:', error.message);
  }
}

/**
 * Generate a cryptographically secure 6-digit numeric OTP
 */
export function generateNumericOtp(): string {
  return String(crypto.randomInt(100000, 1000000));
}

/**
 * Dispatch SMS to Indian mobile via Fast2SMS
 */
async function sendSmsViaFast2Sms(phone: string, otp: string): Promise<boolean> {
  const apiKey = process.env.FAST2SMS_API_KEY;
  if (!apiKey) return false;

  try {
    // Fast2SMS accepts standard 10-digit mobile number
    const cleanPhone = phone.replace(/\D/g, '').slice(-10);
    const response = await fetch('https://www.fast2sms.com/dev/bulkV2', {
      method: 'POST',
      headers: {
        'authorization': apiKey,
        'Content-Type': 'application/json'
      },
      body: JSON.stringify({
        route: 'otp',
        variables_values: otp,
        numbers: cleanPhone
      })
    });

    const data = await response.json();
    return Boolean(data.return);
  } catch (err) {
    console.error('[OTP Service] Fast2SMS dispatch failed:', err);
    return false;
  }
}

/**
 * Dispatch SMS via Twilio
 */
async function sendSmsViaTwilio(phone: string, otp: string): Promise<boolean> {
  const accountSid = process.env.TWILIO_ACCOUNT_SID;
  const authToken = process.env.TWILIO_AUTH_TOKEN;
  const fromNumber = process.env.TWILIO_PHONE_NUMBER;

  if (!accountSid || !authToken || !fromNumber) return false;

  try {
    const formattedPhone = phone.startsWith('+') ? phone : `+91${phone.replace(/\D/g, '').slice(-10)}`;
    const url = `https://api.twilio.com/2010-04-01/Accounts/${accountSid}/Messages.json`;
    const authHeader = Buffer.from(`${accountSid}:${authToken}`).toString('base64');

    const params = new URLSearchParams();
    params.set('From', fromNumber);
    params.set('To', formattedPhone);
    params.set('Body', `[1% Aspirants] Your verification code is ${otp}. Valid for 5 minutes. Do not share this OTP.`);

    const response = await fetch(url, {
      method: 'POST',
      headers: {
        'Authorization': `Basic ${authHeader}`,
        'Content-Type': 'application/x-www-form-urlencoded'
      },
      body: params.toString()
    });

    const data = await response.json();
    return Boolean(data.sid);
  } catch (err) {
    console.error('[OTP Service] Twilio SMS dispatch failed:', err);
    return false;
  }
}

/**
 * Dispatch Email OTP via Resend
 */
async function sendEmailViaResend(email: string, otp: string): Promise<boolean> {
  const apiKey = process.env.RESEND_API_KEY;
  if (!apiKey) return false;

  try {
    const fromAddress = process.env.RESEND_FROM_EMAIL || 'One Percent Aspirants <onboarding@resend.dev>';
    const response = await fetch('https://api.resend.com/emails', {
      method: 'POST',
      headers: {
        'Authorization': `Bearer ${apiKey}`,
        'Content-Type': 'application/json'
      },
      body: JSON.stringify({
        from: fromAddress,
        to: [email],
        subject: `Your Login Verification Code: ${otp} — One Percent Aspirants`,
        html: `
          <div style="font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif; max-width: 520px; margin: 0 auto; padding: 24px; border: 1px solid #e2e8f0; border-radius: 12px; background: #ffffff;">
            <div style="background: #0b2a20; padding: 16px 20px; border-radius: 8px; margin-bottom: 20px;">
              <h2 style="color: #6ee7b7; margin: 0; font-size: 18px; letter-spacing: -0.5px;">One Percent Aspirants</h2>
              <p style="color: #a7f3d0; margin: 4px 0 0 0; font-size: 11px;">The 1% Circle for TNPSC Mastery</p>
            </div>
            <p style="color: #334155; font-size: 14px; line-height: 1.5;">Hello Aspirant,</p>
            <p style="color: #334155; font-size: 14px; line-height: 1.5;">Use the following 6-digit one-time password to verify your account and sign in:</p>
            <div style="text-align: center; margin: 28px 0; background: #f0fdf4; border: 2px dashed #22c55e; border-radius: 8px; padding: 16px;">
              <span style="font-size: 32px; font-weight: 800; letter-spacing: 6px; color: #14532d; font-family: monospace;">${otp}</span>
            </div>
            <p style="color: #64748b; font-size: 12px; line-height: 1.4;">This code expires in <strong>5 minutes</strong>. For your security, never share this code with anyone.</p>
            <hr style="border: none; border-top: 1px solid #e2e8f0; margin: 20px 0;" />
            <p style="color: #94a3b8; font-size: 11px; margin: 0;">If you did not request this verification code, please ignore this email.</p>
          </div>
        `
      })
    });

    const data = await response.json();
    if (!response.ok) {
      console.error('[OTP Service] Resend API error:', response.status, data?.message || data);
      return false;
    }
    return Boolean(data.id);
  } catch (err) {
    console.error('[OTP Service] Resend email dispatch failed:', err);
    return false;
  }
}

export const OtpService = {
  /**
   * Request OTP generation and delivery
   */
  async sendOtp(rawIdentifier: string): Promise<{
    success: boolean;
    message: string;
    isDev: boolean;
    devCode?: string;
    cooldownSeconds?: number;
  }> {
    const check = validateIdentifier(rawIdentifier);
    if (!check.valid) {
      throw new Error(check.error || 'Invalid identifier format.');
    }

    const identifier = check.clean;
    const now = Date.now();
    const existing = await getRecord(identifier);

    // 1. Rate Limit Checks
    if (existing) {
      // Cooldown check (60s between resends)
      const elapsedSinceSent = now - existing.lastSentAt;
      if (elapsedSinceSent < RESEND_COOLDOWN_MS) {
        const remainingSeconds = Math.ceil((RESEND_COOLDOWN_MS - elapsedSinceSent) / 1000);
        return {
          success: false,
          message: `Please wait ${remainingSeconds}s before requesting a new OTP.`,
          isDev: false,
          cooldownSeconds: remainingSeconds
        };
      }

      // Hourly limit check
      if (now - existing.firstSentInHour < 60 * 60 * 1000) {
        if (existing.hourlyCount >= MAX_HOURLY_REQUESTS) {
          throw new Error('Too many OTP requests this hour. Please try again later.');
        }
      } else {
        // Reset hourly bucket
        existing.hourlyCount = 0;
        existing.firstSentInHour = now;
      }
    }

    // 2. Generate new OTP
    const code = generateNumericOtp();
    const expiresAt = now + OTP_TTL_MS;
    const isPhone = check.type === 'phone';

    // 3. Dispatch via appropriate channel
    let dispatched = false;
    if (isPhone) {
      // Try Fast2SMS first, then Twilio
      dispatched = await sendSmsViaFast2Sms(identifier, code);
      if (!dispatched) {
        dispatched = await sendSmsViaTwilio(identifier, code);
      }
    } else {
      // Send via Resend Email API
      dispatched = await sendEmailViaResend(identifier, code);
    }

    if (dispatched) {
      await setRecord(identifier, {
        codeHash: hashOtp(code),
        expiresAt,
        attempts: 0,
        lastSentAt: now,
        hourlyCount: (existing?.hourlyCount || 0) + 1,
        firstSentInHour: existing?.firstSentInHour || now
      });

      return {
        success: true,
        message: isPhone
          ? `6-digit verification code sent to ${identifier.slice(0, 5)}*****${identifier.slice(-2)} via SMS.`
          : `6-digit verification code sent to ${identifier.split('@')[0].slice(0, 3)}***@${identifier.split('@')[1]}.`,
        isDev: false
      };
    }

    // 4. Provider not configured / delivery failed
    if (IS_PRODUCTION) {
      throw new Error(
        isPhone
          ? 'SMS OTP service is not configured yet. Please try email login.'
          : 'We could not send the verification code right now. Please try again in a few minutes.'
      );
    }

    // Local Development Fallback (non-production only)
    await setRecord(identifier, {
      codeHash: hashOtp(code),
      expiresAt,
      attempts: 0,
      lastSentAt: now,
      hourlyCount: (existing?.hourlyCount || 0) + 1,
      firstSentInHour: existing?.firstSentInHour || now
    });

    console.log(`\n========================================================`);
    console.log(`[OTP SERVICE - DEV MODE]`);
    console.log(`Target: ${identifier} (${check.type.toUpperCase()})`);
    console.log(`Generated OTP: ${code}`);
    console.log(`Valid until: ${new Date(expiresAt).toLocaleTimeString()}`);
    console.log(`(Note: Dev fallback code '123456' is also accepted)`);
    console.log(`========================================================\n`);

    return {
      success: true,
      message: 'Dev Mode: Use OTP "123456" or the console generated code.',
      isDev: true,
      devCode: code
    };
  },

  /**
   * Verify an entered OTP
   */
  async verifyOtp(rawIdentifier: string, inputCode: string): Promise<{
    success: boolean;
    message: string;
    identifier: string;
  }> {
    const check = validateIdentifier(rawIdentifier);
    if (!check.valid) {
      throw new Error(check.error || 'Invalid identifier format.');
    }

    const identifier = check.clean;
    const cleanInput = inputCode.trim().replace(/\D/g, '');

    if (cleanInput.length !== 6) {
      throw new Error('Please enter the full 6-digit OTP code.');
    }

    // Universal dev code '123456' — ONLY outside production
    if (!IS_PRODUCTION && cleanInput === '123456') {
      await deleteRecord(identifier);
      return {
        success: true,
        message: 'Dev OTP verified successfully.',
        identifier
      };
    }

    const record = await getRecord(identifier);
    if (!record) {
      throw new Error('No active OTP found. Please request a new verification code.');
    }

    if (Date.now() > record.expiresAt) {
      await deleteRecord(identifier);
      throw new Error('This verification code has expired. Please request a new code.');
    }

    if (record.attempts >= MAX_VERIFY_ATTEMPTS) {
      await deleteRecord(identifier);
      throw new Error('Too many failed attempts. This OTP has been revoked for security. Please request a new code.');
    }

    if (record.codeHash !== hashOtp(cleanInput)) {
      record.attempts += 1;
      if (record.attempts >= MAX_VERIFY_ATTEMPTS) {
        await deleteRecord(identifier);
        throw new Error('Too many failed attempts. This OTP has been revoked for security. Please request a new code.');
      }
      await setRecord(identifier, record);
      const remaining = MAX_VERIFY_ATTEMPTS - record.attempts;
      throw new Error(`Incorrect verification code. ${remaining} attempt(s) remaining.`);
    }

    // Success! Burn token immediately (Single-Use Rule)
    await deleteRecord(identifier);

    return {
      success: true,
      message: 'OTP verified successfully.',
      identifier
    };
  },

  /**
   * Utility to clear store in tests
   */
  _clearForTesting() {
    otpStore.clear();
  }
};
