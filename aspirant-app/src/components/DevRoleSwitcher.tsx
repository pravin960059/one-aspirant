'use client';

import React, { useState, useEffect } from 'react';
import { Shield, User, Sparkles, UserX, ChevronUp, ChevronDown } from 'lucide-react';
import { AuthService, MOCK_PROFILES } from '@/lib/auth';
import { UserRole } from '@/types';

export const DevRoleSwitcher: React.FC = () => {
  const [mounted, setMounted] = useState(false);
  const [currentRole, setCurrentRole] = useState<UserRole | 'guest'>('student_pro');
  const [isOpen, setIsOpen] = useState(false);

  useEffect(() => {
    setMounted(true);
    const session = AuthService.getClientSession();
    if (!session) {
      setCurrentRole('guest');
    } else {
      setCurrentRole(session.user.role);
    }
  }, []);

  if (!mounted || process.env.NODE_ENV === 'production') return null;

  const handleRoleChange = (role: UserRole | 'guest') => {
    AuthService.switchDevRole(role);
    setCurrentRole(role);
    setIsOpen(false);
    // Reload or refresh to propagate cookie and state across client/server
    if (typeof window !== 'undefined') {
      window.location.reload();
    }
  };

  const roleLabels: Record<UserRole | 'guest', { label: string; sub: string; badge: string; color: string }> = {
    guest: {
      label: 'விருந்தினர் (Guest)',
      sub: 'Logged Out',
      badge: 'Guest',
      color: 'bg-slate-700'
    },
    student_free: {
      label: 'இலவச மாணவர் (Free Student)',
      sub: 'Kavitha S • Group 4',
      badge: 'Free Tier',
      color: 'bg-blue-600'
    },
    student_pro: {
      label: 'புரோ மாணவர் (Pro Student)',
      sub: 'Vetrivel P • Group 2/2A',
      badge: 'Pro Pass Active',
      color: 'bg-amber-500 text-slate-950 font-bold'
    },
    admin: {
      label: 'நிர்வாகி (Admin / Director)',
      sub: 'Dr. Selvanathan IAS • Syllabus Admin',
      badge: 'Admin Access',
      color: 'bg-rose-600'
    }
  };

  return (
    <div className="fixed bottom-4 right-4 z-30 font-sans hidden sm:block">
      <div className="relative">
        {/* Toggle Floating Pill */}
        <button
          onClick={() => setIsOpen(!isOpen)}
          className="flex items-center gap-2 px-3 py-2 bg-slate-900/90 text-white rounded-full shadow-2xl border border-slate-700 backdrop-blur-md text-xs font-bold hover:bg-slate-800 transition-all hover:scale-105"
          title="Developer RBAC Role Switcher"
        >
          <div className="w-2 h-2 rounded-full bg-emerald-400 animate-pulse" />
          <span className="text-slate-300">Dev RBAC:</span>
          <span className={`px-2 py-0.5 rounded-full text-[10px] ${roleLabels[currentRole].color}`}>
            {roleLabels[currentRole].badge}
          </span>
          {isOpen ? <ChevronDown className="w-3.5 h-3.5 text-slate-400" /> : <ChevronUp className="w-3.5 h-3.5 text-slate-400" />}
        </button>

        {/* Dropdown Options */}
        {isOpen && (
          <div className="absolute bottom-12 right-0 w-72 bg-white rounded-2xl shadow-2xl border border-slate-200 p-2 space-y-1 text-xs animate-fadeIn">
            <div className="p-2 border-b border-slate-100 mb-1">
              <span className="font-extrabold uppercase tracking-wider text-[10px] text-slate-400">
                1-Click RBAC Role Switcher (Dev Mode)
              </span>
              <p className="text-[11px] text-slate-500 mt-0.5">
                Instantly simulate any candidate tier or admin view without logging out.
              </p>
            </div>

            {(['guest', 'student_free', 'student_pro', 'admin'] as const).map((r) => {
              const isSelected = currentRole === r;
              const meta = roleLabels[r];
              return (
                <button
                  key={r}
                  onClick={() => handleRoleChange(r)}
                  className={`w-full text-left p-2.5 rounded-xl transition-all flex items-start gap-2.5 ${
                    isSelected
                      ? 'bg-emerald-50 text-emerald-950 font-bold border border-emerald-300'
                      : 'hover:bg-slate-50 text-slate-700'
                  }`}
                >
                  <div className="mt-0.5 shrink-0">
                    {r === 'admin' && <Shield className="w-4 h-4 text-rose-600" />}
                    {r === 'student_pro' && <Sparkles className="w-4 h-4 text-amber-500 fill-amber-400" />}
                    {r === 'student_free' && <User className="w-4 h-4 text-blue-600" />}
                    {r === 'guest' && <UserX className="w-4 h-4 text-slate-500" />}
                  </div>
                  <div className="flex-1 min-w-0">
                    <p className="font-bold text-slate-900 leading-tight">{meta.label}</p>
                    <p className="text-[10px] text-slate-500 truncate">{meta.sub}</p>
                  </div>
                  {isSelected && (
                    <span className="text-emerald-700 font-extrabold text-xs">✓</span>
                  )}
                </button>
              );
            })}
          </div>
        )}
      </div>
    </div>
  );
};

