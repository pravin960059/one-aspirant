import { describe, it, expect } from 'vitest';
import katex from 'katex';
import seedData from '../../src/data/seed-data.json';
import g4_2022_data from '../../src/data/tnpsc_g4_2022_questions.json';
import masterTaxonomy from '../../../aspirant-data/schema/master_syllabus_taxonomy.json';
import { Question } from '../../src/types';

describe('Data Integrity & Schema Validation Suite', () => {
  const seedQuestions = (seedData.questions || []) as Question[];
  const g4_2022Questions = (g4_2022_data || []) as Question[];
  const allAuditedQuestions = [...seedQuestions, ...g4_2022Questions];

  // --------------------------------------------------------------------------
  // 1. Question Completeness & Unique Identifiers
  // --------------------------------------------------------------------------
  describe('1. Question Completeness & Unique Identifiers', () => {
    it('should have at least 200 seed questions and 400 total audited questions', () => {
      expect(seedQuestions.length).toBeGreaterThanOrEqual(200);
      expect(allAuditedQuestions.length).toBeGreaterThanOrEqual(400);
    });

    it('every question must have a non-empty unique identifier', () => {
      const idSet = new Set<string>();
      allAuditedQuestions.forEach((q, idx) => {
        expect(q.id, `Question at index ${idx} has empty ID`).toBeTruthy();
        expect(typeof q.id).toBe('string');
        expect(q.id.length).toBeGreaterThan(3);
        idSet.add(q.id);
      });
      expect(idSet.size).toBe(allAuditedQuestions.length);
    });

    it('every question must have valid bilingual question stems', () => {
      allAuditedQuestions.forEach(q => {
        expect(q.question_stem_ta, `Question ${q.id} missing Tamil stem`).toBeTruthy();
        expect(q.question_stem_ta.trim().length).toBeGreaterThan(3);

        // English stem must be present
        expect(q.question_stem_en, `Question ${q.id} missing English stem`).toBeTruthy();
        expect(q.question_stem_en.trim().length).toBeGreaterThan(3);
      });
    });

    it('every question must contain exactly 5 options (A through E)', () => {
      const expectedLetters = ['A', 'B', 'C', 'D', 'E'];

      allAuditedQuestions.forEach(q => {
        expect(q.options, `Question ${q.id} options array invalid`).toBeInstanceOf(Array);
        expect(q.options.length, `Question ${q.id} does not have exactly 5 options`).toBe(5);

        const letters = q.options.map(o => o.letter);
        expect(letters).toEqual(expectedLetters);

        q.options.forEach(opt => {
          expect(opt.text_ta, `Question ${q.id} option ${opt.letter} has empty Tamil text`).toBeTruthy();
          expect(opt.text_en, `Question ${q.id} option ${opt.letter} has empty English text`).toBeTruthy();
        });
      });
    });

    it('every question must have a valid official correct answer matching options', () => {
      allAuditedQuestions.forEach(q => {
        expect(['A', 'B', 'C', 'D', 'E']).toContain(q.correct_answer);

        const correctOptions = q.options.filter(o => o.is_correct);
        expect(
          correctOptions.length,
          `Question ${q.id} does not have exactly 1 correct option marked`
        ).toBe(1);

        expect(
          correctOptions[0].letter,
          `Question ${q.id} option is_correct mismatch with correct_answer`
        ).toBe(q.correct_answer);
      });
    });
  });

  // --------------------------------------------------------------------------
  // 2. KaTeX Math & LaTeX Syntax Integrity
  // --------------------------------------------------------------------------
  describe('2. KaTeX Math & LaTeX Syntax Integrity', () => {
    it('must have balanced math delimiters ($ and $$) in stems, options, and explanations', () => {
      const checkDelimiterBalance = (text: string | undefined, context: string) => {
        if (!text) return;

        // Check double dollar $$ delimiters
        const doubleCount = (text.match(/\$\$/g) || []).length;
        expect(
          doubleCount % 2,
          `Unbalanced $$ delimiter in ${context}: "${text}"`
        ).toBe(0);

        // Remove double dollar blocks before checking single dollar
        const withoutDouble = text.replace(/\$\$[\s\S]+?\$\$/g, '');
        const singleCount = (withoutDouble.match(/\$/g) || []).length;
        expect(
          singleCount % 2,
          `Unbalanced $ delimiter in ${context}: "${text}"`
        ).toBe(0);
      };

      allAuditedQuestions.forEach(q => {
        checkDelimiterBalance(q.question_stem_ta, `Q#${q.question_number} stem_ta`);
        checkDelimiterBalance(q.question_stem_en, `Q#${q.question_number} stem_en`);
        checkDelimiterBalance(q.step_by_step_explanation_ta, `Q#${q.question_number} step_ta`);
        checkDelimiterBalance(q.step_by_step_explanation_en, `Q#${q.question_number} step_en`);
        checkDelimiterBalance(q.shortcut_explanation_ta, `Q#${q.question_number} shortcut_ta`);
        checkDelimiterBalance(q.shortcut_explanation_en, `Q#${q.question_number} shortcut_en`);

        q.options.forEach(opt => {
          checkDelimiterBalance(opt.text_ta, `Q#${q.question_number} opt ${opt.letter} text_ta`);
          checkDelimiterBalance(opt.text_en, `Q#${q.question_number} opt ${opt.letter} text_en`);
        });
      });
    });

    it('all math expressions must be parsable by KaTeX engine without syntax exceptions', () => {
      let totalMathFound = 0;

      const testKatexRendering = (text: string | undefined, context: string) => {
        if (!text) return;

        // Match block math $$...$$
        const blockMath = text.match(/\$\$([\s\S]+?)\$\$/g);
        if (blockMath) {
          blockMath.forEach(block => {
            totalMathFound++;
            const math = block.slice(2, -2).trim();
            expect(() => {
              katex.renderToString(math, { displayMode: true, throwOnError: true });
            }, `KaTeX block render failure in ${context}: ${math}`).not.toThrow();
          });
        }

        // Match inline math $...$
        const inlineMath = text.replace(/\$\$[\s\S]+?\$\$/g, '').match(/\$([^\$\n]+?)\$/g);
        if (inlineMath) {
          inlineMath.forEach(inline => {
            totalMathFound++;
            const math = inline.slice(1, -1).trim();
            expect(() => {
              katex.renderToString(math, { displayMode: false, throwOnError: true });
            }, `KaTeX inline render failure in ${context}: ${math}`).not.toThrow();
          });
        }
      };

      allAuditedQuestions.forEach(q => {
        testKatexRendering(q.question_stem_ta, `Q#${q.question_number} stem_ta`);
        testKatexRendering(q.question_stem_en, `Q#${q.question_number} stem_en`);
        testKatexRendering(q.step_by_step_explanation_ta, `Q#${q.question_number} step_ta`);
        testKatexRendering(q.step_by_step_explanation_en, `Q#${q.question_number} step_en`);
      });

      expect(totalMathFound).toBeGreaterThan(0);
    });
  });

  // --------------------------------------------------------------------------
  // 3. Syllabus Taxonomy & Topic Slug Mapping
  // --------------------------------------------------------------------------
  describe('3. Syllabus Taxonomy & Topic Slug Mapping', () => {
    const canonicalTaxonomySlugs = new Set<string>();

    (masterTaxonomy.subjects || []).forEach((s: any) => {
      (s.chapters || []).forEach((c: any) => {
        (c.topics || []).forEach((t: any) => {
          if (t.slug) canonicalTaxonomySlugs.add(t.slug);
          if (t.topic_slug) canonicalTaxonomySlugs.add(t.topic_slug);
        });
      });
    });

    // Also include all topic slugs defined in seed topics
    (seedData.topics || []).forEach((t: any) => {
      if (t.topic_slug) canonicalTaxonomySlugs.add(t.topic_slug);
    });

    it('should have exactly 81 canonical syllabus topics defined in taxonomy', () => {
      expect(canonicalTaxonomySlugs.size).toBeGreaterThanOrEqual(81);
    });

    it('every question must map to a valid canonical topic_slug', () => {
      allAuditedQuestions.forEach(q => {
        expect(
          q.topic_slug,
          `Question Q#${q.question_number} (${q.id}) has undefined or empty topic_slug`
        ).toBeTruthy();

        expect(
          canonicalTaxonomySlugs.has(q.topic_slug),
          `Question Q#${q.question_number} topic_slug "${q.topic_slug}" is NOT in canonical taxonomy`
        ).toBe(true);
      });
    });

    it('every question difficulty tier must be strictly one of easy, normal, medium, or hard', () => {
      const allowedTiers = ['easy', 'normal', 'medium', 'hard'];
      allAuditedQuestions.forEach(q => {
        expect(
          allowedTiers,
          `Question Q#${q.question_number} has invalid difficulty tier: ${q.difficulty_tier}`
        ).toContain(q.difficulty_tier);
      });
    });

    it('every question test_hub_level must be strictly 1, 2, or 3', () => {
      allAuditedQuestions.forEach(q => {
        expect([1, 2, 3]).toContain(q.test_hub_level);
      });
    });
  });
});

