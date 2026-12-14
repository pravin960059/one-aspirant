import React from 'react';
import { SITE_URL } from '@/lib/site-config';
import Link from 'next/link';
import { Metadata } from 'next';
import { BookOpen, Scale, Calculator, Atom, Hourglass, Globe2, Flag, Landmark, TrendingUp, Sparkles, Brain, ArrowRight, ShieldCheck, Award, Zap } from 'lucide-react';
import { getAllSubjects, getAllTopics } from '@/lib/seo-geo-data';

export const metadata: Metadata = {
  title: 'TNPSC Syllabus, Exam Weightage & Previous Year Questions Hub | One Percent Aspirant',
  description: 'Master all TNPSC subjects with Samacheer Kalvi school textbook citations, official PYQ frequency weightage, and speed elimination techniques for Group 4, Group 2, and Group 1.',
  keywords: [
    'TNPSC syllabus', 'TNPSC subject weightage', 'TNPSC Group 4 syllabus', 'TNPSC Group 2 syllabus',
    'Samacheer Kalvi notes', 'TNPSC PYQ weightage', 'TNPSC previous year questions', 'TNPSC study material',
  ],
  alternates: {
    canonical: `${SITE_URL}/tnpsc`
  },
  openGraph: {
    title: 'TNPSC Master Syllabus & PYQ Weightage Directory — One Percent Aspirant',
    description: 'Explore all TNPSC subjects and subtopics, hundreds of verified bilingual questions with official Samacheer textbook mappings.',
    url: `${SITE_URL}/tnpsc`,
    siteName: 'One Percent Aspirant',
    locale: 'ta_IN',
    type: 'website'
  },
  twitter: {
    card: 'summary_large_image',
    title: 'TNPSC Master Syllabus & PYQ Weightage Directory — One Percent Aspirant',
    description: 'All TNPSC subjects and subtopics with Samacheer textbook mappings and PYQ weightage.'
  }
};

const SUBJECT_ICONS: Record<string, React.ReactNode> = {
  'general-tamil': <BookOpen className="w-5 h-5 text-emerald-400" />,
  'general-science': <Atom className="w-5 h-5 text-cyan-400" />,
  'geography': <Globe2 className="w-5 h-5 text-blue-400" />,
  'inm': <Flag className="w-5 h-5 text-orange-400" />,
  'polity': <Scale className="w-5 h-5 text-amber-400" />,
  'tn-admin': <Landmark className="w-5 h-5 text-indigo-400" />,
  'economics': <TrendingUp className="w-5 h-5 text-green-400" />,
  'tn-culture': <Sparkles className="w-5 h-5 text-purple-400" />,
  'tn-history': <Hourglass className="w-5 h-5 text-rose-400" />,
  'aptitude': <Calculator className="w-5 h-5 text-yellow-400" />,
  'reasoning': <Brain className="w-5 h-5 text-teal-400" />
};

