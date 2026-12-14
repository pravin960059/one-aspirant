import React from 'react';
import { SITE_URL } from '@/lib/site-config';
import Link from 'next/link';
import { Metadata } from 'next';
import { notFound } from 'next/navigation';
import {
  ChevronRight,
  ArrowRight,
  BarChart3,
  HelpCircle,
  ShieldCheck,
  CheckCircle2,
  Lock,
  Sparkles,
  BookOpen,
  Award,
  Layers,
  Zap,
  Clock
} from 'lucide-react';
import {
  getAllSeoStaticParams,
  getSeoTopicData,
  getSubjectBySlug,
  getTopicBySlug
} from '@/lib/seo-geo-data';
import { MathView } from '@/components/MathView';

interface PageProps {
  params: Promise<{ subjectSlug: string; topicSlug: string }>;
}

export async function generateStaticParams() {
  return getAllSeoStaticParams();
}

export async function generateMetadata({ params }: PageProps): Promise<Metadata> {
  const { subjectSlug, topicSlug } = await params;
  const data = getSeoTopicData(subjectSlug, topicSlug);

  if (!data) {
    return { title: 'Topic Not Found | One Percent Aspirant' };
  }

  const { subject, topic, stats } = data;
  const title = `${topic.title_ta} (${topic.title_en}) — TNPSC PYQ Weightage, Notes & Sample Questions | One Percent Aspirant`;
  const description = `Prepare ${topic.title_en} for TNPSC Group 4, Group 2, and Group 1. ${stats.totalQuestions} official questions analyzed with Samacheer Kalvi textbook chapters and speed elimination shortcuts.`;
  const canonicalUrl = `${SITE_URL}/tnpsc/${subjectSlug}/${topicSlug}`;

  return {
    title,
    description,
    keywords: [
      topic.title_en, topic.title_ta, subject.name_en,
      `${topic.title_en} TNPSC PYQ`, `${topic.title_en} TNPSC Group 4`,
      'TNPSC Group 4', 'TNPSC Group 2', 'Samacheer Kalvi', 'TNPSC previous year questions',
    ],
    alternates: {
      canonical: canonicalUrl
    },
    openGraph: {
      title: `${topic.title_ta} — TNPSC Exam Weightage & Free Sample Questions`,
      description,
      url: canonicalUrl,
      siteName: 'One Percent Aspirant',
      locale: 'ta_IN',
      type: 'article',
      images: [
        {
          url: `${canonicalUrl}/opengraph-image`,
          width: 1200,
          height: 630,
          alt: `${topic.title_en} - TNPSC Exam Weightage`
        }
      ]
    },
    twitter: {
      card: 'summary_large_image',
      title,
      description
    }
  };
}

