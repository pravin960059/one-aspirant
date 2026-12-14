-- 008: Persistent OTP store for serverless (Vercel) deployments
-- Records are service_role only; RLS is enabled with no public policies.
CREATE TABLE IF NOT EXISTS public.otp_store (
  identifier TEXT PRIMARY KEY,
  record JSONB NOT NULL,
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

ALTER TABLE public.otp_store ENABLE ROW LEVEL SECURITY;

GRANT ALL ON public.otp_store TO service_role;