export default function TnpscHubPage() {
  const subjects = getAllSubjects();
  const topics = getAllTopics();

  const hubJsonLd = {
    '@context': 'https://schema.org',
    '@type': 'ItemList',
    name: 'TNPSC Syllabus & PYQ Weightage Directory',
    description: 'All TNPSC subjects with subtopics, Samacheer Kalvi textbook mappings and PYQ weightage.',
    url: `${SITE_URL}/tnpsc`,
    numberOfItems: subjects.length,
    itemListElement: subjects.map((s, i) => ({
      '@type': 'ListItem',
      position: i + 1,
      name: `${s.name_en} (${s.name_ta})`,
      url: `${SITE_URL}/tnpsc/${s.slug}`,
    })),
  };
  const hubJsonLdHtml = JSON.stringify(hubJsonLd)
    .replace(/</g, '\\u003c')
    .replace(/>/g, '\\u003e')
    .replace(/&/g, '\\u0026');

  return (
    <div className="min-h-screen bg-slate-950 text-slate-100 flex flex-col">
      <script type="application/ld+json" dangerouslySetInnerHTML={{ __html: hubJsonLdHtml }} />
      {/* Header */}
      <header className="border-b border-slate-800 bg-[#071f17]/90 backdrop-blur-md sticky top-0 z-40">
        <div className="max-w-6xl mx-auto px-4 py-3 flex items-center justify-between">
          <Link href="/" className="flex items-center gap-2 group">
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
              href="/"
              className="px-3.5 py-1.5 rounded-lg bg-emerald-500 text-slate-950 font-bold text-xs hover:bg-emerald-400 transition-all flex items-center gap-1.5 shadow-sm"
            >
              <span>பயிற்சி அரங்கம் (Arena)</span>
              <ArrowRight className="w-3.5 h-3.5" />
            </Link>
          </div>
        </div>
      </header>

      {/* Hero Banner */}
      <section className="bg-gradient-to-b from-[#ecfdf5] via-emerald-50/50 to-white border-b border-emerald-200 py-12 px-4">
        <div className="max-w-4xl mx-auto text-center space-y-4">
          <div className="inline-flex items-center gap-2 px-3 py-1 rounded-full bg-emerald-100 border border-emerald-300 text-emerald-800 text-xs font-bold">
            <ShieldCheck className="w-3.5 h-3.5" />
            <span>அதிகாரப்பூர்வ சமச்சீர் கல்வி & PYQ பாடத்திட்ட வழிகாட்டி</span>
          </div>
          <h1 className="text-3xl sm:text-5xl font-black text-slate-900 tracking-tight leading-tight">
            TNPSC Master Syllabus & Exam Weightage Hub
          </h1>
          <p className="text-sm sm:text-base text-slate-600 max-w-2xl mx-auto leading-relaxed">
            Analyze exam trends across Group 4, Group 2/2A, and Group 1 with Samacheer Kalvi school textbook citations, verified questions, and speed elimination strategies.
          </p>

          <div className="flex flex-wrap items-center justify-center gap-6 pt-4 text-xs font-semibold text-slate-600">
            <div className="flex items-center gap-1.5">
              <Award className="w-4 h-4 text-emerald-400" />
              <span>11 Master Subjects</span>
            </div>
            <div className="flex items-center gap-1.5">
              <BookOpen className="w-4 h-4 text-cyan-400" />
              <span>86 Curated Subtopics</span>
            </div>
            <div className="flex items-center gap-1.5">
              <Zap className="w-4 h-4 text-yellow-400" />
              <span>1,000+ Verified PYQs</span>
            </div>
          </div>
        </div>
      </section>

      {/* Master Subjects Grid */}
      <main className="max-w-6xl w-full mx-auto px-4 py-10 flex-1">
        <div className="mb-6 flex items-center justify-between">
          <div>
            <h2 className="text-xl font-bold text-white">பாடங்கள் & தேர்வு முக்கியத்துவம்</h2>
            <p className="text-xs text-slate-400">Select any subject to view subtopic weightage tables and free sample questions.</p>
          </div>
        </div>

        <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-4">
          {subjects.map(subj => {
            const subjTopics = topics.filter(t => t.subject_id === subj.id);
            return (
              <Link
                key={subj.slug}
                href={`/tnpsc/${subj.slug}`}
                className="group p-5 rounded-xl bg-slate-900/80 border border-slate-800 hover:border-emerald-500/60 transition-all hover:bg-slate-900 shadow-sm flex flex-col justify-between"
              >
                <div>
                  <div className="flex items-center justify-between mb-3">
                    <div className="p-2.5 rounded-lg bg-slate-800/80 border border-slate-700/60 group-hover:scale-105 transition-transform">
                      {SUBJECT_ICONS[subj.slug] || <BookOpen className="w-5 h-5 text-emerald-400" />}
                    </div>
                    <span className="text-[11px] font-bold px-2 py-0.5 rounded-full bg-slate-800 text-slate-300 border border-slate-700">
                      {subjTopics.length} தலைப்புகள்
                    </span>
                  </div>
                  <h3 className="font-bold text-base text-white group-hover:text-emerald-400 transition-colors">
                    {subj.name_ta}
                  </h3>
                  <p className="text-xs text-slate-400 font-medium mb-3">
                    {subj.name_en}
                  </p>
                  <p className="text-xs text-slate-400 line-clamp-2">
                    {subj.description_ta || subj.description_en}
                  </p>
                </div>

                <div className="pt-4 mt-4 border-t border-slate-800/80 flex items-center justify-between text-xs text-emerald-400 font-bold group-hover:translate-x-1 transition-transform">
                  <span>பாடத்திட்டம் & வினாக்கள்</span>
                  <ArrowRight className="w-4 h-4" />
                </div>
              </Link>
            );
          })}
        </div>
      </main>

      {/* Footer */}
      <footer className="border-t border-slate-800 bg-slate-950 py-6 text-center text-xs text-slate-500">
        <p>© 2026 One Percent Aspirant — Built for Tamil Nadu & Puducherry Civil Service Aspirants.</p>
        <div className="flex justify-center gap-4 mt-2">
          <Link href="/llms.txt" className="hover:text-emerald-400 underline">llms.txt</Link>
          <Link href="/sitemap.xml" className="hover:text-emerald-400 underline">Sitemap</Link>
          <Link href="/robots.txt" className="hover:text-emerald-400 underline">Robots</Link>
        </div>
      </footer>
    </div>
  );
}
