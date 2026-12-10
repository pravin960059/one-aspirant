'use client';

import React, { useState, useEffect } from 'react';
import { X, Sparkles, Check, QrCode, ShieldCheck, Zap, ArrowRight, Loader2, Smartphone } from 'lucide-react';

interface ProPassModalProps {
  isOpen: boolean;
  onClose: () => void;
  onUnlockDemoPro: () => void;
  isUnlocked: boolean;
}

export const ProPassModal: React.FC<ProPassModalProps> = ({
  isOpen,
  onClose,
  onUnlockDemoPro,
  isUnlocked
}) => {
  const [paymentStep, setPaymentStep] = useState<'plan' | 'upi_intent' | 'success'>('plan');
  const [selectedUpiApp, setSelectedUpiApp] = useState<'gpay' | 'phonepe' | 'paytm' | 'qr'>('gpay');
  const [isProcessing, setIsProcessing] = useState<boolean>(false);

  const resetAndClose = () => {
    setPaymentStep('plan');
    setIsProcessing(false);
    onClose();
  };

  useEffect(() => {
    if (!isOpen) return;
    const handleKeyDown = (e: KeyboardEvent) => {
      if (e.key === 'Escape') resetAndClose();
    };
    window.addEventListener('keydown', handleKeyDown);
    return () => window.removeEventListener('keydown', handleKeyDown);
  }, [isOpen]);

  if (!isOpen) return null;

  const handleSimulatePayment = () => {
    setIsProcessing(true);
    setTimeout(() => {
      setIsProcessing(false);
      setPaymentStep('success');
      onUnlockDemoPro();
    }, 2200);
  };

  return (
    <div
      role="dialog"
      aria-modal="true"
      className="fixed inset-0 z-50 bg-slate-950/80 backdrop-blur-xs flex items-center justify-center p-4 animate-fadeIn"
      onClick={resetAndClose}
    >
      <div
        className="relative max-w-lg w-full bg-white rounded-2xl shadow-2xl border border-slate-200 overflow-hidden"
        onClick={(e) => e.stopPropagation()}
      >
        {/* Modal Banner */}
        <div className="bg-gradient-to-br from-[#ecfdf5] via-emerald-50/70 to-white text-slate-900 p-6 relative border-b border-emerald-200">
          <button
            id="close-pro-pass-modal"
            aria-label="Close Pro Pass Modal"
            onClick={resetAndClose}
            className="absolute top-4 right-4 text-emerald-800 hover:text-emerald-950 p-1 rounded-full hover:bg-emerald-100 transition-colors cursor-pointer"
          >
            <X className="w-5 h-5" />
          </button>
          <div className="flex items-center gap-2 mb-1">
            <span className="bg-emerald-600 text-white text-[11px] font-black uppercase px-2.5 py-0.5 rounded-full tracking-wider flex items-center gap-1 shadow-2xs">
              <Sparkles className="w-3 h-3 fill-current" />
              Aspirant Pro Pass
            </span>
          </div>
          <h3 className="text-xl font-bold tracking-tight mt-2 text-slate-900">
            {paymentStep === 'success'
              ? '🎉 புரோ பாஸ் வெற்றிகரமாக செயல்படுத்தப்பட்டது!'
              : 'முழுமையான TNPSC வினா வங்கியைத் திறக்க'}
          </h3>
          <p className="text-xs text-slate-600 mt-1">
            {paymentStep === 'success'
              ? 'All question tiers and mistake telemetry are now fully unlocked.'
              : 'Unlock PYQs, Samacheer Book-Backs & AI Trap Explanations'}
          </p>
        </div>

        {/* Modal Content */}
        <div className="p-6 space-y-5">
          {paymentStep === 'plan' && (
            <>
              {/* Pricing Cards */}
              <div className="p-4 rounded-xl border-2 border-emerald-500 bg-emerald-50/50 flex items-center justify-between">
                <div>
                  <div className="flex items-center gap-2">
                    <span className="font-black text-slate-900 text-base">Monthly Pro Pass</span>
                    <span className="text-[10px] bg-emerald-600 text-white font-bold px-2 py-0.5 rounded-full">Popular</span>
                  </div>
                  <p className="text-xs text-slate-600 mt-0.5">Cancel anytime • 100% money back guarantee</p>
                </div>
                <div className="text-right">
                  <span className="text-2xl font-black text-slate-900">₹99</span>
                  <span className="text-xs text-slate-500"> / month</span>
                </div>
              </div>

              {/* Feature Checklist */}
              <div className="space-y-2.5 text-xs text-slate-700">
                {[
                  '10,000+ TNPSC PYQ & Samacheer Kalvi Book-Back Questions',
                  'AI Distractor Trap Analysis (தவறு பகுப்பாய்வு & காரண விளக்கம்)',
                  'LaTeX Step-by-Step & 10-Second Shortcut Tricks for Aptitude',
                  'Instant Offline Caching for 15ms page loads on slow networks'
                ].map((feat, i) => (
                  <div key={i} className="flex items-center gap-2">
                    <Check className="w-4 h-4 text-emerald-600 stroke-[3] shrink-0" />
                    <span>{feat}</span>
                  </div>
                ))}
              </div>

              {/* Action Buttons */}
              <div className="space-y-2 pt-2">
                <button
                  onClick={() => setPaymentStep('upi_intent')}
                  className="w-full py-3 bg-emerald-700 hover:bg-emerald-800 text-white font-bold text-sm rounded-xl shadow-md transition-all flex items-center justify-center gap-2 cursor-pointer"
                >
                  <span>Pay ₹99 via UPI (GPay / PhonePe / Paytm)</span>
                  <ArrowRight className="w-4 h-4" />
                </button>

                {/* Instant 1-Click Demo Toggle */}
                <div className="text-center pt-2">
                  <button
                    onClick={() => {
                      onUnlockDemoPro();
                      resetAndClose();
                    }}
                    className="text-xs font-bold text-amber-700 hover:text-amber-800 underline flex items-center justify-center gap-1 mx-auto"
                  >
                    <Zap className="w-3.5 h-3.5 fill-amber-500 text-amber-500" />
                    <span>{isUnlocked ? 'Lock Demo Pro' : 'Developer 1-Click Instant Demo Unlock'}</span>
                  </button>
                </div>
              </div>
            </>
          )}

          {paymentStep === 'upi_intent' && (
            <div className="space-y-4">
              <span className="text-xs font-bold text-slate-700 uppercase tracking-wider">
                Select UPI Payment Method
              </span>

              {/* UPI Options */}
              <div className="grid grid-cols-2 gap-2.5">
                {[
                  { id: 'gpay', label: 'Google Pay', icon: '🟢' },
                  { id: 'phonepe', label: 'PhonePe', icon: '🟣' },
                  { id: 'paytm', label: 'Paytm UPI', icon: '🔵' },
                  { id: 'qr', label: 'Scan QR Code', icon: '⬛' }
                ].map((app) => (
                  <button
                    key={app.id}
                    onClick={() => setSelectedUpiApp(app.id as any)}
                    className={`p-3 rounded-xl border text-xs font-bold flex items-center gap-2 transition-all ${
                      selectedUpiApp === app.id
                        ? 'border-emerald-600 bg-emerald-50 text-emerald-950 ring-1 ring-emerald-600'
                        : 'border-slate-200 bg-slate-50 text-slate-700 hover:bg-slate-100'
                    }`}
                  >
                    <span className="text-base">{app.icon}</span>
                    <span>{app.label}</span>
                  </button>
                ))}
              </div>

              {/* QR Code Presentation if QR selected */}
              {selectedUpiApp === 'qr' && (
                <div className="p-4 bg-slate-50 border border-slate-200 rounded-xl text-center space-y-2">
                  <div className="w-36 h-36 mx-auto bg-white p-2 rounded-lg border border-slate-300 flex items-center justify-center shadow-xs">
                    <QrCode className="w-28 h-28 text-slate-900" />
                  </div>
                  <p className="text-[11px] text-slate-600">Scan using any UPI App (BHIM, GPay, PhonePe)</p>
                  <p className="text-xs font-bold text-slate-800">aspirant@upi • ₹99.00</p>
                </div>
              )}

              {/* Pay Button */}
              <button
                onClick={handleSimulatePayment}
                disabled={isProcessing}
                className="w-full py-3 bg-emerald-600 hover:bg-emerald-700 text-white font-bold text-sm rounded-xl shadow-md transition-all flex items-center justify-center gap-2 disabled:opacity-75"
              >
                {isProcessing ? (
                  <>
                    <Loader2 className="w-4 h-4 animate-spin" />
                    <span>Processing UPI Intent...</span>
                  </>
                ) : (
                  <>
                    <Smartphone className="w-4 h-4" />
                    <span>Authorize ₹99 Payment</span>
                  </>
                )}
              </button>

              <button
                onClick={() => setPaymentStep('plan')}
                className="w-full text-center text-xs text-slate-500 hover:text-slate-800"
              >
                ← Back to Plans
              </button>
            </div>
          )}

          {paymentStep === 'success' && (
            <div className="text-center py-4 space-y-4">
              <div className="w-16 h-16 bg-emerald-100 text-emerald-700 rounded-full flex items-center justify-center mx-auto shadow-sm">
                <Check className="w-8 h-8 stroke-[3]" />
              </div>
              <div>
                <h4 className="font-extrabold text-slate-900 text-lg">Payment Confirmed!</h4>
                <p className="text-xs text-slate-600 mt-1">
                  Your Aspirant Pro subscription is active. All 4 tiers and AI trap diagnostics are unlocked.
                </p>
              </div>
              <button
                onClick={resetAndClose}
                className="w-full py-2.5 bg-emerald-700 text-white font-bold text-sm rounded-xl hover:bg-emerald-800 transition-all cursor-pointer"
              >
                Start Practicing Pro Questions
              </button>
            </div>
          )}

          {/* Guarantee */}
          <div className="flex items-center justify-between pt-2 border-t border-slate-100 text-xs text-slate-500">
            <div className="flex items-center gap-1">
              <ShieldCheck className="w-4 h-4 text-emerald-600" />
              <span>256-Bit Encrypted UPI Checkout</span>
            </div>
            <span className="font-bold text-slate-800">Safe & Instant</span>
          </div>
        </div>
      </div>
    </div>
  );
};
