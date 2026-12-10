import { test, expect } from '@playwright/test';

test.describe('Mobile Practice Workspace & UI Suite (One Percent Aspirants)', () => {

  test('1. Mobile Viewport (390x844) enforces Guest Auth limits & renders Practice Hub when logged in', async ({ page, context }) => {
    // A. Guest (Not Logged In) must be redirected from /mock-exams to /login and capped to 3 questions on /
    await page.setViewportSize({ width: 390, height: 844 });
    await page.goto('/mock-exams');
    await expect(page).toHaveURL(/\/login\?redirect=(\/|%2F)mock-exams/);

    await page.goto('/');
    await expect(page.locator('#mastery-login-prompt-btn')).toBeVisible({ timeout: 10000 });
    await page.locator('#pillar-tab-practice').click();
    await expect(page.locator('#guest-unlock-banner')).toBeVisible();

    // Verify Q4 is blurred and shows "Sign in to continue" for Guests
    const q4PaletteBtn = page.locator('button[title="Question #4"]');
    if (await q4PaletteBtn.isVisible()) {
      await q4PaletteBtn.click();
      await expect(page.locator('#guest-blur-gate-overlay')).toBeVisible();
      await expect(page.locator('#guest-blur-gate-overlay')).toContainText('Sign in to continue');
    }

    // B. Log In via session cookies and verify full unlocked workspace
    await context.addCookies([
      { name: 'aspirant_session_token', value: 'test_sess_e2e', domain: 'localhost', path: '/' },
      { name: 'aspirant_user_role', value: 'student_pro', domain: 'localhost', path: '/' }
    ]);
    await page.goto('/');

    // 2. Click active subject in navbar to open subtopics dropdown directly underneath
    const activeSubjectBtn = page.locator('nav[aria-label="Subjects"] button').first();
    await expect(activeSubjectBtn).toBeVisible({ timeout: 10000 });
    await activeSubjectBtn.click();
    const subtopicDropdown = page.locator('#topic-select-dropdown');
    await expect(subtopicDropdown).toBeVisible({ timeout: 5000 });
    await activeSubjectBtn.click(); // toggle close

    // 3. Verify Mastery pill & ^ toggle near the topic title expand topic details
    const masteryBtn = page.locator('#mastery-progress-dropdown-btn');
    await expect(masteryBtn).toBeVisible();
    const detailsToggleBtn = page.locator('#topic-details-toggle-btn');
    await expect(detailsToggleBtn).toBeVisible();
    await detailsToggleBtn.click();
    await expect(page.locator('text=Weightage: 3-4 Qs')).toBeVisible();
    await detailsToggleBtn.click(); // toggle close

    // 4. Verify 5-pillar tabs are rendered
    await expect(page.locator('#pillar-tab-approach')).toBeVisible();
    await expect(page.locator('#pillar-tab-notes')).toBeVisible();
    await expect(page.locator('#pillar-tab-sources')).toBeVisible();
    await expect(page.locator('#pillar-tab-concepts')).toBeVisible();
    await expect(page.locator('#pillar-tab-practice')).toBeVisible();

    // 5. Verify only selected pillar section is visible (switching tabs displays only that section)
    await page.locator('#pillar-tab-notes').click();
    await expect(page.locator('#section-notes')).toBeVisible();
    await expect(page.locator('#section-practice')).not.toBeVisible();

    // 6. Switch to Practice tab and verify Practice Question Card is rendered
    await page.locator('#pillar-tab-practice').click();
    await expect(page.locator('#section-practice')).toBeVisible();
    await expect(page.locator('#section-notes')).not.toBeVisible();
    const questionCard = page.locator('text=TNPSC Group 4 (2024)').or(page.locator('text=Q 1 of')).first();
    await questionCard.scrollIntoViewIfNeeded();
    await expect(questionCard).toBeVisible();
  });

  test('2. Mobile Question Navigation Palette, Option Selection & Solution Walkthrough', async ({ page, context }) => {
    await context.addCookies([
      { name: 'aspirant_session_token', value: 'test_sess_e2e', domain: 'localhost', path: '/' },
      { name: 'aspirant_user_role', value: 'student_pro', domain: 'localhost', path: '/' }
    ]);
    await page.setViewportSize({ width: 390, height: 844 });
    await page.goto('/');

    // Switch to Practice tab
    await page.locator('#pillar-tab-practice').click();

    // 1. Scroll down to Practice Arena Palette
    const paletteHeader = page.locator('text=Question Palette:').or(page.locator('text=வினா வரிசை')).first();
    await paletteHeader.scrollIntoViewIfNeeded();
    await expect(paletteHeader).toBeVisible({ timeout: 10000 });

    // 2. Click Question #2 in the quick-jump palette
    const q2Button = page.locator('button[title="Question #2"]');
    if (await q2Button.isVisible()) {
      await q2Button.scrollIntoViewIfNeeded();
      await q2Button.click();
      await expect(page.locator('text=Q 2 of')).toBeVisible();
    }

    // 3. Select Option A (Answer must NOT reveal until Submit Answer is clicked)
    const optionA = page.locator('#option-btn-A, [data-testid="option-A"]').first();
    await optionA.scrollIntoViewIfNeeded();
    await expect(optionA).toBeVisible();
    await optionA.click();

    await expect(page.locator('#explanation-steps-btn')).not.toBeVisible();
    const submitBtn = page.locator('#submit-answer-btn');
    await submitBtn.scrollIntoViewIfNeeded();
    await expect(submitBtn).toBeEnabled();
    await submitBtn.click();

    // 4. Verify explanation / solution appears after submitting
    const solutionBanner = page.locator('text=Trap Alert').or(page.locator('text=Official Verified Solution')).or(page.locator('text=அதிகாரப்பூர்வ தீர்வு விளக்கம்')).first();
    await solutionBanner.scrollIntoViewIfNeeded();
    await expect(solutionBanner).toBeVisible({ timeout: 5000 });

    // 5. Verify Next Question button advances cleanly
    const nextBtn = page.locator('button:has-text("Next PYQ"), button:has-text("Next Question"), button:has-text("அடுத்த வினா")').first();
    await nextBtn.scrollIntoViewIfNeeded();
    await expect(nextBtn).toBeVisible();
    await nextBtn.click();
  });

  test('3. Mobile Practice Filters (All, PYQs, Samacheer) & Scratchpad accessibility', async ({ page, context }) => {
    await context.addCookies([
      { name: 'aspirant_session_token', value: 'test_sess_e2e', domain: 'localhost', path: '/' },
      { name: 'aspirant_user_role', value: 'student_pro', domain: 'localhost', path: '/' }
    ]);
    await page.setViewportSize({ width: 390, height: 844 });
    await page.goto('/');

    // Switch to Practice tab
    await page.locator('#pillar-tab-practice').click();

    // 1. Scroll down to Practice Filters
    const allFilter = page.locator('button:has-text("All Levels"), button:has-text("அனைத்து வினாக்கள்")').first();
    await allFilter.scrollIntoViewIfNeeded();
    await expect(allFilter).toBeVisible();
    await expect(page.locator('button:has-text("Official PYQs (L1)"), button:has-text("அதிகாரப்பூர்வ PYQ")').first()).toBeVisible();
    await expect(page.locator('button:has-text("Samacheer Book-Back (L2)"), button:has-text("பாடநூல் வினாக்கள்")').first()).toBeVisible();

    // 2. Open Digital Scratchpad from Question Card on mobile
    const scratchpadBtn = page.locator('#question-scratchpad-btn');
    await scratchpadBtn.scrollIntoViewIfNeeded();
    await expect(scratchpadBtn).toBeVisible();
    await scratchpadBtn.click();

    // 3. Verify Scratchpad Canvas Modal opens over mobile view
    await expect(page.locator('#scratchpad-modal-overlay canvas').or(page.locator('canvas')).first()).toBeVisible({ timeout: 5000 });
    const closeScratchpad = page.locator('#close-scratchpad-btn, [data-testid="close-scratchpad-btn"]').first();
    if (await closeScratchpad.isVisible()) {
      await closeScratchpad.click();
    } else {
      await page.keyboard.press('Escape');
    }

    // 4. Test Direct Question Paper Markup / Write on Paper Mode (Option 1)
    const paperPenBtn = page.locator('#question-paper-pen-btn');
    await paperPenBtn.scrollIntoViewIfNeeded();
    await expect(paperPenBtn).toBeVisible();
    await paperPenBtn.click();

    // Verify paper markup toolbar & interactive canvas
    await expect(page.locator('#paper-markup-toolbar')).toBeVisible();
    const paperCanvas = page.locator('[data-testid="paper-markup-canvas"]');
    await expect(paperCanvas).toBeVisible();

    // Verify tools: Pen, Highlighter, Eraser
    await expect(page.locator('#tool-pen-btn')).toBeVisible();
    await expect(page.locator('#tool-highlighter-btn')).toBeVisible();
    await expect(page.locator('#tool-eraser-btn')).toBeVisible();

    // Tap Done to exit pen mode (markings remain visible with pointer-events-none)
    const doneBtn = page.locator('#exit-paper-pen-btn');
    await doneBtn.click();
    await expect(page.locator('#paper-markup-toolbar')).not.toBeVisible();
    await expect(paperCanvas).toHaveClass(/pointer-events-none/);
  });

  test('4. Profile Dropdown renders unclipped on mobile with role switcher and logout', async ({ page, context }) => {
    await context.addCookies([
      { name: 'aspirant_session_token', value: 'test_sess_e2e', domain: 'localhost', path: '/' },
      { name: 'aspirant_user_role', value: 'student_pro', domain: 'localhost', path: '/' }
    ]);
    await page.setViewportSize({ width: 390, height: 844 });
    await page.goto('/');

    const avatarBtn = page.locator('button[title="Aspirant Account & Tools"]');
    await expect(avatarBtn).toBeVisible({ timeout: 10000 });
    await avatarBtn.click();

    const dropdown = page.locator('#avatar-dropdown-menu');
    await expect(dropdown).toBeVisible();

    // Ensure the dropdown is not clipped by the navbar wrapper
    const box = await dropdown.boundingBox();
    expect(box).not.toBeNull();
    if (box) {
      expect(box.height).toBeGreaterThan(220);
      expect(box.x).toBeGreaterThanOrEqual(0);
      expect(box.x + box.width).toBeLessThanOrEqual(390);
    }

    // Verify switcher & logout buttons at the bottom of the dropdown are visible
    await expect(dropdown.locator('text=Switch Profile:')).toBeVisible();
    await expect(dropdown.locator('text=Use My Phone')).toBeVisible();
    await expect(dropdown.locator('text=Log Out (Reset to Guest)')).toBeVisible();
  });

});
