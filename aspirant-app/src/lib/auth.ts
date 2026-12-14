// ==============================================================================
// Aspirant Platform - Production Authentication, RBAC & Single-Device Session Lock
// ==============================================================================

import { UserProfile, UserRole, AuthSession, SignupPayload, OnboardingPayload } from '@/types';
import { supabase, isSupabaseConfigured } from './supabase';
import { dbAdapter } from './db-adapter';
import {
  validateEmail,
  validatePhone,
  validateIdentifier,
  validateName,
  validatePassword,
  validateDistrict,
  sanitizeInput
} from './validation';

const LOCAL_STORAGE_SESSION_KEY = 'aspirant_auth_session';

// Default mock profiles for quick dev switching & offline mode
export const MOCK_PROFILES: Record<UserRole, UserProfile> = {
  student_free: {
    id: 'user_free_101',
    email: 'kavitha.free@aspirant.tn.gov.in',
    phone: '+91 98765 43210',
    display_name: 'கவிதா சுந்தரம் (Kavitha S)',
    role: 'student_free',
    target_exam: 'Group 4',
    preferred_language: 'ta',
    district: 'Madurai',
    daily_goal_questions: 25,
    current_streak_days: 14,
    questions_solved_count: 38,
    accuracy_percentage: 84.2,
    subscription_tier: 'free',
    active_session_token: 'sess_free_mock_token',
    weak_topics: ['polity-preamble', 'aptitude-compound-interest'],
    revision_due_count: 5,
    created_at: '2026-01-10T10:00:00Z'
  },
  student_pro: {
    id: 'user_pro_202',
    email: 'vetrivel.pro@aspirant.tn.gov.in',
    phone: '+91 94433 22110',
    display_name: 'வெற்றிவேல் பழனி (Vetrivel P)',
    role: 'student_pro',
    target_exam: 'Group 2/2A',
    preferred_language: 'ta',
    district: 'Chennai',
    daily_goal_questions: 50,
    current_streak_days: 28,
    questions_solved_count: 312,
    accuracy_percentage: 91.5,
    subscription_tier: 'pro',
    subscription_valid_until: '2027-01-01T00:00:00Z',
    active_session_token: 'sess_pro_mock_token',
    weak_topics: ['general-science-acids-bases'],
    revision_due_count: 2,
    created_at: '2025-11-01T08:30:00Z'
  },
  admin: {
    id: 'user_admin_999',
    email: 'admin.director@aspirant.tn.gov.in',
    phone: '+91 99999 00000',
    display_name: 'Dr. Selvanathan IAS (Admin / Syllabus Director)',
    role: 'admin',
    target_exam: 'Group 1',
    preferred_language: 'en',
    district: 'Chennai',
    daily_goal_questions: 100,
    current_streak_days: 90,
    questions_solved_count: 850,
    accuracy_percentage: 98.0,
    subscription_tier: 'pro',
    subscription_valid_until: '2030-12-31T23:59:59Z',
    active_session_token: 'sess_admin_mock_token',
    created_at: '2025-01-01T00:00:00Z'
  }
};

export class AuthService {
  // 1. Get Current Client Session
  static getClientSession(): AuthSession | null {
    if (typeof window === 'undefined') return null;
    try {
      // 1. Check localStorage first for real candidate session
      const stored = localStorage.getItem(LOCAL_STORAGE_SESSION_KEY);
      if (stored === 'guest') return null;
      if (stored) {
        const parsed: AuthSession = JSON.parse(stored);
        if (parsed.expires_at && parsed.expires_at < Date.now()) {
          // Session has expired! Automatically invalidate and clear
          this.logout();
          return null;
        }
        return parsed;
      }

      // 2. Cookie-role override for local test harnesses ONLY (never in production — P0)
      if (process.env.NODE_ENV !== 'production' && typeof document !== 'undefined') {
        const match = document.cookie.match(/aspirant_user_role=([^;]+)/);
        if (match) {
          const cookieRole = match[1].trim() as UserRole | 'guest';
          if (cookieRole === 'guest') return null;
          if (cookieRole === 'student_free' || cookieRole === 'student_pro' || cookieRole === 'admin') {
            const template = MOCK_PROFILES[cookieRole];
            return {
              user: template,
              session_token: template.active_session_token || 'sess_cookie',
              expires_at: Date.now() + 7 * 24 * 60 * 60 * 1000
            };
          }
        }
      }
    } catch {
      // ignore
    }
    // Unauthenticated visitors start as Guest (must explicitly log in)
    return null;
  }

