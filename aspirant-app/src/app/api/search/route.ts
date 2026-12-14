import { NextRequest, NextResponse } from 'next/server';
import seedData from '@/data/seed-data.json';
import { SyllabusTopic, Question, TopicStudyPillars } from '@/types';

// Tanglish & Common Keyword Expansion Synonym Map for TNPSC Aspirants
const TANGLISH_SYNONYM_MAP: Record<string, string[]> = {
  'panchayat': ['பஞ்சாயத்து', 'ஊராட்சி', 'panchayat', '73rd amendment'],
  'panchayathu': ['பஞ்சாயத்து', 'ஊராட்சி', 'panchayat'],
  'kootu vatti': ['கூட்டு வட்டி', 'compound interest', 'வட்டி'],
  'thani vatti': ['தனி வட்டி', 'simple interest', 'வட்டி'],
  'mukavurai': ['முகவுரை', 'preamble', 'socialist', 'secular'],
  'mugavurai': ['முகவுரை', 'preamble'],
  'arasanamaipu': ['அரசியலமைப்பு', 'constitution', 'polity'],
  'araciyal': ['ஆட்சியியல்', 'அரசியல்', 'polity'],
  'vidhi': ['விதி', 'சரத்து', 'article'],
  'sarathu': ['சரத்து', 'விதி', 'article'],
  'article 356': ['356', 'குடியரசுத் தலைவர் ஆட்சி', 'மாநில நெருக்கடி', 'state emergency', 'article 356'],
  'article 352': ['352', 'தேசிய நெருக்கடி', 'national emergency'],
  'article 360': ['360', 'நிதி நெருக்கடி', 'financial emergency'],
  'neethimandram': ['நீதிமன்றம்', 'judiciary', 'supreme court', 'high court'],
  'kudiyarasu': ['குடியரசு', 'president', 'republic'],
  'alavugal': ['அளவீடுகள்', 'measurements', 'units', 'physics'],
  'harappa': ['ஹரப்பா', 'ஹロッパ', 'சிந்து சமவெளி', 'harappan', 'indus'],
  'santhu': ['சந்து இலக்கியம்', 'வாயில் இலக்கியம்', 'தூது'],
  'root words': ['வேர்ச்சொல்', 'வினைமுற்று', 'வினையெச்சம்', 'இலக்கணம்']
};

function normalizeQuery(q: string): string[] {
  const lower = q.toLowerCase().trim();
  const searchTerms = new Set<string>();
  searchTerms.add(lower);

  // Check Tanglish dictionary expansions
  for (const [tanglish, expansions] of Object.entries(TANGLISH_SYNONYM_MAP)) {
    if (lower.includes(tanglish)) {
      expansions.forEach(exp => searchTerms.add(exp.toLowerCase()));
    }
  }

  // Also split query into individual words
  const words = lower.split(/\s+/).filter(w => w.length >= 2);
  words.forEach(w => searchTerms.add(w));

  return Array.from(searchTerms);
}

