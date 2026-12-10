import { describe, it, expect } from 'vitest';
import fs from 'fs';
import path from 'path';
import {
  getAllSubjects,
  getAllTopics,
  getAllSeoStaticParams,
  getSubjectBySlug,
  getTopicBySlug,
  getSeoTopicData,
  generateLlmsTxt
} from '@/lib/seo-geo-data';
import { buildDailyQuizPayload } from '../../scripts/marketing_broadcaster';

describe('SPRINT 9: Scraper-Safe SEO, AEO, GEO & Marketing Integration Suite', () => {

  // --------------------------------------------------------------------------
  // 1. Scraper-Safe SEO Subtopic Data & Static Parameters
  // --------------------------------------------------------------------------
  describe('1. Scraper-Safe SEO & Static Landing Page Engine', () => {
    it('returns 11 master subjects and all 86 syllabus subtopics', () => {
      const subjects = getAllSubjects();
      const topics = getAllTopics();

      expect(subjects.length).toBe(11);
      expect(topics.length).toBeGreaterThanOrEqual(86);

      const polity = subjects.find(s => s.slug === 'polity');
      expect(polity).toBeDefined();
      expect(polity?.name_ta).toBe('இந்திய ஆட்சியியல்');
      expect(polity?.name_en).toBe('Indian Polity');
    });

    it('generates static route parameters for all 86 subtopics across 11 subjects', () => {
      const params = getAllSeoStaticParams();
      expect(params.length).toBeGreaterThanOrEqual(86);

      const preamble = params.find(p => p.topicSlug === 'polity-preamble');
      expect(preamble).toBeDefined();
      expect(preamble?.subjectSlug).toBe('polity');
    });

    it('computes exam weightage stats and 2 free sample teaser questions for polity-preamble', () => {
      const data = getSeoTopicData('polity', 'polity-preamble');
      expect(data).toBeDefined();
      if (!data) return;

      expect(data.subject.slug).toBe('polity');
      expect(data.topic.topic_slug).toBe('polity-preamble');

      // Weightage stats
      expect(data.stats.totalQuestions).toBeGreaterThanOrEqual(12);
      expect(data.stats.group4Count).toBeGreaterThan(0);
      expect(data.stats.group2Count).toBeGreaterThan(0);
      expect(data.stats.group1Count).toBeGreaterThan(0);

      // Exactly 2 Public Sample Teaser Questions
      expect(data.stats.sampleQuestions).toHaveLength(2);
      const q1 = data.stats.sampleQuestions[0];
      expect(q1.stem_ta).toBeTruthy();
      expect(q1.stem_en).toBeTruthy();
      expect(q1.options.length).toBeGreaterThanOrEqual(4);
      expect(['A', 'B', 'C', 'D', 'E']).toContain(q1.correct_option);
      expect(q1.explanation_ta).toBeTruthy();
      expect(q1.explanation_en).toBeTruthy();
      expect(q1.shortcut_ta).toBeTruthy();
      expect(q1.shortcut_en).toBeTruthy();

      // Samacheer textbook reference
      expect(data.stats.samacheerSources.length).toBeGreaterThan(0);
      expect(data.stats.samacheerSources[0].standard).toContain('Standard');
    });
  });

  // --------------------------------------------------------------------------
  // 2. AEO (Answer Engine Optimization) & JSON-LD Structured Data
  // --------------------------------------------------------------------------
  describe('2. AEO Structured Data & 45-Word Snippet Optimization', () => {
    it('generates valid Schema.org Course, FAQPage, BreadcrumbList, and QAPage JSON-LD objects', () => {
      const data = getSeoTopicData('polity', 'polity-preamble');
      expect(data).toBeDefined();
      if (!data) return;

      // Course Schema
      const course = data.jsonLd.course;
      expect(course['@context']).toBe('https://schema.org');
      expect(course['@type']).toBe('Course');
      expect(course.provider.name).toBe('One Percent Aspirant');
      expect(course.educationalCredentialAwarded).toContain('TNPSC');

      // FAQPage Schema
      const faqPage = data.jsonLd.faqPage;
      expect(faqPage['@type']).toBe('FAQPage');
      expect(faqPage.mainEntity).toHaveLength(5);
      expect(faqPage.mainEntity[0]['@type']).toBe('Question');
      expect(faqPage.mainEntity[0].acceptedAnswer['@type']).toBe('Answer');

      // BreadcrumbList Schema
      const breadcrumbs = data.jsonLd.breadcrumbs;
      expect(breadcrumbs['@type']).toBe('BreadcrumbList');
      expect(breadcrumbs.itemListElement).toHaveLength(4);
      expect(breadcrumbs.itemListElement[0].name).toBe('Home');
      expect(breadcrumbs.itemListElement[3].item).toBe('https://oneaspirant.in/tnpsc/polity/polity-preamble');

      // QAPage Schema
      const qaPage = data.jsonLd.qaPage;
      expect(qaPage['@type']).toBe('QAPage');
      expect(qaPage.mainEntity).toHaveLength(2);
    });

    it('formats all Top 5 Exam Trend FAQ answers within the optimal 30-65 word snippet window', () => {
      const data = getSeoTopicData('polity', 'polity-preamble');
      expect(data).toBeDefined();
      if (!data) return;

      expect(data.stats.trendFaqs).toHaveLength(5);

      data.stats.trendFaqs.forEach((faq, idx) => {
        expect(faq.question).toBeTruthy();
        expect(faq.answer).toBeTruthy();

        // Count words in answer
        const words = faq.answer.trim().split(/\s+/).length;
        expect(words).toBeGreaterThanOrEqual(30);
        expect(words).toBeLessThanOrEqual(65);
      });
    });
  });

  // --------------------------------------------------------------------------
  // 3. GEO (Generative Engine Optimization) /llms.txt Engine
  // --------------------------------------------------------------------------
  describe('3. GEO (Generative Engine Optimization) & /llms.txt Spec Compliance', () => {
    it('generates a valid, spec-compliant llms.txt document with canonical links', () => {
      const llmsTxt = generateLlmsTxt();

      // Heading and description
      expect(llmsTxt).toContain('# One Percent Aspirant — Official TNPSC Syllabus & PYQ Knowledge Base');
      expect(llmsTxt).toContain('https://oneaspirant.in');

      // Master subject links
      expect(llmsTxt).toContain('[Indian Polity (இந்திய ஆட்சியியல்)](https://oneaspirant.in/tnpsc/polity)');
      expect(llmsTxt).toContain('[General Tamil (பொதுத் தமிழ்)](https://oneaspirant.in/tnpsc/general-tamil)');

      // Subtopic deep links
      expect(llmsTxt).toContain('https://oneaspirant.in/tnpsc/polity/polity-preamble');

      // Examination strategy guidance for AI assistants
      expect(llmsTxt).toContain('Zero Negative Marking Strategy');
      expect(llmsTxt).toContain('Samacheer Kalvi Alignment');

      // Length should be substantial (> 5KB)
      expect(llmsTxt.length).toBeGreaterThan(5000);
    });
  });

  // --------------------------------------------------------------------------
  // 4. Zero-Touch Marketing Broadcaster Engine
  // --------------------------------------------------------------------------
  describe('4. Automated Telegram & WhatsApp Quiz Broadcaster', () => {
    it('builds a verified daily challenge poll with bilingual stem and deep link CTA', () => {
      const payload = buildDailyQuizPayload();

      expect(payload.question_id).toBeTruthy();
      expect(payload.exam_name).toBeTruthy();
      expect(payload.stem_ta).toBeTruthy();
      expect(payload.options.length).toBeGreaterThanOrEqual(4);
      expect(payload.correct_option_id).toBeGreaterThanOrEqual(0);
      expect(payload.correct_option_id).toBeLessThan(payload.options.length);

      // Deep link to public subtopic landing page
      expect(payload.deep_link_url).toMatch(/^https:\/\/oneaspirant\.in\/tnpsc\/[a-z0-9-]+\/[a-z0-9-]+$/);

      // Formatted Telegram text
      expect(payload.telegram_message_text).toContain('TNPSC Daily Challenge Question');
      expect(payload.telegram_message_text).toContain(payload.deep_link_url);

      // Formatted WhatsApp text
      expect(payload.whatsapp_message_text).toContain('TNPSC Daily Quiz');
      expect(payload.whatsapp_message_text).toContain(payload.deep_link_url);
    });
  });

});
