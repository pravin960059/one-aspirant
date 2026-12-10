import { test, expect } from '@playwright/test';

test.describe('SPRINT 8: Vector Search, Repeated PYQ Comparison & AI Doubt Drawer E2E', () => {

  // --------------------------------------------------------------------------
  // FLOW 8a: Repeated PYQ Badge & Cross-Year Comparison Modal
  // --------------------------------------------------------------------------
  test('Flow 8a: Question Card displays Repeated PYQ badge and opens cross-year comparison modal', async ({ page }) => {
    await page.goto('/');

    // 1. Switch to General Tamil subject (which contains verified repeated questions Q13 & Q32)
    const tamilSubj = page.locator('button:has-text("பொதுத் தமிழ்"), button:has-text("General Tamil")').first();
    await expect(tamilSubj).toBeVisible({ timeout: 10000 });
    await tamilSubj.click();

    // Wait for General Tamil topic workspace to load
    await expect(page.locator('h1').first()).toBeVisible({ timeout: 10000 });

    // 2. Switch to Practice Arena (Tab 5)
    const practiceTab = page.locator('button:has-text("5. பயிற்சி அரங்கம்"), button:has-text("5. Test Hub"), button:has-text("Practice Arena")').first();
    await expect(practiceTab).toBeVisible({ timeout: 10000 });
    await practiceTab.click();

    // Wait for the practice card to hydrate
    await expect(page.locator('text=/Q \\d+ of \\d+/').first()).toBeVisible({ timeout: 10000 });

    // 3. Navigate through questions to find Repeated PYQ banner (e.g. Q13)
    const nextBtn = page.locator('button:has-text("அடுத்த வினா"), button:has-text("Next Question")').first();

    let foundRepeated = false;
    for (let i = 0; i < 20; i++) {
      if (await page.locator('#repeated-pyq-banner').isVisible()) {
        foundRepeated = true;
        break;
      }
      if (await nextBtn.isEnabled()) {
        await nextBtn.click();
        await page.waitForTimeout(150);
      }
    }

    expect(foundRepeated).toBe(true);

    // 4. Verify Repeated PYQ Banner Elements
    const banner = page.locator('#repeated-pyq-banner');
    await expect(banner).toBeVisible();
    await expect(banner.locator('text=Repeated PYQ')).toBeVisible();

    // 5. Click "Compare (ஒப்பிடுக)" button
    const compareBtn = page.locator('#compare-pyq-button');
    await expect(compareBtn).toBeVisible();
    await compareBtn.click();

    // 6. Assert PyqCompareModal displays comparison analysis
    await expect(page.locator('text=Cross-Year Repeated PYQ Analysis')).toBeVisible({ timeout: 5000 });
    await expect(page.locator('text=Appeared In Official Exams:')).toBeVisible();
    await expect(page.locator('text=Current Question').first()).toBeVisible();
    await expect(page.locator('text=Variant Appearances in Other Exams:')).toBeVisible();

    // 7. Dismiss Modal
    const dismissBtn = page.locator('button:has-text("Understood"), button:has-text("புரிந்தது")').first();
    await dismissBtn.click();
    await expect(page.locator('text=Cross-Year Repeated PYQ Analysis')).not.toBeVisible();
  });

  // --------------------------------------------------------------------------
  // FLOW 8b: Hybrid Bilingual Search Bar & Command Palette (Ctrl+K)
  // --------------------------------------------------------------------------
  test('Flow 8b: Top Navbar Search opens instant Ctrl+K palette and filters bilingual topics & questions', async ({ page }) => {
    await page.goto('/');

    // 1. Verify and Click Global Search Trigger in Navbar using retry-on-hydrate
    const searchTrigger = page.locator('#global-search-trigger');
    await expect(searchTrigger).toBeVisible({ timeout: 10000 });

    await expect(async () => {
      await searchTrigger.click();
      await expect(page.locator('#search-command-palette')).toBeVisible({ timeout: 1500 });
    }).toPass({ timeout: 10000 });

    const palette = page.locator('#search-command-palette');
    await expect(palette.locator('text=Popular High-Yield Aspirant Searches:')).toBeVisible();

    // 2. Search for Tamil term "கூட்டு வட்டி" (Compound Interest)
    const searchInput = palette.locator('input[type="text"]');
    await searchInput.fill('கூட்டு வட்டி');

    // Verify search results display matched questions
    await expect(palette.locator('text=PYQ Question Bank (Practice Arena)')).toBeVisible({ timeout: 8000 });
    await expect(palette.locator('text=கூட்டு வட்டி').first()).toBeVisible();

    // 3. Search for English term "Preamble"
    await searchInput.fill('Preamble');
    await expect(palette.locator('text=Syllabus Topics & Subtopics')).toBeVisible({ timeout: 8000 });

    // 4. Click matched topic to navigate
    const topicResult = palette.locator('button:has-text("Preamble"), button:has-text("முகவுரை")').first();
    await expect(topicResult).toBeVisible();
    await topicResult.click();

    // Verify palette closed and topic selected in the app
    await expect(palette).not.toBeVisible();
    await expect(page.locator('text=முகப்புரை').or(page.locator('text=முகவுரை')).or(page.locator('text=Preamble')).first()).toBeVisible({ timeout: 10000 });
  });

  // --------------------------------------------------------------------------
  // FLOW 8c: Globally Cached "Ask AI Mentor" Doubt Drawer
  // --------------------------------------------------------------------------
  test('Flow 8c: Answer explanation includes Ask AI Mentor drawer with zero-cost cached breakdowns', async ({ page }) => {
    await page.goto('/');

    // 1. Switch to Practice Arena
    const practiceTab = page.locator('button:has-text("பயிற்சி அரங்கம்"), button:has-text("Practice Arena"), button:has-text("Practice Hub")').first();
    await expect(practiceTab).toBeVisible({ timeout: 10000 });
    await practiceTab.click();

    // 2. Select Option inside question card to trigger answer reveal and explanation card
    const optionA = page.locator('div.space-y-2\\.5 button').first();
    await expect(optionA).toBeVisible({ timeout: 8000 });
    await optionA.click();

    // 3. Verify Official Explanation card appears with Ask AI Mentor button
    const askAiBtn = page.locator('#ask-ai-mentor-btn');
    await expect(askAiBtn).toBeVisible({ timeout: 8000 });
    await askAiBtn.click();

    // 4. Verify AI Doubt Drawer is open
    const drawer = page.locator('#ai-doubt-drawer');
    await expect(drawer).toBeVisible({ timeout: 5000 });
    await expect(drawer.locator('text=Ask AI Mentor (சந்தேகம் கேள்)')).toBeVisible();

    // 5. Click "எளிய தமிழில் விளக்கம்" prompt preset
    const simpleTamilBtn = drawer.locator('button:has-text("எளிய தமிழில் விளக்கம்")');
    await expect(simpleTamilBtn).toBeVisible();
    await simpleTamilBtn.click();

    // Verify AI explanation renders with Cache or Gemini badge
    await expect(
      drawer.locator('text=Global Mentor Cache').or(drawer.locator('text=Gemini Flash-Lite')).or(drawer.locator('text=Simple Tamil Breakdown')).or(drawer.locator('text=எளிய தமிழ் விளக்கம்')).first()
    ).toBeVisible({ timeout: 10000 });

    // 6. Click "10s குறுக்குவழி யுக்தி" shortcut preset
    const shortcutBtn = drawer.locator('button:has-text("10s குறுக்குவழி யுக்தி")');
    await shortcutBtn.click();

    await expect(
      drawer.locator('text=10-Second Speed Elimination Steps').or(drawer.locator('text=குறுக்குவழி')).first()
    ).toBeVisible({ timeout: 10000 });

    // 7. Close Drawer
    const closeBtn = drawer.locator('button:has(svg.lucide-x)').first();
    await closeBtn.click();
    await expect(drawer).not.toBeVisible();
  });

});
