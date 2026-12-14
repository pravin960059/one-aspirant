-- 009: Pin privileged columns on user_profiles (P2 / security H1)
-- Problem: 007 granted table-level UPDATE to `authenticated` with a row-level
-- policy, so any signed-in user could PATCH their own row and set
-- role='admin' / subscription_tier='pro' / inflate telemetry counters.
-- Fix (defense in depth):
--  1. Column-level grants: authenticated may UPDATE only safe profile fields.
--  2. BEFORE INSERT/UPDATE trigger forces privileged columns to safe values
--     for non-service callers (service_role / postgres bypass for admin ops).

REVOKE UPDATE ON public.user_profiles FROM authenticated;
GRANT UPDATE (display_name, phone, district, target_exam, daily_goal_questions, preferred_language, updated_at)
  ON public.user_profiles TO authenticated;

CREATE OR REPLACE FUNCTION public.pin_user_profile_privileges()
RETURNS trigger
LANGUAGE plpgsql
AS $$
BEGIN
  -- Server-side service operations (migrations, admin jobs, future
  -- telemetry writers running as service_role) keep full control.
  IF current_user IN ('service_role', 'postgres', 'supabase_admin') THEN
    RETURN NEW;
  END IF;

  IF TG_OP = 'INSERT' THEN
    NEW.role := 'student_free';
    NEW.subscription_tier := 'free';
    NEW.subscription_valid_until := NULL;
    NEW.current_streak_days := 0;
    NEW.questions_solved_count := 0;
    NEW.accuracy_percentage := 0;
    NEW.active_session_token := NULL;
  ELSIF TG_OP = 'UPDATE' THEN
    NEW.role := OLD.role;
    NEW.subscription_tier := OLD.subscription_tier;
    NEW.subscription_valid_until := OLD.subscription_valid_until;
    NEW.current_streak_days := OLD.current_streak_days;
    NEW.questions_solved_count := OLD.questions_solved_count;
    NEW.accuracy_percentage := OLD.accuracy_percentage;
    NEW.active_session_token := OLD.active_session_token;
  END IF;

  RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS trg_pin_user_profile_privileges ON public.user_profiles;
CREATE TRIGGER trg_pin_user_profile_privileges
  BEFORE INSERT OR UPDATE ON public.user_profiles
  FOR EACH ROW EXECUTE FUNCTION public.pin_user_profile_privileges();
