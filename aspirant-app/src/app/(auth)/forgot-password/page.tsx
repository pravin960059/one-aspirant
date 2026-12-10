'use client';

import React, { useState } from 'react';
import Link from 'next/link';
import { useRouter } from 'next/navigation';
import { Mail, Lock, ArrowRight, CheckCircle2, AlertCircle, Loader2 } from 'lucide-react';
import { BrandLogo } from '@/components/BrandLogo';
import { validateIdentifier, validatePassword, ClientRateLimiter } from '@/lib/validation';

export default function ForgotPasswordPage() {
  const router = useRouter();

  const [email, setEmail] = useState('');
  const [step, setStep] = useState<'request' | 'reset' | 'done'>('request');
  const [otp, setOtp] = useState('123456');
  const [newPassword, setNewPassword] = useState('');
  const [loading, setLoading] = useState(false);
  const [errorMessage, setErrorMessage] = useState('');

  const handleRequestReset = (e: React.FormEvent) => {
    e.preventDefault();
    const lock = ClientRateLimiter.checkRateLimit('pw_reset_req', 3, 10 * 60 * 1000);
    if (lock.isLocked) {
      setErrorMessage(`Too many reset attempts. Please wait ${lock.remainingSeconds}s before trying again.`);
      return;
    }

    const check = validateIdentifier(email);
    if (!check.valid) {
      setErrorMessage(check.error || 'Please enter a valid registered email or mobile number.');
      return;
    }

    setLoading(true);
    setErrorMessage('');
    setTimeout(() => {
      setLoading(false);
      setStep('reset');
    }, 700);
  };

  const handleConfirmReset = (e: React.FormEvent) => {
    e.preventDefault();
    if (otp.trim() !== '123456') {
      setErrorMessage('தவறான OTP குறியீடு. Dev Mode-ல் "123456" உள்ளிடவும்.');
      return;
    }
    const pCheck = validatePassword(newPassword);
    if (!pCheck.valid) {
      setErrorMessage(pCheck.error || 'புதிய கடவுச்சொல் குறைந்தது 8 எழுத்துகள் கொண்டிருக்க வேண்டும்.');
      return;
    }

    setLoading(true);
    setTimeout(() => {
      setLoading(false);
      setStep('done');
      ClientRateLimiter.reset('pw_reset_req');
      setTimeout(() => router.push('/login'), 1500);
    }, 800);
  };

  return (
    <div className="min-h-screen bg-[#f3f6f4] flex flex-col justify-center py-12 px-4 sm:px-6 lg:px-8 font-sans">
      <div className="sm:mx-auto sm:w-full sm:max-w-md text-center">
        <div className="flex justify-center mb-4">
          <BrandLogo size="lg" showTagline />
        </div>

        <h2 className="text-center text-xl font-black text-slate-900 tracking-tight">
          கடவுச்சொல் மீட்டெடுப்பு (Reset Password)
        </h2>
        <p className="mt-1 text-center text-xs text-slate-500">
          Enter your registered email or phone to reset your password
        </p>
      </div>

      <div className="mt-6 sm:mx-auto sm:w-full sm:max-w-md">
        <div className="bg-white py-8 px-6 shadow-xl rounded-2xl border border-slate-200 sm:px-8 space-y-4">
          {errorMessage && (
            <div className="p-3 bg-rose-50 border border-rose-200 rounded-xl text-xs text-rose-800 font-semibold flex items-center gap-2">
              <AlertCircle className="w-4 h-4 text-rose-600 shrink-0" />
              <span>{errorMessage}</span>
            </div>
          )}

          {step === 'request' && (
            <form onSubmit={handleRequestReset} className="space-y-4">
              <div>
                <label className="block text-xs font-bold text-slate-700 mb-1">
                  பதிவுசெய்த மின்னஞ்சல் / மொபைல்
                </label>
                <div className="relative">
                  <Mail className="w-4 h-4 text-slate-400 absolute left-3 top-1/2 -translate-y-1/2" />
                  <input
                    type="text"
                    required
                    value={email}
                    onChange={(e) => setEmail(e.target.value)}
                    placeholder="aspirant@example.com"
                    className="w-full pl-9 pr-3 py-2 border border-slate-300 rounded-xl text-xs focus:outline-none focus:border-emerald-600"
                  />
                </div>
              </div>

              <button
                type="submit"
                disabled={loading}
                className="w-full py-2.5 bg-emerald-700 hover:bg-emerald-800 text-white text-xs font-bold rounded-xl shadow-md flex items-center justify-center gap-2 cursor-pointer"
              >
                {loading ? <Loader2 className="w-4 h-4 animate-spin" /> : <ArrowRight className="w-4 h-4" />}
                <span>OTP மீட்டெடுப்பு குறியீடு பெறுக</span>
              </button>
            </form>
          )}

          {step === 'reset' && (
            <form onSubmit={handleConfirmReset} className="space-y-4">
              <div className="p-3 bg-amber-50 border border-amber-200 rounded-xl text-xs text-amber-900 font-semibold">
                Dev Mode: OTP குறியீடாக <b>123456</b> உள்ளிடவும்.
              </div>

              <div>
                <label className="block text-xs font-bold text-slate-700 mb-1">
                  6-இலக்க OTP குறியீடு
                </label>
                <input
                  type="text"
                  required
                  value={otp}
                  onChange={(e) => setOtp(e.target.value)}
                  className="w-full text-center tracking-widest text-base font-bold py-2 border border-slate-300 rounded-xl focus:outline-none focus:border-emerald-600"
                />
              </div>

              <div>
                <label className="block text-xs font-bold text-slate-700 mb-1">
                  புதிய கடவுச்சொல் (New Password)
                </label>
                <div className="relative">
                  <Lock className="w-4 h-4 text-slate-400 absolute left-3 top-1/2 -translate-y-1/2" />
                  <input
                    type="password"
                    required
                    value={newPassword}
                    onChange={(e) => setNewPassword(e.target.value)}
                    placeholder="Min 6 characters"
                    className="w-full pl-9 pr-3 py-2 border border-slate-300 rounded-xl text-xs focus:outline-none focus:border-emerald-600"
                  />
                </div>
              </div>

              <button
                type="submit"
                disabled={loading}
                className="w-full py-2.5 bg-emerald-600 hover:bg-emerald-700 text-white text-xs font-bold rounded-xl shadow-md flex items-center justify-center gap-2"
              >
                {loading ? <Loader2 className="w-4 h-4 animate-spin" /> : <CheckCircle2 className="w-4 h-4" />}
                <span>கடவுச்சொல்லை மாற்றுக (Save & Login)</span>
              </button>
            </form>
          )}

          {step === 'done' && (
            <div className="text-center py-4 space-y-2">
              <div className="w-12 h-12 bg-emerald-100 text-emerald-700 rounded-full flex items-center justify-center mx-auto">
                <CheckCircle2 className="w-6 h-6 stroke-[3]" />
              </div>
              <h3 className="font-black text-slate-900 text-base">கடவுச்சொல் மாற்றப்பட்டது!</h3>
              <p className="text-xs text-slate-500">Redirecting to login in 1 second...</p>
            </div>
          )}

          <div className="pt-2 text-center text-xs text-slate-500 border-t border-slate-100">
            <Link href="/login" className="font-bold text-emerald-700 hover:underline">
              ← உள்நுழைவுப் பக்கத்திற்குத் திரும்புக (Back to Sign In)
            </Link>
          </div>
        </div>
      </div>
    </div>
  );
}