export default async function SubtopicSeoLandingPage({ params }: PageProps) {
  const { subjectSlug, topicSlug } = await params;
  const seoData = getSeoTopicData(subjectSlug, topicSlug);

  if (!seoData) {
    notFound();
  }

  const { subject, topic, stats, jsonLd } = seoData;
  const arenaPracticeUrl = `/?subject=${subjectSlug}&topic=${topicSlug}&tab=practice`;
  // Escape `<`/`>`/`&` so topic/subject text can never break out of the
  // <script> tag via a literal "</script>" sequence (stored-XSS hardening).
  const safeJsonLd = (obj: unknown) =>
    JSON.stringify(obj).replace(/</g, '\\u003c').replace(/>/g, '\\u003e').replace(/&/g, '\\u0026');

  return (
    <div className="min-h-screen bg-slate-950 text-slate-100 flex flex-col font-sans">
      {/* 1. Structured JSON-LD Data for Google Rich Results & AEO */}
      <script
        type="application/ld+json"
        dangerouslySetInnerHTML={{ __html: safeJsonLd(jsonLd.course) }}
      />
      <script
        type="application/ld+json"
        dangerouslySetInnerHTML={{ __html: safeJsonLd(jsonLd.faqPage) }}
      />
      <script
        type="application/ld+json"
        dangerouslySetInnerHTML={{ __html: safeJsonLd(jsonLd.breadcrumbs) }}
      />
      <script
        type="application/ld+json"
        dangerouslySetInnerHTML={{ __html: safeJsonLd(jsonLd.qaPage) }}
      />

      {/* 2. Top Header Navigation */}
      <header className="border-b border-slate-800 bg-[#071f17]/95 backdrop-blur-md sticky top-0 z-40">
        <div className="max-w-5xl mx-auto px-4 py-3 flex items-center justify-between">
          <Link href="/tnpsc" className="flex items-center gap-2 group">
            <div className="w-8 h-8 rounded-lg bg-emerald-500/20 border border-emerald-500/40 flex items-center justify-center text-emerald-400 font-bold text-sm">
              1%
            </div>
            <div>
              <span className="font-black text-white text-base tracking-tight">One Percent Aspirant</span>
              <span className="block text-[10px] text-emerald-400 font-semibold">TNPSC Official Syllabus Hub</span>
            </div>
          </Link>
          <div className="flex items-center gap-3">
            <Link
              href={arenaPracticeUrl}
              className="px-3.5 py-1.5 rounded-lg bg-emerald-500 text-slate-950 font-bold text-xs hover:bg-emerald-400 transition-all flex items-center gap-1.5 shadow-sm"
              id="cta-practice-arena-top"
            >
              <span>பயிற்சி அரங்கம் (Arena)</span>
              <ArrowRight className="w-3.5 h-3.5" />
            </Link>
          </div>
        </div>
      </header>

      {/* 3. Hero & Breadcrumbs */}
      <section className="bg-gradient-to-b from-[#ecfdf5] via-emerald-50/50 to-white border-b border-emerald-200 py-8 px-4">
        <div className="max-w-5xl mx-auto space-y-4">
          <nav aria-label="Breadcrumb" className="flex items-center gap-2 text-xs text-emerald-800 font-medium flex-wrap">
            <Link href="/" className="hover:underline">Home</Link>
            <ChevronRight className="w-3 h-3 text-slate-400" />
            <Link href="/tnpsc" className="hover:underline">TNPSC Preparation</Link>
            <ChevronRight className="w-3 h-3 text-slate-400" />
            <Link href={`/tnpsc/${subjectSlug}`} className="hover:underline">{subject.name_en}</Link>
            <ChevronRight className="w-3 h-3 text-slate-400" />
            <span className="text-slate-900 font-bold">{topic.title_en}</span>
          </nav>

          <div className="space-y-1">
            <div className="inline-flex items-center gap-2 px-2.5 py-0.5 rounded-md bg-emerald-100 border border-emerald-300 text-emerald-900 text-xs font-bold">
              <span>{subject.name_ta}</span>
              <span>•</span>
              <span>{topic.chapter_title_ta || 'சமச்சீர் பாடப்பகுதி'}</span>
            </div>
            <h1 className="text-2xl sm:text-4xl font-black text-slate-900 tracking-tight">
              {topic.title_ta}
            </h1>
            <p className="text-base sm:text-xl text-emerald-300 font-bold">
              {topic.title_en} — TNPSC Exam Weightage & Verified PYQs
            </p>
          </div>

          <p className="text-xs sm:text-sm text-slate-300 max-w-3xl leading-relaxed">
            Detailed examination frequency analysis, official Samacheer Kalvi school textbook citations, and public sample questions for {topic.title_en}. Full practice arena with 10-second shortcuts and AI distractor trap alerts available inside the platform.
          </p>

          <div className="flex flex-wrap items-center gap-4 pt-2 text-xs font-semibold text-slate-400">
            <div className="flex items-center gap-1.5 bg-slate-900/80 px-3 py-1.5 rounded-lg border border-slate-800">
              <Award className="w-4 h-4 text-emerald-400" />
              <span>{stats.totalQuestions}+ Questions Analyzed</span>
            </div>
            <div className="flex items-center gap-1.5 bg-slate-900/80 px-3 py-1.5 rounded-lg border border-slate-800">
              <BookOpen className="w-4 h-4 text-cyan-400" />
              <span>Samacheer 6–10 Mapped</span>
            </div>
            <div className="flex items-center gap-1.5 bg-slate-900/80 px-3 py-1.5 rounded-lg border border-slate-800">
              <ShieldCheck className="w-4 h-4 text-amber-400" />
              <span>Official Final Keys</span>
            </div>
          </div>
        </div>
      </section>

      {/* 4. Main Body: Weightage Table & Sample Questions */}
      <main className="max-w-5xl w-full mx-auto px-4 py-8 flex-1 space-y-10">

        {/* SECTION A: Subtopic Exam Weightage Table */}
        <section aria-labelledby="weightage-heading" className="space-y-4">
          <div className="flex items-center justify-between">
            <div className="flex items-center gap-2">
              <BarChart3 className="w-5 h-5 text-emerald-400" />
              <h2 id="weightage-heading" className="text-lg sm:text-xl font-bold text-white">
                தேர்வு முக்கியத்துவம் & வினாப் பகிர்வு (Exam Weightage Matrix)
              </h2>
            </div>
          </div>

          <div className="overflow-x-auto rounded-xl border border-slate-800 bg-slate-900">
            <table className="w-full text-left text-xs sm:text-sm border-collapse">
              <thead>
                <tr className="bg-slate-800/80 text-slate-300 font-bold border-b border-slate-700">
                  <th className="py-3 px-4">TNPSC Examination</th>
                  <th className="py-3 px-4">Historical Questions</th>
                  <th className="py-3 px-4">Exam Cycle Share</th>
                  <th className="py-3 px-4">Typical Format</th>
                </tr>
              </thead>
              <tbody className="divide-y divide-slate-800 text-slate-300">
                <tr className="hover:bg-slate-800/40">
                  <td className="py-3 px-4 font-bold text-white flex items-center gap-2">
                    <span className="w-2 h-2 rounded-full bg-emerald-400"></span>
                    TNPSC Group 4 (2024, 2022)
                  </td>
                  <td className="py-3 px-4 font-mono font-bold text-emerald-400">{stats.group4Count} Questions</td>
                  <td className="py-3 px-4">~45% of Total Weightage</td>
                  <td className="py-3 px-4 text-xs text-slate-400">Direct Factual Recall / Single-Line Definition</td>
                </tr>
                <tr className="hover:bg-slate-800/40">
                  <td className="py-3 px-4 font-bold text-white flex items-center gap-2">
                    <span className="w-2 h-2 rounded-full bg-cyan-400"></span>
                    TNPSC Group 2 / 2A (2024, 2022)
                  </td>
                  <td className="py-3 px-4 font-mono font-bold text-cyan-400">{stats.group2Count} Questions</td>
                  <td className="py-3 px-4">~35% of Total Weightage</td>
                  <td className="py-3 px-4 text-xs text-slate-400">Match the Following & Statement Validity</td>
                </tr>
                <tr className="hover:bg-slate-800/40">
                  <td className="py-3 px-4 font-bold text-white flex items-center gap-2">
                    <span className="w-2 h-2 rounded-full bg-amber-400"></span>
                    TNPSC Group 1 (2024, 2022)
                  </td>
                  <td className="py-3 px-4 font-mono font-bold text-amber-400">{stats.group1Count} Questions</td>
                  <td className="py-3 px-4">~20% of Total Weightage</td>
                  <td className="py-3 px-4 text-xs text-slate-400">Assertion-Reason & High-Order Reasoning</td>
                </tr>
              </tbody>
            </table>
          </div>

          {/* Samacheer Textbook Citations Box */}
          <div className="p-4 rounded-xl bg-slate-900 border border-slate-800 flex items-start gap-3">
            <BookOpen className="w-5 h-5 text-emerald-400 shrink-0 mt-0.5" />
            <div className="space-y-1 text-xs">
              <span className="font-bold text-white block">அதிகாரப்பூர்வ சமச்சீர் கல்வி ஆதார நூல்கள் (Textbook References):</span>
              {stats.samacheerSources.map((source, idx) => (
                <p key={idx} className="text-slate-300">
                  • <strong className="text-emerald-300">{source.standard} {source.subject}</strong>: {source.unit_title} ({source.page_numbers}) — {source.curated_reference}
                </p>
              ))}
            </div>
          </div>
        </section>

        {/* SECTION B: 2 Free Sample Teaser Questions */}
        <section aria-labelledby="sample-questions-heading" className="space-y-6">
          <div className="flex items-center justify-between">
            <div className="flex items-center gap-2">
              <Sparkles className="w-5 h-5 text-yellow-400" />
              <h2 id="sample-questions-heading" className="text-lg sm:text-xl font-bold text-white">
                இலவச மாதிரி அதிகாரப்பூர்வ வினாக்கள் (2 Free Sample Questions)
              </h2>
            </div>
            <span className="text-xs font-bold text-emerald-400 bg-emerald-500/10 border border-emerald-500/30 px-2.5 py-1 rounded-full">
              Google Indexable Teaser
            </span>
          </div>

          <div className="space-y-6">
            {stats.sampleQuestions.map((q, idx) => (
              <article
                key={q.id}
                id={`q-${q.id}`}
                className="p-5 rounded-xl bg-slate-900 border border-slate-800 space-y-4 shadow-sm"
              >
                <div className="flex items-center justify-between text-xs text-slate-400 pb-2 border-b border-slate-800">
                  <span className="font-bold text-emerald-400">மாதிரி வினா #{idx + 1} • {q.exam_name}</span>
                  <span className="font-mono text-slate-500">Official Q#{q.question_number}</span>
                </div>

                {/* Question Stems */}
                <div className="space-y-2">
                  <p className="text-sm sm:text-base font-semibold text-white leading-relaxed">
                    <MathView content={q.stem_ta} />
                  </p>
                  <p className="text-xs sm:text-sm text-slate-300 leading-relaxed italic">
                    <MathView content={q.stem_en} />
                  </p>
                </div>

                {/* Options List */}
                <div className="grid grid-cols-1 sm:grid-cols-2 gap-2 pt-1">
                  {q.options.map((opt: any) => {
                    const isCorrect = opt.letter === q.correct_option;
                    return (
                      <div
                        key={opt.letter}
                        className={`p-2.5 rounded-lg text-xs font-medium border flex items-start gap-2 ${
                          isCorrect
                            ? 'bg-emerald-950/60 border-emerald-600/80 text-emerald-200'
                            : 'bg-slate-800/60 border-slate-700/60 text-slate-300'
                        }`}
                      >
                        <span className={`w-5 h-5 rounded-full flex items-center justify-center font-bold shrink-0 text-[11px] ${
                          isCorrect ? 'bg-emerald-500 text-slate-950 font-black' : 'bg-slate-700 text-slate-300'
                        }`}>
                          {opt.letter}
                        </span>
                        <div className="flex-1 space-y-0.5">
                          <div><MathView content={opt.text_ta} /></div>
                          {opt.text_en && opt.text_en !== opt.text_ta && (
                            <div className="text-[11px] text-slate-400 italic"><MathView content={opt.text_en} /></div>
                          )}
                        </div>
                        {isCorrect && <CheckCircle2 className="w-4 h-4 text-emerald-400 shrink-0 mt-0.5" />}
                      </div>
                    );
                  })}
                </div>

                {/* Verified Solution & 10s Shortcut */}
                <div className="p-3.5 rounded-lg bg-slate-950 border border-slate-800 space-y-2 text-xs">
                  <div className="flex items-center gap-1.5 text-emerald-400 font-bold">
                    <CheckCircle2 className="w-4 h-4" />
                    <span>அதிகாரப்பூர்வ தீர்வு விளக்கம் (Official Verified Solution):</span>
                  </div>
                  <p className="text-slate-300 leading-relaxed">
                    {q.explanation_ta}
                  </p>
                  <p className="text-slate-400 italic">
                    {q.explanation_en}
                  </p>

                  <div className="pt-2 border-t border-slate-900 flex items-start gap-1.5 text-amber-300 font-medium">
                    <Zap className="w-3.5 h-3.5 text-yellow-400 shrink-0 mt-0.5" />
                    <span><strong>10s குறுக்குவழி:</strong> {q.shortcut_ta}</span>
                  </div>
                </div>
              </article>
            ))}
          </div>
        </section>

        {/* SECTION C: Scraper-Safe DRM & Protected Full Arena CTA Banner */}
        <section aria-label="Protected Full Arena Callout" className="rounded-2xl bg-gradient-to-r from-emerald-950/80 via-slate-900 to-emerald-950/80 border-2 border-emerald-500/40 p-6 sm:p-8 text-center space-y-4 shadow-xl">
          <div className="inline-flex items-center justify-center p-3 rounded-full bg-emerald-500/20 text-emerald-400 mb-1">
            <Lock className="w-6 h-6" />
          </div>
          <h2 className="text-xl sm:text-2xl font-black text-white">
            மீதமுள்ள 95% வினாக்கள் பாதுகாப்பு வளையத்தில் உள்ளன
          </h2>
          <p className="text-xs sm:text-sm text-slate-300 max-w-xl mx-auto leading-relaxed">
            The remaining <strong>{Math.max(10, stats.totalQuestions - 2)}+ verified questions</strong>, timed mock test modes, KaTeX formulas, and AI Mistake Trap Telemetry for <em>{topic.title_en}</em> are protected inside our ContentShield DRM student arena.
          </p>

          <div className="pt-2">
            <Link
              href={arenaPracticeUrl}
              className="inline-flex items-center gap-2 px-6 py-3 rounded-xl bg-emerald-500 hover:bg-emerald-400 text-slate-950 font-black text-sm transition-all shadow-lg hover:shadow-emerald-500/20 hover:scale-[1.02]"
              id="cta-practice-all-questions"
            >
              <span>அனைத்து வினாக்களையும் பயிற்சி செய்க (Practice all {stats.totalQuestions}+ PYQs)</span>
              <ArrowRight className="w-4 h-4" />
            </Link>
          </div>
        </section>

        {/* SECTION D: AEO Featured Snippets & Voice Search FAQs (45-Word Blocks) */}
        <section aria-labelledby="faq-heading" className="space-y-4 pt-4">
          <div className="flex items-center gap-2">
            <HelpCircle className="w-5 h-5 text-emerald-400" />
            <h2 id="faq-heading" className="text-lg sm:text-xl font-bold text-white">
              தேர்வுப் போக்குகள் & முக்கியக் கேள்விகள் (Top 5 Exam Trend FAQs)
            </h2>
          </div>
          <p className="text-xs text-slate-400">
            Concise, authoritative answers derived from historical TNPSC question frequency data and official answer keys.
          </p>

          <div className="space-y-3">
            {stats.trendFaqs.map((faq, idx) => (
              <details
                key={idx}
                className="group rounded-xl bg-slate-900 border border-slate-800 p-4 open:border-emerald-500/40 transition-colors"
                open={idx === 0}
              >
                <summary className="font-bold text-sm text-white cursor-pointer list-none flex items-center justify-between gap-3 group-hover:text-emerald-400">
                  <span>{faq.question}</span>
                  <span className="text-emerald-400 font-mono text-base transition-transform group-open:rotate-45">+</span>
                </summary>
                <div className="mt-3 pt-3 border-t border-slate-800 text-xs sm:text-sm text-slate-300 leading-relaxed">
                  {faq.answer}
                </div>
              </details>
            ))}
          </div>
        </section>

      </main>

      {/* 5. Footer */}
      <footer className="border-t border-slate-800 bg-slate-950 py-8 text-center text-xs text-slate-500 space-y-2">
        <p>© 2026 One Percent Aspirant — Empowering Tamil Nadu & Puducherry Civil Service Aspirants.</p>
        <div className="flex justify-center gap-4 text-slate-400">
          <Link href="/tnpsc" className="hover:text-emerald-400">Syllabus Directory</Link>
          <Link href={`/tnpsc/${subjectSlug}`} className="hover:text-emerald-400">{subject.name_en}</Link>
          <Link href="/llms.txt" className="hover:text-emerald-400">llms.txt</Link>
          <Link href="/sitemap.xml" className="hover:text-emerald-400">Sitemap</Link>
        </div>
      </footer>
    </div>
  );
}
