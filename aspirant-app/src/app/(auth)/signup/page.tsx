'use client';

import React, { useState } from 'react';
import Link from 'next/link';
import { useRouter } from 'next/navigation';
import {
  User,
  Mail,
  Lock,
  Phone,
  Target,
  Globe,
  MapPin,
  ArrowRight,
  Loader2,
  AlertCircle,
  Sparkles,
  Flame,
  ShieldCheck
} from 'lucide-react';
import { AuthService } from '@/lib/auth';
import { BrandLogo } from '@/components/BrandLogo';
import {
  TN_DISTRICTS,
  validateName,
  validateEmail,
  validatePhone,
  validatePassword,
  validateDistrict,
  ClientRateLimiter
} from '@/lib/validation';

export default function SignupPage() {
  const router = useRouter();

  const [fullName, setFullName] = useState('');
  const [email, setEmail] = useState('');
  const [phone, setPhone] = useState('');
  const [targetExam, setTargetExam] = useState<'Group 4 & VAO' | 'Group 2/2A' | 'Group 1' | 'Technical Services'>('Group 4 & VAO');
  const [dailyGoal, setDailyGoal] = useState<number>(50);
  const [district, setDistrict] = useState('Chennai');
  const [password, setPassword] = useState('');
  const [confirmPassword, setConfirmPassword] = useState('');

  const [loading, setLoading] = useState(false);
  const [errorMessage, setErrorMessage] = useState('');

  const passValidation = validatePassword(password);

  const handleSignup = async (e: React.FormEvent) => {
    e.preventDefault();
    const lock = ClientRateLimiter.checkRateLimit('signup', 5, 10 * 60 * 1000);
    if (lock.isLocked) {
      setErrorMessage(`Too many registration attempts. Please wait ${lock.remainingSeconds}s before trying again.`);
      return;
    }

    const nCheck = validateName(fullName);
    if (!nCheck.valid) {
      setErrorMessage(nCheck.error || 'Please enter a valid full name.');
      return;
    }

    const eCheck = validateEmail(email);
    if (!eCheck.valid) {
      setErrorMessage(eCheck.error || 'Please enter a valid email address.');
      return;
    }

    let formattedPhone = phone;
    if (phone.trim() !== '') {
      const pCheck = validatePhone(phone);
      if (!pCheck.valid) {
        setErrorMessage(pCheck.error || 'Please enter a valid 10-digit Indian mobile number.');
        return;
      }
      formattedPhone = pCheck.formatted;
    }

    const dCheck = validateDistrict(district);
    if (!dCheck.valid) {
      setErrorMessage(dCheck.error || 'Please select a valid district.');
      return;
    }

    if (password !== confirmPassword) {
      setErrorMessage('Passwords do not match. Please verify both fields.');
      return;
    }

    if (!passValidation.valid) {
      setErrorMessage(passValidation.error || 'Password does not meet security requirements.');
      return;
    }

    setLoading(true);
    setErrorMessage('');
    try {
      await AuthService.signup({
        full_name: nCheck.clean,
        email: eCheck.clean,
        phone: formattedPhone,
        target_exam: targetExam as any,
        preferred_language: 'en',
        district: dCheck.clean,
        daily_goal_questions: dailyGoal as 25 | 50 | 100,
        password
      });
      ClientRateLimiter.reset('signup');
      router.push('/onboarding');
    } catch (err: any) {
      ClientRateLimiter.recordFailure('signup', 5, 10 * 60 * 1000);
      setErrorMessage(err.message || 'Registration failed. Please check inputs.');
    } finally {
      setLoading(false);
    }
  };

  return (
    <div className="min-h-screen bg-[#f3f6f4] flex flex-col justify-center py-10 px-4 sm:px-6 lg:px-8 font-sans">
      <div className="sm:mx-auto sm:w-full sm:max-w-md text-center">
        <div className="flex justify-center mb-4">
          <BrandLogo size="lg" showTagline />
        </div>

        <h2 className="text-xl font-black text-slate-900 tracking-tight">
          Join the 1% Circle for TNPSC Mastery
        </h2>
        <p className="mt-1 text-xs text-slate-500">
          Targeted 5-pillar study notes, verified PYQs, and daily spaced repetition.
        </p>
      </div>

      <div className="mt-6 sm:mx-auto sm:w-full sm:max-w-md">
        <div className="bg-white py-8 px-6 shadow-xl rounded-3xl border border-slate-200 sm:px-8 space-y-5">
          {errorMessage && (
            <div className="p-3 bg-rose-50 border border-rose-200 rounded-xl text-xs text-rose-800 font-semibold flex items-center gap-2">
              <AlertCircle className="w-4 h-4 text-rose-600 shrink-0" />
              <span>{errorMessage}</span>
            </div>
          )}

          <form onSubmit={handleSignup} noValidate className="space-y-4">
            <div>
              <label className="block text-xs font-bold text-slate-700 mb-1">
                Full Name (as per TNPSC OTR)
              </label>
              <div className="relative">
                <User className="w-4 h-4 text-slate-400 absolute left-3 top-1/2 -translate-y-1/2" />
                <input
                  type="text"
                  required
                  value={fullName}
                  onChange={(e) => setFullName(e.target.value)}
                  placeholder="e.g. S. Vigneshwaran"
                  className="w-full pl-9 pr-3 py-2.5 border border-slate-300 rounded-xl text-xs font-medium focus:outline-hidden focus:border-emerald-600 focus:ring-1 focus:ring-emerald-600"
                />
              </div>
            </div>

            <div className="grid grid-cols-2 gap-3">
              <div>
                <label className="block text-xs font-bold text-slate-700 mb-1">
                  Email
                </label>
                <div className="relative">
                  <Mail className="w-4 h-4 text-slate-400 absolute left-3 top-1/2 -translate-y-1/2" />
                  <input
                    type="email"
                    required
                    value={email}
                    onChange={(e) => setEmail(e.target.value)}
                    placeholder="aspirant@gmail.com"
                    className="w-full pl-9 pr-3 py-2 border border-slate-300 rounded-xl text-xs font-medium focus:outline-hidden focus:border-emerald-600 focus:ring-1 focus:ring-emerald-600"
                  />
                </div>
              </div>

              <div>
                <label className="block text-xs font-bold text-slate-700 mb-1">
                  Mobile Number
                </label>
                <div className="relative">
                  <Phone className="w-4 h-4 text-slate-400 absolute left-3 top-1/2 -translate-y-1/2" />
                  <input
                    type="tel"
                    required
                    value={phone}
                    onChange={(e) => setPhone(e.target.value)}
                    placeholder="98401 23456"
                    className="w-full pl-9 pr-3 py-2 border border-slate-300 rounded-xl text-xs font-medium focus:outline-hidden focus:border-emerald-600 focus:ring-1 focus:ring-emerald-600"
                  />
                </div>
              </div>
            </div>

            {/* Target Exam Selector Pills */}
            <div>
              <label className="block text-xs font-bold text-slate-700 mb-1.5 flex items-center gap-1.5">
                <Target className="w-3.5 h-3.5 text-emerald-600" />
                <span>Target TNPSC Exam</span>
              </label>
              <div className="grid grid-cols-2 gap-2">
                {(['Group 4 & VAO', 'Group 2/2A', 'Group 1', 'Technical Services'] as const).map((exam) => (
                  <button
                    key={exam}
                    type="button"
                    onClick={() => setTargetExam(exam)}
                    className={`py-2 px-2.5 rounded-xl text-xs font-bold border transition-all text-left ${targetExam === exam
                      ? 'bg-emerald-50 border-emerald-500 text-emerald-900 shadow-2xs font-black'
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
                <span>Daily Practice Goal</span>
              </label>
              <div className="grid grid-cols-3 gap-2">
                {[25, 50, 100].map((goal) => (
                  <button
                    key={goal}
                    type="button"
                    onClick={() => setDailyGoal(goal)}
                    className={`py-1.5 rounded-xl text-xs font-extrabold border transition-all ${dailyGoal === goal
                      ? 'bg-amber-50 border-amber-400 text-amber-900 shadow-2xs'
                      : 'bg-white border-slate-200 text-slate-600'
                      }`}
                  >
                    {goal} Qs/day
                  </button>
                ))}
              </div>
            </div>

            <div>
              <label className="block text-xs font-bold text-slate-700 mb-1">
                District in Tamil Nadu
              </label>
              <div className="relative">
                <MapPin className="w-4 h-4 text-slate-400 absolute left-3 top-1/2 -translate-y-1/2" />
                <select
                  value={district}
                  onChange={(e) => setDistrict(e.target.value)}
                  className="w-full pl-9 pr-3 py-2 border border-slate-300 rounded-xl text-xs font-medium focus:outline-hidden focus:border-emerald-600 focus:ring-1 focus:ring-emerald-600 bg-white"
                >
                  {TN_DISTRICTS.map((d) => (
                    <option key={d} value={d}>{d}</option>
                  ))}
                </select>
              </div>
            </div>

            <div className="grid grid-cols-2 gap-3">
              <div>
                <label className="block text-xs font-bold text-slate-700 mb-1">Password</label>
                <input
                  type="password"
                  required
                  value={password}
                  onChange={(e) => setPassword(e.target.value)}
                  className="w-full px-3 py-2 border border-slate-300 rounded-xl text-xs focus:outline-hidden focus:border-emerald-600 focus:ring-1 focus:ring-emerald-600"
                  placeholder="Min. 8 chars"
                />
              </div>
              <div>
                <label className="block text-xs font-bold text-slate-700 mb-1">Confirm Password</label>
                <input
                  type="password"
                  required
                  value={confirmPassword}
                  onChange={(e) => setConfirmPassword(e.target.value)}
                  className="w-full px-3 py-2 border border-slate-300 rounded-xl text-xs focus:outline-hidden focus:border-emerald-600 focus:ring-1 focus:ring-emerald-600"
                  placeholder="Repeat password"
                />
              </div>
            </div>

            {/* Password Strength Indicator */}
            {password.length > 0 && (
              <div className="p-2.5 rounded-xl bg-slate-50 border border-slate-200 text-[11px] space-y-1">
                <div className="flex items-center justify-between font-bold">
                  <span className="text-slate-500">Password Strength:</span>
                  <span className={`uppercase font-black ${passValidation.strength === 'strong'
                    ? 'text-emerald-700'
                    : passValidation.strength === 'good'
                      ? 'text-blue-700'
                      : passValidation.strength === 'fair'
                        ? 'text-amber-700'
                        : 'text-rose-700'
                    }`}>
                    {passValidation.strength}
                  </span>
                </div>
                <div className="w-full h-1.5 bg-slate-200 rounded-full overflow-hidden flex gap-0.5">
                  <div className={`h-full flex-1 rounded-full ${passValidation.score >= 1 ? (passValidation.score === 1 ? 'bg-rose-500' : 'bg-amber-400') : 'bg-transparent'}`} />
                  <div className={`h-full flex-1 rounded-full ${passValidation.score >= 2 ? 'bg-amber-400' : 'bg-transparent'}`} />
                  <div className={`h-full flex-1 rounded-full ${passValidation.score >= 3 ? 'bg-blue-500' : 'bg-transparent'}`} />
                  <div className={`h-full flex-1 rounded-full ${passValidation.score >= 4 ? 'bg-emerald-600' : 'bg-transparent'}`} />
                </div>
                {passValidation.error && (
                  <p className="text-[10px] text-rose-600 font-semibold">{passValidation.error}</p>
                )}
              </div>
            )}

            {/* Single-Device Security Notice */}
            <div className="p-3 bg-emerald-50/80 border border-emerald-200 rounded-xl text-[11px] text-emerald-900 flex items-start gap-2">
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
              <span>Enroll & Start 5-Pillar Practice</span>
            </button>
          </form>

          <div className="text-center pt-2">
            <p className="text-xs text-slate-500">
              Already have an account?{' '}
              <Link href="/login" className="text-emerald-700 font-extrabold hover:underline">
                Sign In
              </Link>
            </p>
          </div>
        </div>
      </div>
    </div>
  );
}
