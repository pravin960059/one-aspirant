/**
 * Stable per-person identity (P3a) — SERVER ONLY.
 *
 * One `user_profiles` row per person, found/created by email or phone
 * (OTP sign-in) or by Supabase auth user id/email (password/OAuth).
 * Uses the service_role client (bypasses RLS + the 009 pinning trigger,
 * which reserves privileged columns for server-side writes).
 * Returns null when service credentials are unavailable (local dev),
 * so callers can fall back to a deterministic dev identity.
 */

import { createClient, SupabaseClient } from '@supabase/supabase-js';
import { UserProfile } from '@/types';

let cached: SupabaseClient | null | undefined;

export function getServiceClient(): SupabaseClient | null {
  if (cached !== undefined) return cached;
  const url = process.env.NEXT_PUBLIC_SUPABASE_URL;
  const key = process.env.SUPABASE_SERVICE_ROLE_KEY;
  if (!url || !key || !url.startsWith('https://')) {
    cached = null;
    return cached;
  }
  cached = createClient(url, key, { auth: { persistSession: false, autoRefreshToken: false } });
  return cached;
}

type ProfileRow = Record<string, any>;

function rowToProfile(row: ProfileRow): UserProfile {
  const role = row.role === 'admin' || row.role === 'student_pro' ? row.role : 'student_free';
  const tier = row.subscription_tier === 'pro' || role === 'admin' || role === 'student_pro' ? 'pro' : 'free';
  return {
    id: row.id,
    email: row.email || undefined,
    phone: row.phone || undefined,
    display_name: row.display_name || row.email?.split('@')[0] || 'Aspirant',
    role,
    target_exam: row.target_exam || 'TNPSC Group 4',
    preferred_language: row.preferred_language === 'ta' ? 'ta' : 'en',
    district: row.district || undefined,
    daily_goal_questions: row.daily_goal_questions ?? 50,
    current_streak_days: row.current_streak_days ?? 0,
    questions_solved_count: row.questions_solved_count ?? 0,
    accuracy_percentage: Number(row.accuracy_percentage ?? 0),
    subscription_tier: tier,
    subscription_valid_until: row.subscription_valid_until || undefined,
    created_at: row.created_at || undefined,
  };
}

const DEFAULTS = {
  role: 'student_free',
  subscription_tier: 'free',
  preferred_language: 'en',
  target_exam: 'TNPSC Group 4',
  daily_goal_questions: 50,
  current_streak_days: 0,
  questions_solved_count: 0,
  accuracy_percentage: 0,
};

async function findBy(db: SupabaseClient, field: 'email' | 'phone' | 'id', value: string): Promise<UserProfile | null> {
  const { data, error } = await db.from('user_profiles').select('*').eq(field, value).maybeSingle();
  if (error) throw new Error(`Profile lookup failed: ${error.message}`);
  return data ? rowToProfile(data) : null;
}

/** OTP identity: email (lowercased) or 10-digit phone (raw, per validateIdentifier). */
export async function getOrCreateUserByIdentifier(cleanId: string, isEmail: boolean): Promise<UserProfile | null> {
  const db = getServiceClient();
  if (!db) return null;
  const field = isEmail ? 'email' : 'phone';
  const existing = await findBy(db, field, cleanId);
  if (existing) return existing;

  const insert: ProfileRow = {
    ...DEFAULTS,
    display_name: isEmail ? cleanId.split('@')[0] : 'Aspirant',
  };
  insert[field] = cleanId;

  const { data, error } = await db.from('user_profiles').insert(insert).select('*').single();
  if (!error && data) return rowToProfile(data);
  // Race: another request created the row first (unique email/phone).
  const raced = await findBy(db, field, cleanId).catch(() => null);
  if (raced) return raced;
  throw new Error(`Profile creation failed: ${error?.message || 'unknown error'}`);
}

/** Supabase Auth identity: link by auth user id, else by email, else create with id = auth uid. */
export async function getOrCreateUserBySupabaseAuth(authUserId: string, email?: string): Promise<UserProfile | null> {
  const db = getServiceClient();
  if (!db) return null;

  const byId = await findBy(db, 'id', authUserId).catch(() => null);
  if (byId) return byId;
  if (email) {
    const byEmail = await findBy(db, 'email', email.toLowerCase()).catch(() => null);
    if (byEmail) return byEmail;
  }

  const { data, error } = await db
    .from('user_profiles')
    .insert({
      id: authUserId,
      email: email?.toLowerCase(),
      display_name: email ? email.split('@')[0] : 'Aspirant',
      ...DEFAULTS,
    })
    .select('*')
    .single();
  if (!error && data) return rowToProfile(data);
  if (email) return findBy(db, 'email', email.toLowerCase()).catch(() => null);
  throw new Error(`Profile creation failed: ${error?.message || 'unknown error'}`);
}

export async function getUserById(userId: string): Promise<UserProfile | null> {
  const db = getServiceClient();
  if (!db) return null;
  return findBy(db, 'id', userId);
}
