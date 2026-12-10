'use client';

import React, { useState, useRef, Suspense } from 'react';
import Link from 'next/link';
import { useRouter, useSearchParams } from 'next/navigation';
import {
  ShieldAlert,
  Mail,
  Lock,
  Phone,
  ArrowRight,
  Sparkles,
  Loader2,
  CheckCircle2,
  AlertCircle,
  Smartphone,
  ShieldCheck
} from 'lucide-react';
import { AuthService } from '@/lib/auth';
import { BrandLogo } from '@/components/BrandLogo';
import { ClientRateLimiter, validateIdentifier } from '@/lib/validation';

function LoginFormContent() {
  const router = useRouter();
  const searchParams = useSearchParams();
  const redirectPath = searchParams.get('redirect') || '/';
  const errorParam = searchParams.get('error');

  const [authMode, setAuthMode] = useState<'otp' | 'password'>('otp');
  const [lang, setLang] = useState<'en' | 'ta'>('en');

  // Form states (Clean, production-ready initial states)
  const [emailOrPhone, setEmailOrPhone] = useState('');
  const [password, setPassword] = useState('');
  const [otpSent, setOtpSent] = useState(false);
  const [otpDigits, setOtpDigits] = useState(['', '', '', '', '', '']);
  const otpInputRefs = useRef<(HTMLInputElement | null)[]>([]);

  const [loading, setLoading] = useState(false);
  const [errorMessage, setErrorMessage] = useState(
    errorParam === 'admin_required' ? 'Admin authentication required to access this console.' : ''
  );
  const [successMessage, setSuccessMessage] = useState('');

  const handlePasswordLogin = async (e: React.FormEvent) => {
    e.preventDefault();
    const lock = ClientRateLimiter.checkRateLimit('login_pass');
    if (lock.isLocked) {
      setErrorMessage(
        lang === 'ta'
          ? `அதிக தவறான முயற்சிகள். பாதுகாப்பு கருதி ${lock.remainingSeconds} வினாடிகள் லாக் செய்யப்பட்டுள்ளது.`
          : `Too many failed attempts. Login locked for security. Please retry in ${lock.remainingSeconds}s.`
      );
      return;
    }

    const check = validateIdentifier(emailOrPhone);
    if (!check.valid) {
      setErrorMessage(check.error || 'Please enter a valid email or mobile number.');
      return;
    }

    setLoading(true);
    setErrorMessage('');
    try {
      await AuthService.loginWithPassword(emailOrPhone, password);
      ClientRateLimiter.reset('login_pass');
      setSuccessMessage(lang === 'ta' ? 'வெற்றிகரமாக உள்நுழைந்துள்ளீர்கள்!' : 'Logged in successfully!');
      setTimeout(() => {
        router.push(redirectPath);
      }, 700);
    } catch (err: any) {
      const fail = ClientRateLimiter.recordFailure('login_pass');
      if (fail.isNowLocked) {
        setErrorMessage(
          lang === 'ta'
            ? 'அதிக தவறான முயற்சிகள். கணக்கு 5 நிமிடங்கள் லாக் செய்யப்பட்டுள்ளது.'
            : 'Too many failed attempts. Login locked for 5 minutes.'
        );
      } else {
        setErrorMessage(
          err.message ||
          (lang === 'ta'
            ? `கடவுச்சொல் தவறானது. மீதமுள்ள முயற்சிகள்: ${fail.remainingAttempts}`
            : `Invalid credentials. Remaining attempts: ${fail.remainingAttempts}`)
        );
      }
    } finally {
      setLoading(false);
    }
  };

  const handleRequestOtp = async (e: React.FormEvent) => {
    e.preventDefault();
    const lock = ClientRateLimiter.checkRateLimit('otp_request', 4, 10 * 60 * 1000);
    if (lock.isLocked) {
      setErrorMessage(
        lang === 'ta'
          ? `அதிக OTP கோரிக்கைகள். தயவுசெய்து ${lock.remainingSeconds} வினாடிகள் கழித்து முயற்சிக்கவும்.`
          : `Too many OTP requests. Please wait ${lock.remainingSeconds}s before requesting a new code.`
      );
      return;
    }

    const check = validateIdentifier(emailOrPhone);
    if (!check.valid) {
      setErrorMessage(check.error || 'Please enter a valid email or 10-digit mobile number.');
      return;
    }

    setLoading(true);
    setErrorMessage('');
    try {
      const res = await AuthService.requestOtp(emailOrPhone);
      setOtpSent(true);
      setSuccessMessage(res.message);
    } catch (err: any) {
      ClientRateLimiter.recordFailure('otp_request', 4, 10 * 60 * 1000);
      setErrorMessage(err.message || 'Could not send OTP.');
    } finally {
      setLoading(false);
    }
  };

  const handleOtpChange = (index: number, value: string) => {
    if (value.length > 1) {
      const pasted = value.replace(/\D/g, '').slice(0, 6).split('');
      const newDigits = [...otpDigits];
      pasted.forEach((d, i) => {
        if (i < 6) newDigits[i] = d;
      });
      setOtpDigits(newDigits);
      const nextIndex = Math.min(pasted.length, 5);
      otpInputRefs.current[nextIndex]?.focus();
      return;
    }

    const digit = value.replace(/\D/g, '');
    const newDigits = [...otpDigits];
    newDigits[index] = digit;
    setOtpDigits(newDigits);

    if (digit && index < 5) {
      otpInputRefs.current[index + 1]?.focus();
    }
  };

  const handleOtpKeyDown = (index: number, e: React.KeyboardEvent<HTMLInputElement>) => {
    if (e.key === 'Backspace' && !otpDigits[index] && index > 0) {
      otpInputRefs.current[index - 1]?.focus();
    }
  };

  const handleVerifyOtp = async (e: React.FormEvent) => {
    e.preventDefault();
    const lock = ClientRateLimiter.checkRateLimit('login_otp');
    if (lock.isLocked) {
      setErrorMessage(
        lang === 'ta'
          ? `அதிக தவறான OTP முயற்சிகள். தயவுசெய்து ${lock.remainingSeconds} வினாடிகள் காத்திருக்கவும்.`
          : `Too many invalid attempts. Locked for ${lock.remainingSeconds}s.`
      );
      return;
    }

    const fullCode = otpDigits.join('').replace(/\D/g, '');
    if (fullCode.length < 6) {
      setErrorMessage('Please enter the full 6-digit verification code.');
      return;
    }
    setLoading(true);
    setErrorMessage('');
    try {
      await AuthService.verifyOtp(emailOrPhone, fullCode);
      ClientRateLimiter.reset('login_otp');
      setSuccessMessage(lang === 'ta' ? 'OTP சரிபார்க்கப்பட்டது!' : 'OTP Verified successfully!');
      setTimeout(() => {
        router.push(redirectPath);
      }, 700);
    } catch (err: any) {
      const fail = ClientRateLimiter.recordFailure('login_otp');
      setErrorMessage(
        err.message ||
        (lang === 'ta'
          ? `தவறான OTP. மீதமுள்ள முயற்சிகள்: ${fail.remainingAttempts}`
          : `Invalid OTP code. Remaining attempts: ${fail.remainingAttempts}`)
      );
    } finally {
      setLoading(false);
    }
  };

  const handleDemoSwitch = (role: 'student_pro' | 'student_free' | 'admin') => {
    setLoading(true);
    AuthService.switchDevRole(role);
    setSuccessMessage(`Switched to ${role === 'admin' ? 'Super Admin' : role === 'student_pro' ? 'Pro Aspirant' : 'Free Student'}`);
    setTimeout(() => {
      router.push(redirectPath);
    }, 600);
  };

  return (
    <div className="min-h-screen bg-[#f3f6f4] flex flex-col justify-center py-12 px-4 sm:px-6 lg:px-8 font-sans">
      <div className="sm:mx-auto sm:w-full sm:max-w-md text-center">
        {/* Brand Header */}
        <div className="flex justify-center mb-4">
          <BrandLogo size="lg" showTagline />
        </div>

        <h2 className="text-xl font-black text-slate-900 tracking-tight">
          {lang === 'ta' ? 'அரசுப் பணி கனவை நோக்கி உள்நுழைக' : 'Sign In to Your Aspirant Account'}
        </h2>
        <p className="mt-1 text-xs text-slate-500">
          {lang === 'ta'
            ? 'ஒரே கணக்கில் ஒரு சாதனத்தில் மட்டுமே பயிற்சி பெற முடியும்'
            : 'Hardware-bound single session protection active.'}
        </p>

        {/* Language Segmented Toggle */}
        <div className="flex justify-center mt-3">
          <div className="bg-slate-200/80 p-0.5 rounded-xl text-xs font-bold flex">
            <button
              onClick={() => setLang('en')}
              className={`px-3 py-1 rounded-lg transition-all ${lang === 'en' ? 'bg-white text-emerald-800 shadow-2xs font-black' : 'text-slate-600'
                }`}
            >
              English (Default)
            </button>
            <button
              onClick={() => setLang('ta')}
              className={`px-3 py-1 rounded-lg transition-all ${lang === 'ta' ? 'bg-white text-emerald-800 shadow-2xs font-black' : 'text-slate-600'
                }`}
            >
              தமிழ்
            </button>
          </div>
        </div>
      </div>

      <div className="mt-6 sm:mx-auto sm:w-full sm:max-w-md">
        <div className="bg-white py-8 px-6 shadow-xl rounded-3xl border border-slate-200 sm:px-8 space-y-5">
          {/* Status Notifications */}
          {errorMessage && (
            <div className="p-3 bg-rose-50 border border-rose-200 rounded-xl text-xs text-rose-800 font-semibold flex items-center gap-2">
              <AlertCircle className="w-4 h-4 text-rose-600 shrink-0" />
              <span>{errorMessage}</span>
            </div>
          )}
          {successMessage && (
            <div className="p-3 bg-emerald-50 border border-emerald-200 rounded-xl text-xs text-emerald-800 font-semibold flex items-center gap-2">
              <CheckCircle2 className="w-4 h-4 text-emerald-600 shrink-0" />
              <span>{successMessage}</span>
            </div>
          )}

          {/* Continue with Google */}
          <button
            type="button"
            id="google-signin-btn"
            disabled={loading}
            onClick={async () => {
              setLoading(true);
              setErrorMessage('');
              try {
                await AuthService.loginWithGoogle(redirectPath);
                if (typeof window !== 'undefined') {
                  localStorage.setItem('aspirant_default_lang', lang);
                }
                setSuccessMessage(lang === 'ta' ? 'Google மூலம் உள்நுழைந்துள்ளீர்கள்!' : 'Signed in with Google!');
                setTimeout(() => {
                  router.push(redirectPath);
                }, 600);
              } catch (err: any) {
                setErrorMessage(err.message || 'Google Sign-In failed.');
              } finally {
                setLoading(false);
              }
            }}
            className="w-full py-2.5 px-4 rounded-xl border border-slate-300 bg-white hover:bg-slate-50 text-slate-800 font-semibold text-xs shadow-2xs flex items-center justify-center gap-2.5 transition-all cursor-pointer"
          >
            <svg className="w-4 h-4 shrink-0" viewBox="0 0 24 24" aria-hidden="true">
              <path fill="#4285F4" d="M23.745 12.27c0-.7-.06-1.4-.19-2.07H12v4.51h6.6c-.29 1.52-1.14 2.82-2.4 3.68v3.05h3.88c2.27-2.09 3.665-5.17 3.665-9.17Z" />
              <path fill="#34A853" d="M12 24c3.24 0 5.95-1.08 7.93-2.91l-3.88-3.05c-1.08.72-2.45 1.16-4.05 1.16-3.12 0-5.77-2.11-6.72-4.96H1.29v3.14C3.26 21.3 7.31 24 12 24Z" />
              <path fill="#FBBC05" d="M5.28 14.24c-.24-.72-.38-1.49-.38-2.24s.14-1.52.38-2.24V6.62H1.29C.47 8.24 0 10.06 0 12s.47 3.76 1.29 5.38l3.99-3.14Z" />
              <path fill="#EA4335" d="M12 4.75c1.77 0 3.35.61 4.6 1.8l3.42-3.42C17.95 1.19 15.24 0 12 0 7.31 0 3.26 2.7 1.29 6.62l3.99 3.14c.95-2.85 3.6-4.96 6.72-4.96Z" />
            </svg>
            <span>{lang === 'ta' ? 'Google மூலம் தொடரவும்' : 'Continue with Google'}</span>
          </button>

          <div className="relative flex items-center justify-center">
            <div className="border-t border-slate-200 w-full" />
            <span className="bg-white px-2.5 text-[10px] font-medium uppercase tracking-wider text-slate-400">
              or
            </span>
            <div className="border-t border-slate-200 w-full" />
          </div>

          {/* Mode Switcher Tabs */}
          <div className="flex border-b border-slate-200 bg-slate-50 p-1 rounded-xl">
            <button
              onClick={() => { setAuthMode('otp'); setOtpSent(false); }}
              className={`flex-1 py-1.5 rounded-lg text-xs font-bold transition-all flex items-center justify-center gap-1.5 ${authMode === 'otp'
                  ? 'bg-white text-emerald-900 shadow-2xs font-black'
                  : 'text-slate-500 hover:text-slate-800'
                }`}
            >
              <Smartphone className="w-3.5 h-3.5 text-emerald-600" />
              <span>1-Tap OTP (Fastest)</span>
            </button>
            <button
              onClick={() => { setAuthMode('password'); setOtpSent(false); }}
              className={`flex-1 py-1.5 rounded-lg text-xs font-bold transition-all flex items-center justify-center gap-1.5 ${authMode === 'password'
                  ? 'bg-white text-emerald-900 shadow-2xs font-black'
                  : 'text-slate-500 hover:text-slate-800'
                }`}
            >
              <Lock className="w-3.5 h-3.5 text-slate-500" />
              <span>Password</span>
            </button>
          </div>

          {/* Tab 1: OTP Login Flow */}
          {authMode === 'otp' ? (
            !otpSent ? (
              <form onSubmit={handleRequestOtp} className="space-y-4">
                <div>
                  <label className="block text-xs font-bold text-slate-700 mb-1">
                    Mobile Number or Registered Email
                  </label>
                  <div className="relative">
                    <Phone className="w-4 h-4 text-slate-400 absolute left-3 top-1/2 -translate-y-1/2" />
                    <input
                      type="text"
                      required
                      value={emailOrPhone}
                      onChange={(e) => setEmailOrPhone(e.target.value)}
                      className="w-full pl-9 pr-3 py-2.5 border border-slate-300 rounded-xl text-xs font-medium focus:outline-hidden focus:border-emerald-600 focus:ring-1 focus:ring-emerald-600"
                      placeholder="e.g. 98401 23456 or aspirant@gmail.com"
                    />
                  </div>
                </div>

                <button
                  type="submit"
                  disabled={loading}
                  className="w-full py-2.5 rounded-xl bg-gradient-to-r from-emerald-600 to-teal-700 hover:from-emerald-700 hover:to-teal-800 text-white font-extrabold text-xs shadow-md shadow-emerald-700/20 flex items-center justify-center gap-2 transition-all cursor-pointer"
                >
                  {loading ? <Loader2 className="w-4 h-4 animate-spin" /> : <Sparkles className="w-4 h-4 text-amber-300" />}
                  <span>Send 6-Digit WhatsApp / SMS OTP</span>
                </button>
              </form>
            ) : (
              <form onSubmit={handleVerifyOtp} className="space-y-4">
                <div className="text-center">
                  <p className="text-xs text-slate-600">
                    Enter the 6-digit code sent to <strong className="text-slate-900">{emailOrPhone}</strong>
                  </p>
                </div>

                <div className="flex justify-center gap-2 py-1">
                  {otpDigits.map((digit, idx) => (
                    <input
                      key={idx}
                      ref={(el) => { otpInputRefs.current[idx] = el; }}
                      type="text"
                      inputMode="numeric"
                      maxLength={1}
                      value={digit}
                      onChange={(e) => handleOtpChange(idx, e.target.value)}
                      onKeyDown={(e) => handleOtpKeyDown(idx, e)}
                      className="w-10 h-12 text-center text-lg font-black bg-slate-50 border border-slate-300 rounded-xl focus:border-emerald-600 focus:ring-2 focus:ring-emerald-500 outline-hidden transition-all text-slate-900 shadow-2xs"
                    />
                  ))}
                </div>

                <button
                  type="submit"
                  disabled={loading}
                  className="w-full py-2.5 rounded-xl bg-emerald-600 hover:bg-emerald-700 text-white font-extrabold text-xs shadow-md shadow-emerald-700/20 flex items-center justify-center gap-2 transition-all cursor-pointer"
                >
                  {loading ? <Loader2 className="w-4 h-4 animate-spin" /> : <ShieldCheck className="w-4 h-4" />}
                  <span>Verify OTP & Enter 1% Circle</span>
                </button>

                <div className="flex justify-between items-center text-[11px] text-slate-500 pt-1">
                  <button
                    type="button"
                    onClick={() => setOtpSent(false)}
                    className="text-emerald-700 font-bold hover:underline"
                  >
                    Change Number
                  </button>
                  <button
                    type="button"
                    onClick={handleRequestOtp}
                    className="text-slate-500 hover:text-slate-900"
                  >
                    Resend Code
                  </button>
                </div>
              </form>
            )
          ) : (
            /* Tab 2: Password Form */
            <form onSubmit={handlePasswordLogin} className="space-y-4">
              <div>
                <label className="block text-xs font-bold text-slate-700 mb-1">
                  Email Address
                </label>
                <div className="relative">
                  <Mail className="w-4 h-4 text-slate-400 absolute left-3 top-1/2 -translate-y-1/2" />
                  <input
                    type="email"
                    required
                    value={emailOrPhone}
                    onChange={(e) => setEmailOrPhone(e.target.value)}
                    className="w-full pl-9 pr-3 py-2.5 border border-slate-300 rounded-xl text-xs font-medium focus:outline-hidden focus:border-emerald-600 focus:ring-1 focus:ring-emerald-600"
                    placeholder="e.g. 9876543210 or yourname@gmail.com"
                  />
                </div>
              </div>

              <div>
                <div className="flex justify-between items-center mb-1">
                  <label className="block text-xs font-bold text-slate-700">
                    Password
                  </label>
                  <Link href="/forgot-password" className="text-[11px] font-bold text-emerald-700 hover:underline">
                    Forgot Password?
                  </Link>
                </div>
                <div className="relative">
                  <Lock className="w-4 h-4 text-slate-400 absolute left-3 top-1/2 -translate-y-1/2" />
                  <input
                    type="password"
                    required
                    value={password}
                    onChange={(e) => setPassword(e.target.value)}
                    className="w-full pl-9 pr-3 py-2.5 border border-slate-300 rounded-xl text-xs font-medium focus:outline-hidden focus:border-emerald-600 focus:ring-1 focus:ring-emerald-600"
                  />
                </div>
              </div>

              <button
                type="submit"
                disabled={loading}
                className="w-full py-2.5 rounded-xl bg-emerald-600 hover:bg-emerald-700 text-white font-extrabold text-xs shadow-md shadow-emerald-700/20 flex items-center justify-center gap-2 transition-all cursor-pointer"
              >
                {loading ? <Loader2 className="w-4 h-4 animate-spin" /> : <ArrowRight className="w-4 h-4" />}
                <span>Sign In with Password</span>
              </button>
            </form>
          )}

          {/* Quick Demo Switcher (Dev only) */}
          {process.env.NODE_ENV !== 'production' && (
            <div className="pt-2 border-t border-slate-100">
              <span className="block text-[10px] font-semibold uppercase tracking-wider text-slate-400 mb-2 text-center">
                1-Click Instant Demo Login:
              </span>
              <div className="grid grid-cols-3 gap-1.5 text-[11px] font-medium">
                <button
                  type="button"
                  onClick={() => handleDemoSwitch('student_free')}
                  className="py-1.5 px-2 bg-slate-100 hover:bg-slate-200 text-slate-700 rounded-lg text-center transition-colors"
                >
                  Free Student
                </button>
                <button
                  type="button"
                  onClick={() => handleDemoSwitch('student_pro')}
                  className="py-1.5 px-2 bg-emerald-100 hover:bg-emerald-200 text-emerald-900 rounded-lg text-center transition-colors font-semibold"
                >
                  Pro Pass
                </button>
                <button
                  type="button"
                  onClick={() => handleDemoSwitch('admin')}
                  className="py-1.5 px-2 bg-rose-100 hover:bg-rose-200 text-rose-900 rounded-lg text-center transition-colors font-semibold"
                >
                  Admin
                </button>
              </div>
            </div>
          )}

          <div className="text-center pt-2">
            <p className="text-xs text-slate-500">
              New to One Percent Aspirants?{' '}
              <Link href="/signup" className="text-emerald-700 font-extrabold hover:underline">
                Join the 1% Circle (Sign Up)
              </Link>
            </p>
          </div>
        </div>
      </div>
    </div>
  );
}

export default function LoginPage() {
  return (
    <Suspense fallback={<div className="min-h-screen bg-[#f3f6f4] flex items-center justify-center font-bold text-slate-400">Loading...</div>}>
      <LoginFormContent />
    </Suspense>
  );
}
