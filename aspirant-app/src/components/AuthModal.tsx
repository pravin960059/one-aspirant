'use client';

import React, { useState, useRef, useEffect } from 'react';
import {
  X,
  Mail,
  Lock,
  Phone,
  Sparkles,
  ArrowRight,
  ShieldCheck,
  CheckCircle2,
  AlertCircle,
  Loader2,
  User,
  Target,
  Flame,
  Smartphone
} from 'lucide-react';
import { AuthService } from '@/lib/auth';
import { BrandLogo } from './BrandLogo';
import {
  validateName,
  validateEmail,
  validatePhone,
  validateIdentifier,
  validatePassword,
  ClientRateLimiter
} from '@/lib/validation';

interface AuthModalProps {
  isOpen: boolean;
  onClose: () => void;
  initialTab?: 'signin' | 'signup';
  onSuccess?: () => void;
}

export const AuthModal: React.FC<AuthModalProps> = ({
  isOpen,
  onClose,
  initialTab = 'signin',
  onSuccess
}) => {
  const [activeTab, setActiveTab] = useState<'signin' | 'signup'>(initialTab);
  const [authMethod, setAuthMethod] = useState<'otp' | 'password'>('otp');
  const [preferredLang, setPreferredLang] = useState<'en' | 'ta'>('en');

  const persistPreferredLang = (langChoice: 'en' | 'ta') => {
    if (typeof window !== 'undefined') {
      localStorage.setItem('aspirant_default_lang', langChoice);
    }
    try {
      const sess = AuthService.getClientSession();
      if (sess?.user) {
        sess.user.preferred_language = langChoice;
        AuthService.setClientSession(sess);
      }
    } catch {
      // ignore
    }
  };

  // Sign In States
  const [emailOrPhone, setEmailOrPhone] = useState('');
  const [password, setPassword] = useState('');
  const [otpSent, setOtpSent] = useState(false);

  useEffect(() => {
    if (!isOpen) return;
    const handleKeyDown = (e: KeyboardEvent) => {
      if (e.key === 'Escape') onClose();
    };
    window.addEventListener('keydown', handleKeyDown);
    return () => window.removeEventListener('keydown', handleKeyDown);
  }, [isOpen, onClose]);
  const [otpDigits, setOtpDigits] = useState(['', '', '', '', '', '']);
  const otpInputRefs = useRef<(HTMLInputElement | null)[]>([]);

  // Sign Up States
  const [fullName, setFullName] = useState('');
  const [signupEmail, setSignupEmail] = useState('');
  const [signupPhone, setSignupPhone] = useState('');
  const [signupPassword, setSignupPassword] = useState('');
  const [targetExam, setTargetExam] = useState<'Group 1' | 'Group 2/2A' | 'Group 4 & VAO' | 'Technical Services'>('Group 4 & VAO');
  const [dailyGoal, setDailyGoal] = useState<number>(50);

  // Status & Telemetry
  const [loading, setLoading] = useState(false);
  const [errorMessage, setErrorMessage] = useState('');
  const [successMessage, setSuccessMessage] = useState('');

  useEffect(() => {
    setActiveTab(initialTab);
    setErrorMessage('');
    setSuccessMessage('');
  }, [initialTab, isOpen]);

  if (!isOpen) return null;

  // Handle 6-Digit Auto-Advancing OTP inputs
  const handleOtpChange = (index: number, value: string) => {
    if (value.length > 1) {
      // Pasted full OTP code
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

  const handleRequestOtp = async (e: React.FormEvent) => {
    e.preventDefault();
    const lock = ClientRateLimiter.checkRateLimit('modal_otp_req', 4, 10 * 60 * 1000);
    if (lock.isLocked) {
      setErrorMessage(`Too many OTP requests. Please wait ${lock.remainingSeconds}s before requesting again.`);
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
      setSuccessMessage(res.message || '6-digit OTP sent successfully to your number/email.');
      // Pre-fill demo OTP code
      setOtpDigits(['1', '2', '3', '4', '5', '6']);
    } catch (err: any) {
      ClientRateLimiter.recordFailure('modal_otp_req', 4, 10 * 60 * 1000);
      setErrorMessage(err.message || 'Could not send verification OTP. Try password login.');
    } finally {
      setLoading(false);
    }
  };

  const handleVerifyOtp = async (e: React.FormEvent) => {
    e.preventDefault();
    const lock = ClientRateLimiter.checkRateLimit('modal_otp_verify');
    if (lock.isLocked) {
      setErrorMessage(`Too many invalid attempts. Locked for ${lock.remainingSeconds}s.`);
      return;
    }

    const fullOtp = otpDigits.join('').replace(/\D/g, '');
    if (fullOtp.length < 6) {
      setErrorMessage('Please enter the full 6-digit OTP code.');
      return;
    }
    setLoading(true);
    setErrorMessage('');
    try {
      await AuthService.verifyOtp(emailOrPhone, fullOtp);
      ClientRateLimiter.reset('modal_otp_verify');
      setSuccessMessage('Verified successfully! Welcoming you to the 1% Circle...');
      setTimeout(() => {
        onSuccess ? onSuccess() : window.location.reload();
      }, 700);
    } catch (err: any) {
      const fail = ClientRateLimiter.recordFailure('modal_otp_verify');
      setErrorMessage(
        err.message || `Invalid OTP code. Remaining attempts: ${fail.remainingAttempts}`
      );
    } finally {
      setLoading(false);
    }
  };

  const handlePasswordSignIn = async (e: React.FormEvent) => {
    e.preventDefault();
    const lock = ClientRateLimiter.checkRateLimit('modal_pass_login');
    if (lock.isLocked) {
      setErrorMessage(`Too many login attempts. Locked for security. Retry in ${lock.remainingSeconds}s.`);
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
      ClientRateLimiter.reset('modal_pass_login');
      setSuccessMessage('Logged in successfully!');
      setTimeout(() => {
        onSuccess ? onSuccess() : window.location.reload();
      }, 600);
    } catch (err: any) {
      const fail = ClientRateLimiter.recordFailure('modal_pass_login');
      setErrorMessage(
        err.message || `Invalid credentials. Remaining attempts: ${fail.remainingAttempts}`
      );
    } finally {
      setLoading(false);
    }
  };

  const handleSignup = async (e: React.FormEvent) => {
    e.preventDefault();
    const lock = ClientRateLimiter.checkRateLimit('modal_signup', 5, 10 * 60 * 1000);
    if (lock.isLocked) {
      setErrorMessage(`Too many registration attempts. Please wait ${lock.remainingSeconds}s.`);
      return;
    }

    const nCheck = validateName(fullName);
    if (!nCheck.valid) {
      setErrorMessage(nCheck.error || 'Please enter your valid full name.');
      return;
    }

    const eCheck = validateEmail(signupEmail);
    if (!eCheck.valid) {
      setErrorMessage(eCheck.error || 'Please enter a valid email address.');
      return;
    }

    let cleanPhone = signupPhone;
    if (signupPhone && signupPhone.trim() !== '') {
      const pCheck = validatePhone(signupPhone);
      if (!pCheck.valid) {
        setErrorMessage(pCheck.error || 'Please enter a valid 10-digit Indian mobile number.');
        return;
      }
      cleanPhone = pCheck.formatted;
    }

    const passCheck = validatePassword(signupPassword);
    if (!passCheck.valid) {
      setErrorMessage(passCheck.error || 'Password must be at least 8 characters long.');
      return;
    }

    setLoading(true);
    setErrorMessage('');
    try {
      await AuthService.signup({
        full_name: nCheck.clean,
        email: eCheck.clean,
        phone: cleanPhone,
        target_exam: targetExam as any,
        preferred_language: 'en',
        district: 'Chennai',
        password: signupPassword
      });
      ClientRateLimiter.reset('modal_signup');
      setSuccessMessage('Account registered! Welcome to One Percent Aspirants.');
      setTimeout(() => {
        onSuccess ? onSuccess() : window.location.reload();
      }, 700);
    } catch (err: any) {
      ClientRateLimiter.recordFailure('modal_signup', 5, 10 * 60 * 1000);
      setErrorMessage(err.message || 'Registration failed. Please check your inputs.');
    } finally {
      setLoading(false);
    }
  };

  const handleDemoLogin = (role: 'student_pro' | 'student_free' | 'admin') => {
    setLoading(true);
    AuthService.switchDevRole(role);
    setSuccessMessage(`Switched to ${role === 'admin' ? 'Super Admin' : role === 'student_pro' ? 'Pro Aspirant' : 'Free Student'}`);
    setTimeout(() => {
      onSuccess ? onSuccess() : window.location.reload();
    }, 500);
  };

  return (
    <div
      role="dialog"
      aria-modal="true"
      className="fixed inset-0 z-50 flex items-center justify-center p-4 bg-slate-950/75 backdrop-blur-xs font-sans animate-fadeIn"
    >
      <div className="relative w-full max-w-md bg-white rounded-3xl shadow-2xl border border-slate-200 overflow-hidden flex flex-col">
        {/* Header */}
        <div className="bg-[#ecfdf5] px-6 py-5 text-slate-900 flex items-center justify-between border-b border-emerald-200">
          <BrandLogo size="md" showTagline variant="light" clickable={false} />
          <button
            id="close-auth-modal"
            aria-label="Close Authentication Modal"
            onClick={onClose}
            className="w-8 h-8 rounded-full bg-emerald-100 hover:bg-emerald-200 text-emerald-900 flex items-center justify-center transition-colors cursor-pointer"
          >
            <X className="w-4 h-4" />
          </button>
        </div>

        {/* Tab Switcher: Sign In vs Join 1% */}
        <div className="flex border-b border-slate-200 bg-slate-50/80 text-xs font-bold">
          <button
            onClick={() => { setActiveTab('signin'); setErrorMessage(''); }}
            className={`flex-1 py-3 text-center transition-colors ${
              activeTab === 'signin'
                ? 'bg-white text-emerald-800 border-b-2 border-emerald-600 font-extrabold'
                : 'text-slate-500 hover:text-slate-900'
            }`}
          >
            Sign In to Aspirant Account
          </button>
          <button
            onClick={() => { setActiveTab('signup'); setErrorMessage(''); }}
            className={`flex-1 py-3 text-center transition-colors flex items-center justify-center gap-1.5 ${
              activeTab === 'signup'
                ? 'bg-white text-emerald-800 border-b-2 border-emerald-600 font-extrabold'
                : 'text-slate-500 hover:text-slate-900'
            }`}
          >
            <Sparkles className="w-3.5 h-3.5 text-amber-500" />
            <span>Join the 1% Circle</span>
          </button>
        </div>

        {/* Modal Body */}
        <div className="p-6 space-y-4 max-h-[75vh] overflow-y-auto">
          {/* Alerts */}
          {errorMessage && (
            <div className="p-3 bg-rose-50 border border-rose-200 rounded-xl flex items-center gap-2.5 text-xs text-rose-800 font-semibold animate-fadeIn">
              <AlertCircle className="w-4 h-4 text-rose-600 shrink-0" />
              <span>{errorMessage}</span>
            </div>
          )}
          {successMessage && (
            <div className="p-3 bg-emerald-50 border border-emerald-200 rounded-xl flex items-center gap-2.5 text-xs text-emerald-800 font-semibold animate-fadeIn">
              <CheckCircle2 className="w-4 h-4 text-emerald-600 shrink-0" />
              <span>{successMessage}</span>
            </div>
          )}

          {activeTab === 'signin' ? (
            /* =============================================================== */
            /* TAB 1: SIGN IN (Google + OTP or Password) */
            /* =============================================================== */
            <div className="space-y-4">
              {/* Continue with Google */}
              <button
                type="button"
                id="google-signin-modal-btn"
                disabled={loading}
                onClick={async () => {
                  setLoading(true);
                  setErrorMessage('');
                  try {
                    await AuthService.loginWithGoogle('/');
                    persistPreferredLang(preferredLang);
                    setSuccessMessage('Signed in with Google!');
                    setTimeout(() => {
                      if (onSuccess) onSuccess();
                      onClose();
                    }, 500);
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
                <span>Continue with Google</span>
              </button>

              <div className="relative flex items-center justify-center">
                <div className="border-t border-slate-200 w-full" />
                <span className="bg-white px-2.5 text-[10px] font-medium uppercase tracking-wider text-slate-400">
                  or
                </span>
                <div className="border-t border-slate-200 w-full" />
              </div>

              {/* Preferred Default Language Selector */}
              <div className="flex items-center justify-between gap-2 px-3 py-2 rounded-xl bg-slate-50 border border-slate-200 text-xs">
                <span className="font-medium text-slate-600">Default Language:</span>
                <div className="flex items-center gap-1 bg-white p-0.5 rounded-lg border border-slate-200">
                  <button
                    type="button"
                    onClick={() => {
                      setPreferredLang('en');
                      persistPreferredLang('en');
                    }}
                    className={`px-2.5 py-1 rounded-md text-[11px] font-medium transition-colors cursor-pointer ${
                      preferredLang === 'en' ? 'bg-[#005d42] text-white' : 'text-slate-600 hover:bg-slate-100'
                    }`}
                  >
                    English
                  </button>
                  <button
                    type="button"
                    onClick={() => {
                      setPreferredLang('ta');
                      persistPreferredLang('ta');
                    }}
                    className={`px-2.5 py-1 rounded-md text-[11px] font-medium transition-colors cursor-pointer ${
                      preferredLang === 'ta' ? 'bg-[#005d42] text-white' : 'text-slate-600 hover:bg-slate-100'
                    }`}
                  >
                    தமிழ்
                  </button>
                </div>
              </div>

              {/* Method Toggle: 1-Tap OTP vs Password */}
              <div className="flex items-center gap-1.5 p-1 bg-slate-100 rounded-xl text-xs font-bold text-slate-600">
                <button
                  type="button"
                  onClick={() => setAuthMethod('otp')}
                  className={`flex-1 py-1.5 rounded-lg flex items-center justify-center gap-1.5 transition-all ${
                    authMethod === 'otp'
                      ? 'bg-white text-emerald-800 shadow-2xs font-extrabold'
                      : 'hover:text-slate-900'
                  }`}
                >
                  <Smartphone className="w-3.5 h-3.5 text-emerald-600" />
                  <span>1-Tap OTP (Fastest)</span>
                </button>
                <button
                  type="button"
                  onClick={() => setAuthMethod('password')}
                  className={`flex-1 py-1.5 rounded-lg flex items-center justify-center gap-1.5 transition-all ${
                    authMethod === 'password'
                      ? 'bg-white text-emerald-800 shadow-2xs font-extrabold'
                      : 'hover:text-slate-900'
                  }`}
                >
                  <Lock className="w-3.5 h-3.5 text-slate-600" />
                  <span>Password</span>
                </button>
              </div>

              {authMethod === 'otp' ? (
                !otpSent ? (
                  <form onSubmit={handleRequestOtp} className="space-y-3">
                    <div>
                      <label className="block text-xs font-bold text-slate-700 mb-1">
                        Mobile Number or Registered Email
                      </label>
                      <div className="relative">
                        <div className="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none text-slate-400">
                          <Phone className="w-4 h-4" />
                        </div>
                        <input
                          type="text"
                          required
                          value={emailOrPhone}
                          onChange={(e) => setEmailOrPhone(e.target.value)}
                          placeholder="e.g. 98401 23456 or aspirant@gmail.com"
                          className="w-full pl-9 pr-3 py-2.5 rounded-xl border border-slate-200 text-xs font-medium focus:ring-2 focus:ring-emerald-500 focus:border-emerald-500 transition-all outline-hidden"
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
                  <form onSubmit={handleVerifyOtp} className="space-y-3">
                    <div className="text-center">
                      <p className="text-xs text-slate-600">
                        Enter 6-digit code sent to <strong className="text-slate-900">{emailOrPhone}</strong>
                      </p>
                    </div>

                    {/* 6-Digit Auto-Advancing OTP Inputs */}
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
                /* Password Form */
                <form onSubmit={handlePasswordSignIn} className="space-y-3">
                  <div>
                    <label className="block text-xs font-bold text-slate-700 mb-1">
                      Email or Mobile
                    </label>
                    <div className="relative">
                      <div className="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none text-slate-400">
                        <Mail className="w-4 h-4" />
                      </div>
                      <input
                        type="text"
                        required
                        value={emailOrPhone}
                        onChange={(e) => setEmailOrPhone(e.target.value)}
                        placeholder="e.g. 9876543210 or yourname@gmail.com"
                        className="w-full pl-9 pr-3 py-2.5 rounded-xl border border-slate-200 text-xs font-medium focus:ring-2 focus:ring-emerald-500 focus:border-emerald-500 outline-hidden"
                      />
                    </div>
                  </div>

                  <div>
                    <label className="block text-xs font-bold text-slate-700 mb-1">
                      Password
                    </label>
                    <div className="relative">
                      <div className="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none text-slate-400">
                        <Lock className="w-4 h-4" />
                      </div>
                      <input
                        type="password"
                        required
                        value={password}
                        onChange={(e) => setPassword(e.target.value)}
                        placeholder="••••••••"
                        className="w-full pl-9 pr-3 py-2.5 rounded-xl border border-slate-200 text-xs font-medium focus:ring-2 focus:ring-emerald-500 focus:border-emerald-500 outline-hidden"
                      />
                    </div>
                  </div>

                  <button
                    type="submit"
                    disabled={loading}
                    className="w-full py-2.5 rounded-xl bg-emerald-600 hover:bg-emerald-700 text-white font-extrabold text-xs shadow-md shadow-emerald-700/20 flex items-center justify-center gap-2 transition-all cursor-pointer"
                  >
                    {loading ? <Loader2 className="w-4 h-4 animate-spin" /> : <ArrowRight className="w-4 h-4" />}
                    <span>Sign In</span>
                  </button>
                </form>
              )}

              {/* Quick 1-Click Demo Accounts (Dev only) */}
              {process.env.NODE_ENV !== 'production' && (
                <div className="pt-2 border-t border-slate-100">
                <span className="block text-[10px] font-black uppercase tracking-wider text-slate-400 mb-2">
                  1-Click Instant Demo Login:
                </span>
                <div className="grid grid-cols-3 gap-1.5 text-[11px] font-bold">
                  <button
                    type="button"
                    onClick={() => handleDemoLogin('student_free')}
                    className="py-1.5 px-2 bg-slate-100 hover:bg-slate-200 text-slate-700 rounded-lg text-center transition-colors"
                  >
                    Free Student
                  </button>
                  <button
                    type="button"
                    onClick={() => handleDemoLogin('student_pro')}
                    className="py-1.5 px-2 bg-amber-100 hover:bg-amber-200 text-amber-900 rounded-lg text-center transition-colors font-extrabold"
                  >
                    Pro Aspirant 🔥
                  </button>
                  <button
                    type="button"
                    onClick={() => handleDemoLogin('admin')}
                    className="py-1.5 px-2 bg-rose-100 hover:bg-rose-200 text-rose-900 rounded-lg text-center transition-colors"
                  >
                    Super Admin ⚡
                  </button>
                </div>
              </div>
              )}
            </div>
          ) : (
            /* =============================================================== */
            /* TAB 2: JOIN THE 1% CIRCLE (SIGN UP) */
            /* =============================================================== */
            <form onSubmit={handleSignup} className="space-y-3">
              <div>
                <label className="block text-xs font-bold text-slate-700 mb-1">
                  Full Name (as per TNPSC Hall Ticket)
                </label>
                <div className="relative">
                  <div className="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none text-slate-400">
                    <User className="w-4 h-4" />
                  </div>
                  <input
                    type="text"
                    required
                    value={fullName}
                    onChange={(e) => setFullName(e.target.value)}
                    placeholder="e.g. S. Vigneshwaran"
                    className="w-full pl-9 pr-3 py-2 rounded-xl border border-slate-200 text-xs font-medium focus:ring-2 focus:ring-emerald-500 focus:border-emerald-500 outline-hidden"
                  />
                </div>
              </div>

              <div className="grid grid-cols-2 gap-2">
                <div>
                  <label className="block text-xs font-bold text-slate-700 mb-1">Email</label>
                  <input
                    type="email"
                    required
                    value={signupEmail}
                    onChange={(e) => setSignupEmail(e.target.value)}
                    placeholder="vignesh@gmail.com"
                    className="w-full px-3 py-2 rounded-xl border border-slate-200 text-xs font-medium focus:ring-2 focus:ring-emerald-500 focus:border-emerald-500 outline-hidden"
                  />
                </div>
                <div>
                  <label className="block text-xs font-bold text-slate-700 mb-1">Mobile</label>
                  <input
                    type="tel"
                    required
                    value={signupPhone}
                    onChange={(e) => setSignupPhone(e.target.value)}
                    placeholder="98401 23456"
                    className="w-full px-3 py-2 rounded-xl border border-slate-200 text-xs font-medium focus:ring-2 focus:ring-emerald-500 focus:border-emerald-500 outline-hidden"
                  />
                </div>
              </div>

              {/* Target Exam Selector Pills */}
              <div>
                <label className="block text-xs font-bold text-slate-700 mb-1.5 flex items-center gap-1.5">
                  <Target className="w-3.5 h-3.5 text-emerald-600" />
                  <span>Target TNPSC Exam</span>
                </label>
                <div className="grid grid-cols-2 gap-1.5">
                  {(['Group 4 & VAO', 'Group 2/2A', 'Group 1', 'Technical Services'] as const).map((exam) => (
                    <button
                      key={exam}
                      type="button"
                      onClick={() => setTargetExam(exam)}
                      className={`py-1.5 px-2 rounded-lg text-xs font-bold border transition-all text-left ${
                        targetExam === exam
                          ? 'bg-emerald-50 border-emerald-500 text-emerald-900 shadow-2xs font-extrabold'
                          : 'bg-white border-slate-200 text-slate-600 hover:border-slate-300'
                      }`}
                    >
                      {exam}
                    </button>
                  ))}
                </div>
              </div>

              {/* Daily Question Goal */}
              <div>
                <label className="block text-xs font-bold text-slate-700 mb-1 flex items-center gap-1.5">
                  <Flame className="w-3.5 h-3.5 text-amber-500" />
                  <span>Daily Question Goal</span>
                </label>
                <div className="grid grid-cols-3 gap-2">
                  {[25, 50, 100].map((goal) => (
                    <button
                      key={goal}
                      type="button"
                      onClick={() => setDailyGoal(goal)}
                      className={`py-1.5 rounded-lg text-xs font-extrabold border transition-all ${
                        dailyGoal === goal
                          ? 'bg-amber-50 border-amber-400 text-amber-900'
                          : 'bg-white border-slate-200 text-slate-600'
                      }`}
                    >
                      {goal} Qs/day
                    </button>
                  ))}
                </div>
              </div>

              <div>
                <label className="block text-xs font-bold text-slate-700 mb-1">Password</label>
                <input
                  type="password"
                  required
                  value={signupPassword}
                  onChange={(e) => setSignupPassword(e.target.value)}
                  placeholder="At least 6 characters"
                  className="w-full px-3 py-2 rounded-xl border border-slate-200 text-xs font-medium focus:ring-2 focus:ring-emerald-500 focus:border-emerald-500 outline-hidden"
                />
              </div>

              {/* Single-Device Security Notice */}
              <div className="p-3 bg-emerald-50/70 border border-emerald-200 rounded-xl text-[11px] text-emerald-900 flex items-start gap-2">
                <ShieldCheck className="w-4 h-4 text-emerald-700 shrink-0 mt-0.5" />
                <p>
                  <strong>Single-Device Security:</strong> Your 1% Circle account is hardware-bound to one browser session to prevent unauthorized credential sharing.
                </p>
              </div>

              <button
                type="submit"
                disabled={loading}
                className="w-full py-2.5 rounded-xl bg-gradient-to-r from-emerald-600 to-teal-700 hover:from-emerald-700 hover:to-teal-800 text-white font-extrabold text-xs shadow-md shadow-emerald-700/20 flex items-center justify-center gap-2 transition-all cursor-pointer"
              >
                {loading ? <Loader2 className="w-4 h-4 animate-spin" /> : <Sparkles className="w-4 h-4 text-amber-300" />}
                <span>Enroll in 1% Circle</span>
              </button>
            </form>
          )}
        </div>
      </div>
    </div>
  );
};
