'use client';

import React, { useState, useEffect, useRef } from 'react';
import { Download, Share, PlusSquare, X, Smartphone, Sparkles, Check } from 'lucide-react';

export const InstallPrompt: React.FC = () => {
  const [isInstallable, setIsInstallable] = useState(false);
  const [isIos, setIsIos] = useState(false);
  const [isIosModalOpen, setIsIosModalOpen] = useState(false);
  const [isDismissed, setIsDismissed] = useState(false);
  const [isInstalled, setIsInstalled] = useState(false);
  const deferredPromptRef = useRef<any>(null);

  useEffect(() => {
    // 1. Check if already installed in standalone mode
    if (
      typeof window !== 'undefined' &&
      (window.matchMedia('(display-mode: standalone)').matches || (window.navigator as any).standalone)
    ) {
      setIsInstalled(true);
      return;
    }

    // 2. Check if previously dismissed
    const dismissedTime = localStorage.getItem('pwa_prompt_dismissed_time');
    if (dismissedTime && Date.now() - parseInt(dismissedTime, 10) < 3 * 24 * 60 * 60 * 1000) {
      setIsDismissed(true);
    }

    // 3. Listen for Android / Chrome / Desktop PWA install event
    const handleBeforeInstallPrompt = (e: Event) => {
      e.preventDefault();
      deferredPromptRef.current = e;
      setIsInstallable(true);
    };

    window.addEventListener('beforeinstallprompt', handleBeforeInstallPrompt);

    // 4. Detect iOS Safari
    const ua = window.navigator.userAgent;
    const isIosDevice = /iPad|iPhone|iPod/.test(ua) && !(window as any).MSStream;
    const isSafari = /^((?!chrome|android).)*safari/i.test(ua);
    if (isIosDevice && isSafari) {
      setIsIos(true);
    }

    // 5. Detect when installed successfully
    window.addEventListener('appinstalled', () => {
      setIsInstalled(true);
      setIsInstallable(false);
      deferredPromptRef.current = null;
    });

    return () => {
      window.removeEventListener('beforeinstallprompt', handleBeforeInstallPrompt);
    };
  }, []);

  const handleInstallClick = async () => {
    if (isIos) {
      setIsIosModalOpen(true);
      return;
    }

    if (!deferredPromptRef.current) {
      // Fallback for desktop or non-captured browsers
      alert('To install, open your browser menu (⋮) and select "Add to Home Screen" or "Install App".');
      return;
    }

    const promptEvent = deferredPromptRef.current;
    promptEvent.prompt();
    const { outcome } = await promptEvent.userChoice;
    if (outcome === 'accepted') {
      setIsInstalled(true);
      setIsInstallable(false);
    }
    deferredPromptRef.current = null;
  };

  const handleDismiss = () => {
    setIsDismissed(true);
    localStorage.setItem('pwa_prompt_dismissed_time', Date.now().toString());
  };

  // If already installed or dismissed, do not render banner
  if (isInstalled || isDismissed) {
    return null;
  }

  // Only render if installable or on iOS
  if (!isInstallable && !isIos) {
    return null;
  }

  return (
    <>
      {/* Floating PWA Install Banner */}
      <aside
        aria-label="App Installation"
        className="fixed bottom-4 left-4 z-40 max-w-sm w-[calc(100%-2rem)] sm:w-96 bg-[#071f17] border border-[#1d4d3c] rounded-2xl shadow-2xl p-4 text-white font-sans animate-fadeIn"
      >
        <div className="flex items-start justify-between gap-3">
          <div className="w-10 h-10 rounded-xl bg-amber-400 text-slate-950 flex items-center justify-center shrink-0 font-black shadow-md">
            <Smartphone className="w-5 h-5" />
          </div>

          <div className="flex-1 space-y-1">
            <div className="flex items-center gap-1.5">
              <span className="text-[10px] font-black uppercase px-2 py-0.5 rounded-full bg-emerald-900 text-emerald-300 border border-emerald-700">
                Installable App
              </span>
              <Sparkles className="w-3.5 h-3.5 text-amber-400 fill-amber-400" />
            </div>
            <h4 className="text-xs font-black text-white leading-tight">
              One Percent Aspirant — TNPSC App
            </h4>
            <p className="text-[11px] text-emerald-200/80 leading-snug">
              முழுமையான ஆஃப்லைன் பயிற்சிக்கு உங்கள் மொபைல் திரையில் சேர்க்கவும்.
            </p>
          </div>

          <button
            onClick={handleDismiss}
            className="p-1 rounded-lg text-emerald-300 hover:text-white hover:bg-emerald-900/40 transition-colors"
            title="Dismiss Banner"
          >
            <X className="w-4 h-4" />
          </button>
        </div>

        <div className="mt-3 flex items-center gap-2">
          <button
            onClick={handleInstallClick}
            className="flex-1 py-2 px-3 rounded-xl bg-amber-400 hover:bg-amber-300 text-slate-950 font-black text-xs shadow-md transition-all flex items-center justify-center gap-1.5"
          >
            <Download className="w-3.5 h-3.5 text-slate-950" />
            <span>📲 Install App (நிறுவுக)</span>
          </button>

          <button
            onClick={handleDismiss}
            className="py-2 px-3 rounded-xl border border-[#1d4d3c] text-emerald-300 hover:text-white text-xs font-semibold transition-colors"
          >
            Later
          </button>
        </div>
      </aside>

      {/* iOS Safari 2-Step Share Guide Modal */}
      {isIosModalOpen && (
        <div
          role="dialog"
          aria-modal="true"
          className="fixed inset-0 z-50 bg-slate-950/80 backdrop-blur-xs flex items-center justify-center p-4 animate-fadeIn font-sans"
          onClick={() => setIsIosModalOpen(false)}
        >
          <div
            className="relative max-w-sm w-full bg-[#071f17] border border-[#1d4d3c] rounded-3xl p-6 text-white shadow-2xl space-y-5"
            onClick={(e) => e.stopPropagation()}
          >
            <div className="flex items-center justify-between pb-3 border-b border-[#1d4d3c]">
              <div className="flex items-center gap-2">
                <Smartphone className="w-5 h-5 text-amber-400" />
                <h3 className="font-bold text-sm">Install on iPhone / iPad</h3>
              </div>
              <button
                onClick={() => setIsIosModalOpen(false)}
                className="p-1 rounded-lg text-emerald-300 hover:text-white"
              >
                <X className="w-5 h-5" />
              </button>
            </div>

            <p className="text-xs text-emerald-100">
              Apple iOS Safari-யில் செயலியை முகப்புத் திரையில் சேர்க்க 2 எளிய வழிகள்:
            </p>

            <div className="space-y-3 text-xs">
              {/* Step 1 */}
              <div className="p-3 bg-[#0b2a20] rounded-xl border border-[#1d4d3c] flex items-center gap-3">
                <span className="w-6 h-6 rounded-full bg-amber-400 text-slate-950 font-black flex items-center justify-center text-xs shrink-0">
                  1
                </span>
                <div className="flex-1">
                  <p className="font-bold text-white flex items-center gap-1.5">
                    Tap the Share Button <Share className="w-3.5 h-3.5 text-amber-400" />
                  </p>
                  <p className="text-[11px] text-emerald-300/80">
                    Safari திரையின் கீழே உள்ள பகிர் பட்டனைத் தொடவும்.
                  </p>
                </div>
              </div>

              {/* Step 2 */}
              <div className="p-3 bg-[#0b2a20] rounded-xl border border-[#1d4d3c] flex items-center gap-3">
                <span className="w-6 h-6 rounded-full bg-amber-400 text-slate-950 font-black flex items-center justify-center text-xs shrink-0">
                  2
                </span>
                <div className="flex-1">
                  <p className="font-bold text-white flex items-center gap-1.5">
                    Select "Add to Home Screen" <PlusSquare className="w-3.5 h-3.5 text-emerald-400" />
                  </p>
                  <p className="text-[11px] text-emerald-300/80">
                    பட்டியலில் கீழே உருட்டி "Add to Home Screen" என்பதை அழுத்தவும்.
                  </p>
                </div>
              </div>
            </div>

            <button
              onClick={() => setIsIosModalOpen(false)}
              className="w-full py-2.5 rounded-xl bg-amber-400 hover:bg-amber-300 text-slate-950 font-black text-xs transition-colors"
            >
              புரிந்தது (Got It)
            </button>
          </div>
        </div>
      )}
    </>
  );
};