  // 2. Set Session & Sync with Cookies for Middleware RBAC
  static setClientSession(session: AuthSession | null) {
    if (typeof window === 'undefined') return;

    // P0: JS NEVER writes auth cookies. The signed session cookie is
    // httpOnly and set only by server routes (/api/auth/otp/verify,
    // /api/auth/session); it is cleared by /api/auth/logout.
    if (!session) {
      localStorage.setItem(LOCAL_STORAGE_SESSION_KEY, 'guest');
      return;
    }

    localStorage.setItem(LOCAL_STORAGE_SESSION_KEY, JSON.stringify(session));
  }

  /** Exchange a Supabase access token for a server-signed session (best effort). */
  static async exchangeSupabaseToken(accessToken: string): Promise<AuthSession | null> {
    if (typeof window === 'undefined') return null;
    try {
      const res = await fetch('/api/auth/session', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ accessToken }),
      });
      const json = await res.json();
      if (json.success && json.session) {
        localStorage.setItem(LOCAL_STORAGE_SESSION_KEY, JSON.stringify(json.session));
        return json.session as AuthSession;
      }
    } catch {
      // Fall through to caller handling.
    }
    return null;
  }

  // 3. Email + Password Login
  static async loginWithPassword(email: string, pass: string): Promise<AuthSession> {
    const idRes = validateIdentifier(email);
    if (!idRes.valid) {
      throw new Error(idRes.error || 'Please enter a valid registered email or mobile number.');
    }
    if (!pass || pass.trim().length === 0) {
      throw new Error('Password cannot be empty.');
    }

    const cleanEmail = idRes.clean.toLowerCase();

    // Check if Supabase Auth is enabled
    if (isSupabaseConfigured && supabase) {
      const { data, error } = await supabase.auth.signInWithPassword({
        email: cleanEmail,
        password: pass
      });
      if (error) {
        throw new Error(error.message);
      }
      if (data.user) {
        // Exchange the Supabase access token for a server-signed session.
        const exchanged = data.session?.access_token
          ? await this.exchangeSupabaseToken(data.session.access_token)
          : null;
        if (exchanged) return exchanged;
        if (process.env.NODE_ENV === 'production') {
          throw new Error('Could not establish a secure session. Please try again.');
        }
        const profile = await dbAdapter.getUserProfile(data.user.id);
        const sessionToken = `sess_${crypto.randomUUID()}`;
        const session: AuthSession = {
          user: { ...profile, id: data.user.id, role: 'student_free', subscription_tier: 'free', active_session_token: sessionToken },
          session_token: sessionToken,
          expires_at: Date.now() + 7 * 24 * 60 * 60 * 1000
        };
        this.setClientSession(session);
        return session;
      }
    }

    // Local / Offline fallback — development only (P0: no substring role
    // escalation, no unauthenticated sessions in production).
    if (process.env.NODE_ENV === 'production') {
      throw new Error('Password sign-in is unavailable right now. Please use email OTP.');
    }
    const role: UserRole = 'student_free';
    const base = MOCK_PROFILES[role];
    const sessionToken = `sess_${Math.random().toString(36).substring(2, 12)}_${Date.now()}`;
    const user: UserProfile = {
      ...base,
      email: cleanEmail,
      active_session_token: sessionToken
    };

    const session: AuthSession = {
      user,
      session_token: sessionToken,
      expires_at: Date.now() + 7 * 24 * 60 * 60 * 1000
    };
    this.setClientSession(session);
    return session;
  }

  // 4. Request OTP (Email or Phone)
  static async requestOtp(identifier: string): Promise<{ success: boolean; message: string; isDev: boolean }> {
    const idRes = validateIdentifier(identifier);
    if (!idRes.valid) {
      throw new Error(idRes.error || 'Please enter a valid email or 10-digit Indian mobile number.');
    }
    const cleanId = idRes.clean;
    const isPhone = idRes.type === 'phone';

    // 1. Try production server API endpoint
    if (typeof window !== 'undefined') {
      try {
        const res = await fetch('/api/auth/otp/send', {
          method: 'POST',
          headers: { 'Content-Type': 'application/json' },
          body: JSON.stringify({ identifier: cleanId })
        });
        const json = await res.json();
        if (json.success) {
          return {
            success: true,
            message: json.message,
            isDev: Boolean(json.isDev)
          };
        } else if (json.error || json.cooldownSeconds || json.message) {
          // Do NOT fall through to Supabase Auth when the OTP API has already
          // answered (cooldown, rate limit, missing provider, etc.)
          throw new Error(json.error || json.message);
        }
      } catch (err: any) {
        if (err.message && !err.message.includes('fetch')) {
          throw err;
        }
      }
    }

    if (isSupabaseConfigured && supabase) {
      if (isPhone) {
        const { error } = await supabase.auth.signInWithOtp({ phone: cleanId });
        if (error) throw new Error(error.message);
      } else {
        const { error } = await supabase.auth.signInWithOtp({ email: cleanId });
        if (error) throw new Error(error.message);
      }
      return {
        success: true,
        message: 'OTP sent successfully to your device.',
        isDev: false
      };
    }

    // Local Dev fallback — development only (P0)
    if (process.env.NODE_ENV !== 'production') {
      return {
        success: true,
        message: 'Dev Mode: Use OTP "123456" to log in instantly.',
        isDev: true
      };
    }
    throw new Error('OTP service is unavailable right now. Please try again later.');
  }

  // 5. Verify OTP
  static async verifyOtp(identifier: string, token: string): Promise<AuthSession> {
    const cleanToken = token.trim().replace(/\D/g, '');
    if (cleanToken.length !== 6) {
      throw new Error('Please enter the complete 6-digit verification code.');
    }

    // 1. Try production server API endpoint
    if (typeof window !== 'undefined') {
      try {
        const res = await fetch('/api/auth/otp/verify', {
          method: 'POST',
          headers: { 'Content-Type': 'application/json' },
          body: JSON.stringify({ identifier: identifier.trim(), otp: cleanToken })
        });
        const json = await res.json();
        if (json.success && json.session) {
          this.setClientSession(json.session);
          return json.session;
        } else if (json.error) {
          throw new Error(json.error);
        }
      } catch (err: any) {
        if (err.message && !err.message.includes('fetch')) {
          throw err;
        }
      }
    }

    if (isSupabaseConfigured && supabase) {
      const isPhone = /^[0-9+ -]{10,14}$/.test(identifier.trim());
      const { data, error } = isPhone
        ? await supabase.auth.verifyOtp({ phone: identifier.trim(), token: cleanToken, type: 'sms' })
        : await supabase.auth.verifyOtp({ email: identifier.trim(), token: cleanToken, type: 'email' });

      if (error) throw new Error(error.message);
      if (data.user) {
        const exchanged = data.session?.access_token
          ? await this.exchangeSupabaseToken(data.session.access_token)
          : null;
        if (exchanged) return exchanged;
        throw new Error('Could not establish a secure session. Please try again.');
      }
    }

    // P0: '123456' universal code is accepted ONLY outside production (dev).
    if (process.env.NODE_ENV === 'production' || cleanToken !== '123456') {
      throw new Error('Invalid verification code. Please request a new code and try again.');
    }

    const sessionToken = `sess_otp_${Date.now()}`;
    const user: UserProfile = {
      ...MOCK_PROFILES.student_free,
      phone: identifier.includes('@') ? undefined : identifier,
      email: identifier.includes('@') ? identifier : undefined,
      active_session_token: sessionToken
    };

    const session: AuthSession = {
      user,
      session_token: sessionToken,
      expires_at: Date.now() + 7 * 24 * 60 * 60 * 1000
    };

    this.setClientSession(session);
    return session;
  }

  // 6. Register New Aspirant
  static async signup(payload: SignupPayload): Promise<AuthSession> {
    const nameRes = validateName(payload.full_name);
    if (!nameRes.valid) throw new Error(nameRes.error);

    const emailRes = validateEmail(payload.email);
    if (!emailRes.valid) throw new Error(emailRes.error);

    let cleanPhone: string | undefined = undefined;
    if (payload.phone && payload.phone.trim() !== '') {
      const phoneRes = validatePhone(payload.phone);
      if (!phoneRes.valid) throw new Error(phoneRes.error);
      cleanPhone = phoneRes.formatted;
    }

    const distRes = validateDistrict(payload.district);
    if (!distRes.valid) throw new Error(distRes.error);

    if (payload.password) {
      const passRes = validatePassword(payload.password);
      if (!passRes.valid) throw new Error(passRes.error);
    }
    if (isSupabaseConfigured && supabase && payload.password) {
      const { data, error } = await supabase.auth.signUp({
        email: payload.email,
        password: payload.password,
        options: {
          data: {
            display_name: payload.full_name,
            target_exam: payload.target_exam,
            preferred_language: payload.preferred_language,
            district: payload.district
          }
        }
      });
      if (error) throw new Error(error.message);
      if (data.user) {
        // Exchange for a server-signed session when Supabase returned one.
        const exchanged = data.session?.access_token
          ? await this.exchangeSupabaseToken(data.session.access_token)
          : null;
        if (exchanged) return exchanged;
        if (process.env.NODE_ENV === 'production') {
          throw new Error('Please confirm your email, then sign in with OTP.');
        }
        const sessionToken = `sess_${crypto.randomUUID()}`;
        const goal = payload.daily_goal_questions || 50;
        const newUser: UserProfile = {
          id: data.user.id,
          email: payload.email,
          phone: payload.phone,
          display_name: payload.full_name,
          role: 'student_free',
          target_exam: payload.target_exam,
          preferred_language: payload.preferred_language,
          district: payload.district,
          daily_goal_questions: goal,
          current_streak_days: 1,
          questions_solved_count: 0,
          accuracy_percentage: 0,
          subscription_tier: 'free',
          active_session_token: sessionToken,
          created_at: new Date().toISOString()
        };
        const session: AuthSession = {
          user: newUser,
          session_token: sessionToken,
          expires_at: Date.now() + 7 * 24 * 60 * 60 * 1000
        };
        this.setClientSession(session);
        return session;
      }
    }

    // Local Registration — development only (P0)
    if (process.env.NODE_ENV === 'production') {
      throw new Error('Registration is unavailable right now. Please use email OTP sign-in.');
    }
    const sessionToken = `sess_reg_${Date.now()}`;
    const goal = payload.daily_goal_questions || 50;
    const newUser: UserProfile = {
      id: `usr_${Date.now()}`,
      email: payload.email,
      phone: payload.phone,
      display_name: payload.full_name,
      role: 'student_free',
      target_exam: payload.target_exam,
      preferred_language: payload.preferred_language,
      district: payload.district,
      daily_goal_questions: goal,
      current_streak_days: 1,
      questions_solved_count: 0,
      accuracy_percentage: 0,
      subscription_tier: 'free',
      active_session_token: sessionToken,
      created_at: new Date().toISOString()
    };

    const session: AuthSession = {
      user: newUser,
      session_token: sessionToken,
      expires_at: Date.now() + 7 * 24 * 60 * 60 * 1000
    };
    this.setClientSession(session);
    return session;
  }

  // 7. Save Onboarding Goals
  static async completeOnboarding(payload: OnboardingPayload): Promise<void> {
    const current = this.getClientSession();
    if (!current) return;

    current.user.daily_goal_questions = payload.daily_goal_questions;
    this.setClientSession(current);

    if (isSupabaseConfigured && supabase) {
      await supabase
        .from('user_profiles')
        .update({ daily_goal_questions: payload.daily_goal_questions })
        .eq('id', current.user.id);
    }
  }

  // 8. Single-Device Session Concurrent Invalidation Check
  static async validateSessionToken(userId: string, currentToken: string): Promise<boolean> {
    if (isSupabaseConfigured && supabase) {
      const { data } = await supabase
        .from('user_profiles')
        .select('active_session_token')
        .eq('id', userId)
        .single();
      if (data && data.active_session_token && data.active_session_token !== currentToken) {
        return false; // Concurrently logged in elsewhere!
      }
    }
    return true;
  }

  // 9. Google OAuth Sign-In (with local dev fallback)
  static async loginWithGoogle(redirectTo: string = '/'): Promise<AuthSession | null> {
    if (isSupabaseConfigured && supabase && typeof window !== 'undefined') {
      const { error } = await supabase.auth.signInWithOAuth({
        provider: 'google',
        options: {
          redirectTo: `${window.location.origin}${redirectTo}`
        }
      });
      if (error) throw new Error(error.message);
      return null;
    }

    // Local / Dev fallback when Supabase OAuth is not configured — dev only (P0)
    if (process.env.NODE_ENV === 'production') {
      throw new Error('Google sign-in is not available yet.');
    }
    const sessionToken = `sess_google_${Date.now()}`;
    const googleUser: UserProfile = {
      ...MOCK_PROFILES.student_free,
      id: 'user_google_dev',
      email: 'aspirant.google@gmail.com',
      display_name: 'Google Aspirant',
      active_session_token: sessionToken
    };
    const session: AuthSession = {
      user: googleUser,
      session_token: sessionToken,
      expires_at: Date.now() + 7 * 24 * 60 * 60 * 1000
    };
    this.setClientSession(session);
    return session;
  }

  // 10. Instant Dev Role Switcher — hard-disabled in production (P0)
  static switchDevRole(role: UserRole | 'guest'): AuthSession | null {
    if (process.env.NODE_ENV === 'production') {
      return role === 'guest' ? null : this.getClientSession();
    }
    if (role === 'guest') {
      this.setClientSession(null);
      return null;
    }

    const template = MOCK_PROFILES[role];
    const sessionToken = `sess_${role}_${Date.now()}`;
    const session: AuthSession = {
      user: { ...template, active_session_token: sessionToken },
      session_token: sessionToken,
      expires_at: Date.now() + 7 * 24 * 60 * 60 * 1000
    };
    this.setClientSession(session);
    return session;
  }

  // 10. Logout
  static logout() {
    if (isSupabaseConfigured && supabase) {
      supabase.auth.signOut().catch(() => {});
    }
    // Clear the httpOnly signed-session cookie server-side (P0)
    if (typeof window !== 'undefined') {
      fetch('/api/auth/logout', { method: 'POST', keepalive: true }).catch(() => {});
    }
    this.setClientSession(null);
  }

  // 11. Update Profile (Name, Phone, District, Target Exam, Daily Goal)
  static async updateUserProfile(updates: Partial<UserProfile>): Promise<UserProfile> {
    const session = this.getClientSession();
    if (!session) {
      throw new Error('No active user session found to update.');
    }

    if (updates.display_name !== undefined) {
      const nRes = validateName(updates.display_name);
      if (!nRes.valid) throw new Error(nRes.error);
      session.user.display_name = nRes.clean;
    }

    if (updates.phone !== undefined && updates.phone.trim() !== '') {
      const pRes = validatePhone(updates.phone);
      if (!pRes.valid) throw new Error(pRes.error);
      session.user.phone = pRes.formatted;
    }

    if (updates.district !== undefined) {
      const dRes = validateDistrict(updates.district);
      if (!dRes.valid) throw new Error(dRes.error);
      session.user.district = dRes.clean;
    }

    if (updates.target_exam !== undefined) {
      session.user.target_exam = updates.target_exam;
    }

    if (updates.daily_goal_questions !== undefined) {
      session.user.daily_goal_questions = Math.max(10, Math.min(200, updates.daily_goal_questions));
    }

    if (updates.preferred_language !== undefined) {
      session.user.preferred_language = updates.preferred_language;
      // P3b: keep the global default-language key in sync.
      try { localStorage.setItem('aspirant_default_lang', updates.preferred_language); } catch {}
    }

    this.setClientSession(session);

    if (isSupabaseConfigured && supabase) {
      await supabase
        .from('user_profiles')
        .update({
          display_name: session.user.display_name,
          phone: session.user.phone,
          district: session.user.district,
          target_exam: session.user.target_exam,
          daily_goal_questions: session.user.daily_goal_questions,
          preferred_language: session.user.preferred_language,
          updated_at: new Date().toISOString()
        })
        .eq('id', session.user.id);
    }

    return session.user;
  }
}

