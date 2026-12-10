import { test, expect } from '@playwright/test';

test.describe('SPRINT 9: Scraper-Safe SEO, AEO (Answer Engine) & GEO E2E Suite', () => {

  // --------------------------------------------------------------------------
  // FLOW 9a: Public Subtopic SEO Landing Page, Weightage Table & Sample Teasers
  // --------------------------------------------------------------------------
  test('Flow 9a: Public Subtopic page renders server-side weightage table, 2 sample questions & ContentShield CTA', async ({ page }) => {
    await page.goto('/tnpsc/polity/polity-preamble');

    // 1. Verify Header & Breadcrumbs
    await expect(page.locator('h1')).toContainText('அரசியலமைப்பின் முகப்புரை');
    await expect(page.locator('text=Preamble to the Constitution').first()).toBeVisible();

    const breadcrumbs = page.locator('nav[aria-label="Breadcrumb"]');
    await expect(breadcrumbs).toBeVisible();
    await expect(breadcrumbs.locator('text=Home')).toBeVisible();
    await expect(breadcrumbs.locator('text=TNPSC Preparation')).toBeVisible();
    await expect(breadcrumbs.locator('text=Indian Polity')).toBeVisible();

    // 2. Verify Subtopic Exam Weightage Table
    const weightageTable = page.locator('table');
    await expect(weightageTable).toBeVisible();
    await expect(weightageTable.locator('text=TNPSC Group 4')).toBeVisible();
    await expect(weightageTable.locator('text=TNPSC Group 2 / 2A')).toBeVisible();
    await expect(weightageTable.locator('text=TNPSC Group 1')).toBeVisible();

    // 3. Verify Samacheer Textbook Reference Citation Box
    await expect(page.locator('text=அதிகாரப்பூர்வ சமச்சீர் கல்வி ஆதார நூல்கள்')).toBeVisible();
    await expect(page.locator('text=10th Standard').first()).toBeVisible();

    // 4. Verify 2 Free Sample Teaser Questions Render
    const sampleQuestions = page.locator('article[id^="q-"]');
    await expect(sampleQuestions).toHaveCount(2);

    // Verify Sample Question #1 Content
    const q1 = sampleQuestions.first();
    await expect(q1.locator('text=மாதிரி வினா #1')).toBeVisible();
    await expect(q1.locator('text=அதிகாரப்பூர்வ தீர்வு விளக்கம்')).toBeVisible();
    await expect(q1.locator('text=10s குறுக்குவழி:')).toBeVisible();

    // 5. Verify ContentShield Protected Full Arena Callout Banner & Deep-Link CTA
    const ctaBanner = page.locator('section[aria-label="Protected Full Arena Callout"]');
    await expect(ctaBanner).toBeVisible();
    await expect(ctaBanner.locator('text=மீதமுள்ள 95% வினாக்கள் பாதுகாப்பு வளையத்தில் உள்ளன')).toBeVisible();

    const practiceAllBtn = page.locator('#cta-practice-all-questions');
    await expect(practiceAllBtn).toBeVisible();
    const href = await practiceAllBtn.getAttribute('href');
    expect(href).toContain('/?subject=polity&topic=polity-preamble&tab=practice');
  });

  // --------------------------------------------------------------------------
  // FLOW 9b: AEO Top 5 Exam Trend FAQs & Schema.org JSON-LD Verification
  // --------------------------------------------------------------------------
  test('Flow 9b: Top 5 Exam Trend FAQs and Schema.org JSON-LD scripts are injected for rich snippets', async ({ page }) => {
    await page.goto('/tnpsc/polity/polity-preamble');

    // 1. Verify Top 5 Exam Trend FAQs Section
    const faqSection = page.locator('section[aria-labelledby="faq-heading"]');
    await expect(faqSection).toBeVisible();
    await expect(faqSection.locator('text=Top 5 Exam Trend FAQs')).toBeVisible();

    // 2. Assert all 5 FAQ Accordions exist
    const faqDetails = faqSection.locator('details');
    await expect(faqDetails).toHaveCount(5);

    // Expand the second FAQ and verify content
    const secondFaq = faqDetails.nth(1);
    await secondFaq.locator('summary').click();
    await expect(secondFaq.locator('text=TNPSC Group 4 and Group 2/2A')).toBeVisible();

    // 3. Verify Schema.org JSON-LD Script Injection
    const jsonLdScripts = page.locator('script[type="application/ld+json"]');
    const count = await jsonLdScripts.count();
    expect(count).toBeGreaterThanOrEqual(4);

    const schemaTypes: string[] = [];
    for (let i = 0; i < count; i++) {
      const content = await jsonLdScripts.nth(i).textContent();
      if (content) {
        try {
          const parsed = JSON.parse(content);
          if (parsed['@type']) schemaTypes.push(parsed['@type']);
        } catch {
          // ignore
        }
      }
    }

    expect(schemaTypes).toContain('Course');
    expect(schemaTypes).toContain('FAQPage');
    expect(schemaTypes).toContain('BreadcrumbList');
    expect(schemaTypes).toContain('QAPage');
  });

  // --------------------------------------------------------------------------
  // FLOW 9c: Main Hub Directory, Robots & LLMs.txt Accessibility
  // --------------------------------------------------------------------------
  test('Flow 9c: Master Hub directory, robots.txt, and GEO /api/llms endpoints respond cleanly', async ({ page, request }) => {
    // 1. Navigate to /tnpsc Main Hub
    await page.goto('/tnpsc');
    await expect(page.locator('h1')).toContainText('TNPSC Master Syllabus & Exam Weightage Hub');
    await expect(page.locator('text=11 Master Subjects')).toBeVisible();
    await expect(page.locator('text=86 Curated Subtopics')).toBeVisible();

    // 2. Verify Subject Navigation Card links to /tnpsc/polity
    const polityCard = page.locator('a[href="/tnpsc/polity"]');
    await expect(polityCard).toBeVisible();
    await polityCard.click();
    await expect(page).toHaveURL(/\/tnpsc\/polity/);
    await expect(page.locator('h1:has-text("இந்திய ஆட்சியியல்")')).toBeVisible({ timeout: 5000 });

    // 3. Verify GEO /api/llms Endpoint
    const llmsRes = await request.get('/api/llms');
    expect(llmsRes.status()).toBe(200);
    expect(llmsRes.headers()['content-type']).toContain('text/plain');
    const llmsText = await llmsRes.text();
    expect(llmsText).toContain('# One Percent Aspirant — Official TNPSC Syllabus & PYQ Knowledge Base');
    expect(llmsText).toContain('https://oneaspirant.in/tnpsc/polity/polity-preamble');

    // 4. Verify /robots.txt
    const robotsRes = await request.get('/robots.txt');
    expect(robotsRes.status()).toBe(200);
    const robotsText = await robotsRes.text();
    expect(robotsText.toLowerCase()).toContain('sitemap: https://oneaspirant.in/sitemap.xml');
  });

});
