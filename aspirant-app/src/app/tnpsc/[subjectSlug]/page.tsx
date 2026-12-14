import React from 'react';
import { SITE_URL } from '@/lib/site-config';
import Link from 'next/link';
import { Metadata } from 'next';
import { notFound } from 'next/navigation';
import { ChevronRight, ArrowRight, BookOpen, Layers, ShieldCheck, CheckCircle2 } from 'lucide-react';
import { getAllSubjects, getSubjectBySlug, getTopicsForSubject } from '@/lib/seo-geo-data';

interface PageProps {
  params: Promise<{ subjectSlug: string }>;
}

export async function generateStaticParams() {
  const subjects = getAllSubjects();
  return subjects.map(s => ({ subjectSlug: s.slug }));
}

export async function generateMetadata({ params }: PageProps): Promise<Metadata> {
  const { subjectSlug } = await params;
  const subject = getSubjectBySlug(subjectSlug);
  if (!subject) return { title: 'Subject Not Found | One Percent Aspirant' };

  const title = `${subject.name_ta} (${subject.name_en}) — TNPSC Syllabus, PYQs & Notes | One Percent Aspirant`;
  const description = `Complete ${subject.name_en} syllabus breakdown for TNPSC Group 4, Group 2, and Group 1 with Samacheer Kalvi textbook chapters, PYQ weightage, and speed techniques.`;
  return {
    title,
    description,
    keywords: [
      subject.name_en, subject.name_ta, `TNPSC ${subject.name_en}`, `${subject.name_en} PYQ`,
      `${subject.name_en} syllabus`, 'TNPSC Group 4', 'TNPSC Group 2', 'Samacheer Kalvi',
    ],
    alternates: {
      canonical: `${SITE_URL}/tnpsc/${subjectSlug}`
    },
    openGraph: {
      title: `${subject.name_ta} — TNPSC Exam Weightage & Syllabus Directory`,
      description: `Access verified questions, shortcut formulas, and textbook references for ${subject.name_en}.`,
      url: `${SITE_URL}/tnpsc/${subjectSlug}`,
      siteName: 'One Percent Aspirant',
      locale: 'ta_IN',
      type: 'article',
      images: [
        {
          url: `${SITE_URL}/tnpsc/${subjectSlug}/opengraph-image`,
          width: 1200,
          height: 630,
          alt: `${subject.name_en} - TNPSC Syllabus & PYQ Weightage`,
        },
      ],
    },
    twitter: {
      card: 'summary_large_image',
      title,
      description,
    }
  };
}

