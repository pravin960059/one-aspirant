'use client';

import React, { useState } from 'react';
import { Flag, X, CheckCircle2, AlertTriangle } from 'lucide-react';
import { Question, ReportIssueType } from '@/types';
import { dbAdapter } from '@/lib/db-adapter';

interface ReportIssueModalProps {
  question: Question;
  isOpen: boolean;
  onClose: () => void;
  lang?: 'ta' | 'en' | 'both';
}

export const ReportIssueModal: React.FC<ReportIssueModalProps> = ({
  question,
  isOpen,
  onClose,
  lang = 'ta'
}) => {
  const [issueType, setIssueType] = useState<ReportIssueType>('typo');
  const [description, setDescription] = useState('');
  const [submitting, setSubmitting] = useState(false);
  const [submitted, setSubmitted] = useState(false);

  if (!isOpen) return null;

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!description.trim()) return;

    setSubmitting(true);
    try {
      await dbAdapter.submitReport({
        question_id: question.id,
        question_number: question.question_number,
        exam_id: question.exam_id,
        exam_name: question.exam_name,
        issue_type: issueType,
        description: description.trim(),
        reporter_name: 'Aspirant Student'
      });
      setSubmitted(true);
      setTimeout(() => {
        setSubmitted(false);
        setDescription('');
        onClose();
      }, 1600);
    } catch (err) {
      console.error('Failed to submit report', err);
    } finally {
      setSubmitting(false);
    }
  };

  const issueOptions: { type: ReportIssueType; ta: string; en: string }[] = [
    { type: 'typo', ta: 'எழுத்துப் பிழை / தமிழ் இலக்கணப் பிழை', en: 'Typo / Spelling / Grammar Error' },
    { type: 'incorrect_key', ta: 'அதிகாரப்பூர்வ விடைக்குறிப்பு முரண்பாடு', en: 'Incorrect Official Answer Key' },
    { type: 'bad_formula', ta: 'கணித சூத்திரம் / KaTeX குறியீடு பிழை', en: 'Math Formula / KaTeX Rendering Issue' },
    { type: 'missing_diagram', ta: 'வரைபடம் / படம் சரியாகத் தெரியவில்லை', en: 'Missing or Distorted Diagram' },
    { type: 'other', ta: 'பிற ஆலோசனைகள் / மேம்பாடுகள்', en: 'Other Correction / Feedback' }
  ];

  return (
    <div className="fixed inset-0 z-50 flex items-center justify-center p-4 bg-slate-950/70 backdrop-blur-xs animate-fadeIn font-sans">
      <div className="relative w-full max-w-lg bg-white rounded-2xl shadow-2xl border border-slate-200 overflow-hidden">
        {/* Header */}
        <div className="bg-[#ecfdf5] text-slate-900 p-4 flex items-center justify-between border-b border-emerald-200">
          <div className="flex items-center gap-2.5">
            <div className="w-8 h-8 rounded-lg bg-rose-600/90 flex items-center justify-center text-white">
              <Flag className="w-4 h-4 fill-white" />
            </div>
            <div>
              <h3 className="text-sm font-bold text-slate-900">
                {lang === 'en' ? 'Report Question Mistake' : 'வினா பிழை அறிக்கை'}
              </h3>
              <p className="text-[11px] text-emerald-800">
                {question.exam_name || question.exam_id} • Question #{question.question_number}
              </p>
            </div>
          </div>
          <button
            onClick={onClose}
            className="p-1 rounded-lg text-emerald-800 hover:text-emerald-950 hover:bg-emerald-100 transition-colors cursor-pointer"
          >
            <X className="w-5 h-5" />
          </button>
        </div>

        {/* Content / Form */}
        {submitted ? (
          <div className="p-8 text-center space-y-3">
            <div className="w-12 h-12 mx-auto rounded-full bg-emerald-100 text-emerald-600 flex items-center justify-center">
              <CheckCircle2 className="w-7 h-7" />
            </div>
            <h4 className="text-base font-bold text-slate-900">
              {lang === 'en' ? 'Report Submitted Successfully!' : 'உங்கள் அறிக்கை சமர்ப்பிக்கப்பட்டது!'}
            </h4>
            <p className="text-xs text-slate-600 max-w-sm mx-auto">
              {lang === 'en'
                ? 'Our expert syllabus team will review this question and verify against the official TNPSC bulletin within 24 hours.'
                : 'எங்கள் பாடத்திட்ட வல்லுநர் குழு அதிகாரப்பூர்வ TNPSC அறிவிக்கையுடன் ஒப்பிட்டு உடனடியாக சரிபார்க்கும்.'}
            </p>
          </div>
        ) : (
          <form onSubmit={handleSubmit} className="p-5 space-y-4 text-xs">
            {/* Question Brief Snippet */}
            <div className="p-3 bg-slate-50 rounded-xl border border-slate-200">
              <span className="text-[10px] font-bold uppercase text-slate-500 tracking-wider">
                {lang === 'en' ? 'Question Stem' : 'வினா பகுதி'}
              </span>
              <p className="text-slate-800 font-medium line-clamp-2 mt-0.5">
                {question.question_stem_ta || question.question_stem_en}
              </p>
            </div>

            {/* Issue Category Select */}
            <div>
              <label className="block text-[11px] font-bold text-slate-700 mb-1.5">
                {lang === 'en' ? 'Select Issue Type' : 'பிழையின் வகையைத் தேர்ந்தெடுக்கவும்'}
              </label>
              <div className="space-y-1.5">
                {issueOptions.map(opt => (
                  <label
                    key={opt.type}
                    className={`flex items-center gap-2.5 p-2 rounded-xl border cursor-pointer transition-all ${
                      issueType === opt.type
                        ? 'border-emerald-600 bg-emerald-50/70 text-emerald-950 font-bold shadow-2xs'
                        : 'border-slate-200 bg-white text-slate-700 hover:border-slate-300'
                    }`}
                  >
                    <input
                      type="radio"
                      name="issueType"
                      value={opt.type}
                      checked={issueType === opt.type}
                      onChange={() => setIssueType(opt.type)}
                      className="accent-emerald-700 w-3.5 h-3.5"
                    />
                    <span className="text-xs">
                      {lang === 'en' ? opt.en : opt.ta}
                    </span>
                  </label>
                ))}
              </div>
            </div>

            {/* Description Textarea */}
            <div>
              <label className="block text-[11px] font-bold text-slate-700 mb-1">
                {lang === 'en'
                  ? 'Describe the issue or provide the correct citation'
                  : 'விளக்கத்தை அல்லது சரியான குறிப்பை உள்ளிடவும்'}
              </label>
              <textarea
                value={description}
                onChange={e => setDescription(e.target.value)}
                placeholder={
                  lang === 'en'
                    ? 'E.g., In option B, the formula lacks parenthesis, or TNPSC revised key published on...'
                    : 'எ.கா., தெரிவு B-ல் எழுத்துப் பிழை உள்ளது, அல்லது சமச்சீர் 10-ஆம் வகுப்பு பாடத்தில்...'
                }
                rows={3}
                required
                className="w-full p-2.5 bg-slate-50 border border-slate-300 rounded-xl text-slate-900 focus:outline-none focus:border-emerald-600 focus:bg-white text-xs resize-none"
              />
            </div>

            {/* Actions */}
            <div className="flex items-center justify-end gap-2 pt-2 border-t border-slate-100">
              <button
                type="button"
                onClick={onClose}
                className="px-3 py-1.5 rounded-lg border border-slate-300 text-slate-600 hover:bg-slate-100 font-semibold"
              >
                {lang === 'en' ? 'Cancel' : 'ரத்து செய்க'}
              </button>
              <button
                type="submit"
                disabled={submitting || !description.trim()}
                className="px-4 py-1.5 rounded-lg bg-rose-600 hover:bg-rose-700 text-white font-bold disabled:opacity-50 flex items-center gap-1.5 shadow-xs"
              >
                <Flag className="w-3.5 h-3.5 fill-white" />
                <span>{submitting ? 'Submitting...' : lang === 'en' ? 'Submit Report' : 'அறிக்கையை அனுப்புக'}</span>
              </button>
            </div>
          </form>
        )}
      </div>
    </div>
  );
};