export async function GET(request: NextRequest) {
  try {
    const { searchParams } = new URL(request.url);
    const rawQuery = searchParams.get('q') || '';
    const typeFilter = searchParams.get('type') || 'all'; // 'all' | 'topics' | 'questions' | 'concepts'
    const limit = Math.min(parseInt(searchParams.get('limit') || '10', 10), 20);

    if (!rawQuery.trim() || rawQuery.trim().length < 2) {
      return NextResponse.json({
        success: true,
        query: rawQuery,
        total_results: 0,
        results: {
          topics: [],
          questions: [],
          concepts: []
        }
      });
    }

    const queryTerms = normalizeQuery(rawQuery);

    const allTopics = (seedData.topics || []) as SyllabusTopic[];
    const allQuestions = (seedData.questions || []) as Question[];
    const allPillars = (seedData.pillars || []) as TopicStudyPillars[];

    // 1. Search Topics
    let matchedTopics: any[] = [];
    if (typeFilter === 'all' || typeFilter === 'topics') {
      matchedTopics = allTopics
        .map(t => {
          let score = 0;
          const text = `${t.title_ta} ${t.title_en} ${t.chapter_title_ta} ${t.chapter_title_en} ${t.topic_slug}`.toLowerCase();
          for (const term of queryTerms) {
            if (text.includes(term)) {
              score += term.length >= 4 ? 3 : 1;
            }
          }
          return { topic: t, score };
        })
        .filter(item => item.score > 0)
        .sort((a, b) => b.score - a.score)
        .slice(0, limit)
        .map(item => ({
          id: item.topic.id,
          topic_slug: item.topic.topic_slug,
          title_ta: item.topic.title_ta,
          title_en: item.topic.title_en,
          chapter_title_ta: item.topic.chapter_title_ta,
          chapter_title_en: item.topic.chapter_title_en,
          subject_id: item.topic.subject_id,
          question_count: item.topic.question_counts?.total || 10,
          relevance_score: item.score
        }));
    }

    // 2. Search Questions (Safe metadata only, no raw answer leakage)
    let matchedQuestions: any[] = [];
    if (typeFilter === 'all' || typeFilter === 'questions') {
      matchedQuestions = allQuestions
        .map(q => {
          let score = 0;
          const stemTa = (q.question_stem_ta || '').toLowerCase();
          const stemEn = (q.question_stem_en || '').toLowerCase();
          const topicSlug = (q.topic_slug || '').toLowerCase();

          for (const term of queryTerms) {
            if (stemTa.includes(term) || stemEn.includes(term)) {
              score += 4;
            }
            if (topicSlug.includes(term)) {
              score += 2;
            }
          }

          if (q.duplicate_cluster_id || (q.asked_count && q.asked_count > 1)) {
            score += 1; // Prioritize repeated PYQs
          }

          return { question: q, score };
        })
        .filter(item => item.score > 0)
        .sort((a, b) => b.score - a.score)
        .slice(0, limit)
        .map(item => ({
          id: item.question.id,
          question_number: item.question.question_number,
          exam_name: item.question.exam_name || item.question.exam_id,
          topic_slug: item.question.topic_slug,
          subject_slug: item.question.subject_slug,
          difficulty_tier: item.question.difficulty_tier,
          has_diagram: item.question.has_diagram,
          stem_ta: item.question.question_stem_ta.slice(0, 140),
          stem_en: item.question.question_stem_en.slice(0, 140),
          is_repeated: Boolean(item.question.duplicate_cluster_id || (item.question.asked_count && item.question.asked_count > 1)),
          repeated_in: item.question.repeated_in || item.question.duplicate_exam_names || [],
          relevance_score: item.score
        }));
    }

    // 3. Search Concepts & Formulas (Pillar 4 and Pillar 2)
    let matchedConcepts: any[] = [];
    if (typeFilter === 'all' || typeFilter === 'concepts') {
      matchedConcepts = allPillars
        .map(p => {
          let score = 0;
          const concepts = `${p.pillar_4_essential_concepts_md || ''} ${p.pillar_2_notes_md || ''}`.toLowerCase();
          for (const term of queryTerms) {
            if (concepts.includes(term)) {
              score += 2;
            }
          }
          return { pillar: p, score };
        })
        .filter(item => item.score > 0)
        .sort((a, b) => b.score - a.score)
        .slice(0, limit)
        .map(item => {
          const rawMd = item.pillar.pillar_4_essential_concepts_md || item.pillar.pillar_2_notes_md || '';
          const snippet = rawMd.slice(0, 160).replace(/[#*`]/g, '');
          return {
            topic_slug: item.pillar.topic_slug,
            language_code: item.pillar.language_code,
            snippet: snippet.trim() + '...',
            relevance_score: item.score
          };
        });
    }

    const totalResults = matchedTopics.length + matchedQuestions.length + matchedConcepts.length;

    return NextResponse.json({
      success: true,
      query: rawQuery,
      total_results: totalResults,
      results: {
        topics: matchedTopics,
        questions: matchedQuestions,
        concepts: matchedConcepts
      }
    });
  } catch (error: any) {
    console.error('[search] failed:', error?.message);
    return NextResponse.json(
      {
        success: false,
        error: 'SEARCH_FAILED',
        message: 'Search execution failed'
      },
      { status: 500 }
    );
  }
}