export default async function SubjectLandingPage({ params }: PageProps) {
  const { subjectSlug } = await params;
  const subject = getSubjectBySlug(subjectSlug);

  if (!subject) {
    notFound();
  }

  const topics = getTopicsForSubject(subjectSlug);

  const subjectJsonLd = {
    '@context': 'https://schema.org',
    '@graph': [
      {
        '@type': 'CollectionPage',
        name: `${subject.name_en} — TNPSC Syllabus & PYQ Weightage`,
        url: `${SITE_URL}/tnpsc/${subjectSlug}`,
        inLanguage: ['ta', 'en'],
        isPartOf: { '@type': 'WebSite', name: 'One Percent Aspirant', url: SITE_URL },
        mainEntity: {
          '@type': 'ItemList',
          numberOfItems: topics.length,
          itemListElement: topics.map((t, i) => ({
            '@type': 'ListItem',
            position: i + 1,
            name: `${t.title_en} (${t.title_ta})`,
            url: `${SITE_URL}/tnpsc/${subjectSlug}/${t.topic_slug}`,
          })),
        },
      },
      {
        '@type': 'BreadcrumbList',
        itemListElement: [
          { '@type': 'ListItem', position: 1, name: 'Home', item: SITE_URL },
          { '@type': 'ListItem', position: 2, name: 'TNPSC Syllabus Hub', item: `${SITE_URL}/tnpsc` },
          { '@type': 'ListItem', position: 3, name: subject.name_en, item: `${SITE_URL}/tnpsc/${subjectSlug}` },
        ],
      },
    ],
  };
  const subjectJsonLdHtml = JSON.stringify(subjectJsonLd)
    .replace(/</g, '\\u003c')
    .replace(/>/g, '\\u003e')
    .replace(/&/g, '\\u0026');

  return (
    <div className="min-h-screen bg-slate-950 text-slate-100 flex flex-col">
      <script type="application/ld+json" dangerouslySetInnerHTML={{ __html: subjectJsonLdHtml }} />
      {/* Navbar */}
      <header className="border-b border-slate-800 bg-[#071f17]/90 backdrop-blur-md sticky top-0 z-40">
        <div className="max-w-6xl mx-auto px-4 py-3 flex items-center justify-between">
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
              href={`/?subject=${subjectSlug}`}
              className="px-3.5 py-1.5 rounded-lg bg-emerald-500 text-slate-950 font-bold text-xs hover:bg-emerald-400 transition-all flex items-center gap-1.5 shadow-sm"
            >
              <span>பயிற்சி அரங்கம் (Arena)</span>
              <ArrowRight className="w-3.5 h-3.5" />
            </Link>
          </div>
        </div>
      </header>

      {/* Breadcrumb Header */}
      <div className="bg-[#ecfdf5] border-b border-emerald-200 py-8 px-4">
        <div className="max-w-6xl mx-auto space-y-3">
          <nav className="flex items-center gap-2 text-xs text-emerald-800 font-medium">
            <Link href="/" className="hover:underline">Home</Link>
            <ChevronRight className="w-3 h-3 text-slate-400" />
            <Link href="/tnpsc" className="hover:underline">TNPSC Preparation</Link>
            <ChevronRight className="w-3 h-3 text-slate-400" />
            <span className="text-slate-900 font-bold">{subject.name_en}</span>
          </nav>

          <h1 className="text-2xl sm:text-4xl font-black text-slate-900 tracking-tight">
            {subject.name_ta}
          </h1>
          <p className="text-base text-emerald-800 font-semibold">
            {subject.name_en} — சமச்சீர் கல்வி மற்றும் அதிகாரப்பூர்வ வினாக்கள் வழிகாட்டி
          </p>
          <p className="text-xs sm:text-sm text-slate-600 max-w-3xl">
            {subject.description_ta || subject.description_en}
          </p>
        </div>
      </div>

      {/* Main Content: Subtopics List */}
      <main className="max-w-6xl w-full mx-auto px-4 py-8 flex-1 space-y-6">
        <div className="flex items-center justify-between">
          <div>
            <h2 className="text-lg font-bold text-white flex items-center gap-2">
              <Layers className="w-4 h-4 text-emerald-400" />
              <span>பாடத்திட்ட துணைத்தலைப்புகள் ({topics.length})</span>
            </h2>
            <p className="text-xs text-slate-400">Click any subtopic to view exam weightage, textbook citations, and 2 free sample questions.</p>
          </div>
        </div>

        <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
          {topics.map((t, idx) => (
            <Link
              key={t.topic_slug}
              href={`/tnpsc/${subjectSlug}/${t.topic_slug}`}
              className="group p-4 rounded-xl bg-slate-900 border border-slate-800 hover:border-emerald-500/60 transition-all flex flex-col justify-between"
            >
              <div>
                <div className="flex items-center justify-between text-[11px] text-slate-400 mb-1.5">
                  <span className="font-bold text-emerald-400">Unit #{t.unit_number || idx + 1}</span>
                  <span className="text-slate-500">{t.chapter_title_en || 'Syllabus Chapter'}</span>
                </div>
                <h3 className="font-bold text-sm text-white group-hover:text-emerald-400 transition-colors">
                  {t.title_ta}
                </h3>
                <p className="text-xs text-slate-400 font-medium mt-0.5">
                  {t.title_en}
                </p>
              </div>

              <div className="pt-3 mt-3 border-t border-slate-800/80 flex items-center justify-between text-xs text-emerald-400 font-bold group-hover:translate-x-1 transition-transform">
                <span>ஆய்வு & மாதிரி வினாக்கள்</span>
                <ArrowRight className="w-3.5 h-3.5" />
              </div>
            </Link>
          ))}
        </div>
      </main>

      {/* Footer */}
      <footer className="border-t border-slate-800 bg-slate-950 py-6 text-center text-xs text-slate-500">
        <p>© 2026 One Percent Aspirant — Built for Tamil Nadu & Puducherry Civil Service Aspirants.</p>
      </footer>
    </div>
  );
}
