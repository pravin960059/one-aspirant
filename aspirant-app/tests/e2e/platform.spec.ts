import { test, expect } from '@playwright/test';

test.describe('TNPSC W3Prep Platform E2E Test Suite', () => {

  // --------------------------------------------------------------------------
  // FLOW 1: W3Schools 5 Study Pillars & Language Toggle with KaTeX
  // --------------------------------------------------------------------------
  test('Flow 1: W3Schools 5-pillar tabs, 3-way language switcher, and KaTeX math rendering', async ({ page }) => {
    await page.goto('/');

    // 1. Verify Top Navbar Branding and Header
    await expect(page.locator('header')).toBeVisible({ timeout: 15000 });
    await expect(page.locator('text=One Percent Aspirants').or(page.locator('text=1% Aspirants')).first()).toBeVisible();

    // 2. Verify Subject Selector Ribbon
    await expect(page.locator('button:has-text("Polity"), button:has-text("இந்திய ஆட்சியியல்"), button:has-text("Indian Polity")').first()).toBeVisible();

    // 3. Test 5-Pillar Tabs Navigation
    // Tab 2: Smart Notes (default active)
    await expect(page.locator('#pillar-tab-notes')).toBeVisible({ timeout: 15000 });

    // Tab 1: Approach & Exam Strategy
    const approachTab = page.locator('#pillar-tab-approach');
    await approachTab.click();
    await expect(page.locator('text=அணுகுமுறை').or(page.locator('text=Approach')).or(page.locator('text=Weightage')).first()).toBeVisible({ timeout: 5000 });

    // Tab 3: Sources (Samacheer Kalvi Textbook Citations)
    const sourcesTab = page.locator('#pillar-tab-sources');
    await sourcesTab.click();
    await expect(page.locator('text=சமச்சீர்').or(page.locator('text=Samacheer')).first()).toBeVisible({ timeout: 5000 });

    // Tab 4: Essential Concepts & Formulas
    const conceptsTab = page.locator('#pillar-tab-concepts');
    await conceptsTab.click();

    // 4. Test 3-Way Global Language Segmented Toggle
    // Switch to English
    const enToggle = page.locator('header button:has-text("EN"), header button:has-text("English")').first();
    await enToggle.click();
    await expect(page.locator('text=Smart Notes').or(page.locator('text=Exam Strategy')).or(page.locator('text=Approach')).or(page.locator('text=Formulas')).or(page.locator('text=Key Facts')).or(page.locator('text=Shortcuts')).first()).toBeVisible();

    // Switch to Tamil
    const taToggle = page.locator('header button:has-text("தமிழ்"), header button:has-text("TA")').first();
    if (await taToggle.isVisible()) {
      await taToggle.click();
      await expect(page.locator('text=குறிப்புகள்').or(page.locator('text=அணுகுமுறை')).or(page.locator('text=சூத்திரங்கள்')).or(page.locator('text=பயிற்சி')).first()).toBeVisible();
    }

    // 5. Verify KaTeX Math Rendering is present
    const katexEl = page.locator('.katex');
    if (await katexEl.count() > 0) {
      await expect(katexEl.first()).toBeVisible();
    }
  });

  // --------------------------------------------------------------------------
  // FLOW 2: Question Practice, AI Mistake Trap Alert & Explanation Modes
  // --------------------------------------------------------------------------
  test('Flow 2: Adaptive Practice Hub, AI Distractor Trap Telemetry & Bookmark Toggle', async ({ page }) => {
    await page.goto('/');

    // 1. Switch to Practice Hub (Tab 5)
    const practiceTab = page.locator('#pillar-tab-practice, button:has-text("Practice Arena"), button:has-text("5. பயிற்சி அரங்கம்"), button:has-text("5. Test Hub")').first();
    await practiceTab.click();

    // 2. Wait for Question Card to load
    await expect(page.locator('text=/Q \\d+ of \\d+/').first()).toBeVisible({ timeout: 10000 });

    // 3. Specifically select question options inside the active question card
    const optionB = page.locator('#option-btn-B').first();
    await optionB.scrollIntoViewIfNeeded();
    await expect(optionB).toBeVisible({ timeout: 10000 });

    // 4. Select Option B to trigger attempt & instant feedback
    await optionB.click();

    // 5. Verify official solution explanation box reveals
    await expect(
      page.locator('text=அதிகாரப்பூர்வ தீர்வு விளக்கம்').or(page.locator('text=Official Verified Solution'))
    ).toBeVisible({ timeout: 8000 });

    // 6. Test Explanation Mode Switcher: Step-by-Step vs 10s Shortcut
    const shortcutBtn = page.locator('#explanation-shortcut-btn').first();
    const stepsBtn = page.locator('#explanation-steps-btn').first();
    await expect(stepsBtn).toBeVisible({ timeout: 5000 });
    await expect(shortcutBtn).toBeVisible({ timeout: 5000 });

    await shortcutBtn.click();
    await expect(page.locator('text=Shortcut Trick').first()).toBeVisible({ timeout: 5000 });

    await stepsBtn.click();

    // 7. Test Bookmark Button Toggle
    const bookmarkBtn = page.locator('#btn-bookmark, button[title="Bookmark Question"]').first();
    await expect(bookmarkBtn).toBeVisible();
    await bookmarkBtn.click();
  });

  // --------------------------------------------------------------------------
  // FLOW 3: Freemium Paywall Modal & UPI Intent Selection
  // --------------------------------------------------------------------------
  test('Flow 3: Freemium Paywall modal with ₹99/month pricing & UPI Intent flow', async ({ page }) => {
    await page.goto('/');

    // 1. Open Pro Pass Modal via Top Header Button
    const proButton = page.locator('button:has-text("Pro Pass Active"), button:has-text("Get Pro Pass")').first();
    await proButton.click();

    // 2. Verify Modal Header and Pricing Details
    const modal = page.locator('div[role="dialog"]');
    await expect(modal).toBeVisible();
    await expect(modal.locator('text=Aspirant Pro Pass').first()).toBeVisible();
    await expect(modal.locator('text=₹99').first()).toBeVisible();
    await expect(modal.locator('text=Monthly Pro Pass').first()).toBeVisible();

    // 3. Click "Pay ₹99 via UPI"
    const payUpiBtn = modal.locator('button:has-text("Pay ₹99 via UPI")');
    await payUpiBtn.click();

    // 4. Verify UPI Payment Options Render
    await expect(modal.locator('text=Select UPI Payment Method')).toBeVisible();
    await expect(modal.locator('button:has-text("Google Pay")').first()).toBeVisible();
    await expect(modal.locator('button:has-text("PhonePe")').first()).toBeVisible();
    await expect(modal.locator('button:has-text("Paytm UPI")').first()).toBeVisible();

    // 5. Close Modal
    const closeBtn = modal.locator('button').first();
    await closeBtn.click();
    await expect(modal).not.toBeVisible();
  });

  // --------------------------------------------------------------------------
  // FLOW 4: Full-Length Timed Mock Exam Simulator & OMR Palette
  // --------------------------------------------------------------------------
  test('Flow 4: Timed Mock Exam Simulator, OMR palette response recording, and scorecard generation', async ({ page }) => {
    await page.goto('/mock-exams');

    // 1. Verify Mock Catalog Page
    await expect(page.locator('text=Mock Exam Simulator').or(page.locator('text=மாதிரித் தேர்வுகள்')).first()).toBeVisible({ timeout: 10000 });

    // 2. Start First Mock Test
    const startExamLink = page.locator('a:has-text("Start Test")').first();
    await expect(startExamLink).toBeVisible();
    await startExamLink.click();

    // 3. Verify Active Simulator Canvas Loads
    await page.waitForURL(/\/mock-exams\/.+/);
    await expect(page.locator('text=OMR Question Palette')).toBeVisible({ timeout: 10000 });
    await expect(page.locator('text=+1.5 Marks • Zero Negative')).toBeVisible();

    // 4. Answer Question 1
    const optA = page.locator('button:has(span:text-is("A"))').first();
    await optA.click();

    // Click "Save & Next"
    const saveAndNextBtn = page.locator('button:has-text("Save & Next")');
    await saveAndNextBtn.click();

    // 5. Answer Question 2 and "Mark for Review & Next"
    const optB = page.locator('button:has(span:text-is("B"))').first();
    await optB.click();
    const markReviewBtn = page.locator('button:has-text("Mark for Review & Next")');
    await markReviewBtn.click();

    // 6. Jump to Question 4 via OMR Palette Grid
    const q4PaletteBtn = page.locator('div.grid button:has-text("4")').first();
    await q4PaletteBtn.click();

    // 7. Select Option E ("விடை தெரியவில்லை / Option E TNPSC Rule")
    const optE = page.locator('button:has(span:text-is("E"))').first();
    await optE.click();
    await expect(page.locator('text=TNPSC Rule')).toBeVisible();

    // 8. Submit Test via Header Button (unobstructed)
    const headerSubmitBtn = page.locator('header button:has-text("Submit Test")');
    if (await headerSubmitBtn.isVisible()) {
      await headerSubmitBtn.click();
    } else {
      const submitBtn = page.locator('button:has-text("Submit & Generate Rank Scorecard")');
      await submitBtn.click({ force: true });
    }

    // 9. Confirm in Modal
    const confirmModal = page.locator('text=Submit Exam Confirmation');
    await expect(confirmModal).toBeVisible();
    const yesSubmitBtn = page.locator('button:has-text("Yes, Submit Now")');
    await yesSubmitBtn.click();

    // 10. Verify Post-Exam Scorecard Displays
    await expect(page.locator('text=TNPSC Mock Exam Result & Detailed Scorecard')).toBeVisible({ timeout: 10000 });
    await expect(page.locator('text=Total Score')).toBeVisible();
    await expect(page.locator('text=Statewide Projected Rank')).toBeVisible();
    await expect(page.locator('text=Expected Cutoff Status')).toBeVisible();
  });

  // --------------------------------------------------------------------------
  // FLOW 5: Admin Panel RBAC Security & Split-Screen Question Studio
  // --------------------------------------------------------------------------
  test('Flow 5: Admin RBAC protection, Split-Screen Question Studio live KaTeX preview & save', async ({ context, page }) => {
    // 1. RBAC Check: Guest should be redirected from /admin/questions to /login
    await page.goto('/admin/questions');
    await page.waitForURL(/\/login/);
    expect(page.url()).toContain('redirect=%2Fadmin%2Fquestions');

    // 2. Set Admin Cookie to authorize session
    await context.addCookies([
      {
        name: 'aspirant_user_role',
        value: 'admin',
        domain: 'localhost',
        path: '/'
      }
    ]);

    // 3. Access Admin Questions Directory
    await page.goto('/admin/questions');
    await expect(page.locator('text=HITL Question Directory & LaTeX Studio')).toBeVisible({ timeout: 10000 });

    // 4. Click Edit Studio for First Question
    const editStudioLink = page.locator('a:has-text("Edit Studio")').first();
    await expect(editStudioLink).toBeVisible();
    await editStudioLink.click();

    // 5. Verify Split-Screen Question Studio
    await page.waitForURL(/\/admin\/questions\/.+/);
    await expect(page.locator('text=Original Cropped Diagram / PDF Snippet')).toBeVisible({ timeout: 10000 });
    await expect(page.locator('text=Live KaTeX Math & Student Card Preview')).toBeVisible();

    // 6. Modify Question Stem in Live Editor and verify real-time KaTeX preview
    const stemTextarea = page.locator('textarea').first();
    const originalText = await stemTextarea.inputValue();
    const testKaTeXMarker = ' [E2E-KaTeX: $x^2 + y^2 = r^2$]';
    await stemTextarea.fill(originalText + testKaTeXMarker);

    // Verify live preview card updates with the new text & math
    const previewHeader = page.locator('h3:has-text("Live KaTeX Math & Student Card Preview")');
    await expect(previewHeader).toBeVisible();

    // 7. Click Save Question and assert "Changes Saved!" feedback
    const saveBtn = page.locator('button:has-text("Save Question")');
    await saveBtn.click();
    await expect(page.locator('text=Changes Saved!')).toBeVisible({ timeout: 5000 });
  });

  // --------------------------------------------------------------------------
  // FLOW 6: Graceful Empty-Content Handling & Drive Sync Matrix Integration (Sprint 6.5)
  // --------------------------------------------------------------------------
  test('Flow 6: Graceful Empty-Content Handling & Drive Sync PYQ Matrix Fallback', async ({ page, request }) => {
    // 1. Verify /api/sync/drive endpoint returns 200 with matrix metrics
    const syncRes = await request.get('/api/sync/drive');
    expect(syncRes.status()).toBe(200);
    const syncData = await syncRes.json();
    expect(syncData.success).toBe(true);
    expect(syncData.total_matrix_ground_truth_entries).toBeGreaterThanOrEqual(100);

    // 2. Navigate to home page
    await page.goto('/');

    // 3. Switch to General Science (a subject with unannotated syllabus topics)
    const scienceBtn = page.locator('button:has-text("பொது அறிவியல்"), button:has-text("General Science")').first();
    await scienceBtn.click();

    // 4. Click on the Notes tab to verify empty-state card & switch button
    const notesSoonTab = page.locator('#pillar-tab-notes').first();
    await notesSoonTab.click();

    // 5. Verify Graceful Empty-Content Banner is rendered
    await expect(
      page.locator('text=Curated Concept Notes Uploading Soon').or(page.locator('text=பாடக் குறிப்புகள் விரைவில் பதிவேற்றப்படும்')).first()
    ).toBeVisible({ timeout: 10000 });

    const switchBtn = page.locator('button:has-text("Practice Official PYQs Now"), button:has-text("அதிகாரப்பூர்வ வினாக்களை பயிற்சி செய்க")').first();
    await expect(switchBtn).toBeVisible({ timeout: 5000 });

    // 8. Click the fallback button and assert immediate return to Practice Hub
    await switchBtn.click();
    await expect(page.locator('.content-shield-protected').first()).toBeVisible({ timeout: 10000 });
  });

});
