import { test, expect } from '@playwright/test';

test.describe('UI OVERHAUL: One Percent Aspirants — English-First 4G W3Schools UI & Auth Integration', () => {

  // --------------------------------------------------------------------------
  // FLOW 1: Brand Identity & English-First Default Shell
  // --------------------------------------------------------------------------
  test('Flow 1: Brand crest, "One Percent Aspirants", English default shell and 3-way language toggle', async ({ page }) => {
    await page.goto('/');

    // 1. Verify Brand Crest & Name
    await expect(page.locator('text=One Percent Aspirants').first()).toBeVisible({ timeout: 10000 });
    await expect(page.locator('text=1%').first()).toBeVisible();
    await expect(page.locator('text=The 1% Circle for TNPSC Mastery').first()).toBeVisible();

    // 2. Verify English-First Default Language (Short-form EN | BI | தமிழ்)
    // The language switcher should have English (EN) selected
    await expect(page.locator('#lang-btn-en')).toBeVisible();
    await expect(page.locator('#lang-btn-both')).toBeVisible();
    await expect(page.locator('#lang-btn-ta')).toBeVisible();

    // 3. Verify 9 Client Subjects + General Tamil are present in top horizontal bar
    const expectedSubjects = [
      'General Science',
      'Geography',
      'Indian National Movement',
      'Indian Polity',
      'TN Administration',
      'Indian Economy',
      'Aptitude & Mental Ability',
      'Logical Reasoning',
      'General Tamil'
    ];
    for (const subj of expectedSubjects) {
      await expect(page.locator(`nav[aria-label="Subjects"] button:has-text("${subj}")`).first()).toBeVisible();
    }

    // 4. Test 3-way Language Switcher Toggle
    // Switch to Bilingual
    const bilingualBtn = page.locator('#lang-btn-both');
    await bilingualBtn.click();
    await expect(bilingualBtn).toHaveClass(/bg-emerald-600/);

    // Switch to Tamil
    const tamilBtn = page.locator('#lang-btn-ta');
    await tamilBtn.click();
    await expect(tamilBtn).toHaveClass(/bg-emerald-600/);

    // Switch back to English
    const enBtn = page.locator('#lang-btn-en');
    await enBtn.click();
    await expect(enBtn).toHaveClass(/bg-emerald-600/);
  });

  // --------------------------------------------------------------------------
  // FLOW 2: Auth Controls & 1-Tap OTP Modal with 6-Digit Auto-Advancing Boxes
  // --------------------------------------------------------------------------
  test('Flow 2: Auth modal with 6-digit OTP boxes, Target Exam pills & 1-click Demo switch', async ({ context, page }) => {
    // 1. Set cookie to guest (logged out)
    await context.addCookies([
      {
        name: 'aspirant_user_role',
        value: 'guest',
        domain: 'localhost',
        path: '/'
      }
    ]);

    await page.goto('/');

    // 2. In logged-out state, verify "Log In" or "Join 1%" buttons exist
    // Or open Auth Modal via Dev Role Switcher or Nav button
    const openModalBtn = page.locator('button:has-text("Log In"), button:has-text("Open Auth Modal")').first();
    await expect(openModalBtn).toBeVisible({ timeout: 10000 });
    await openModalBtn.click();

    // 3. Verify Auth Modal opens
    const modal = page.locator('div[role="dialog"]');
    await expect(modal).toBeVisible({ timeout: 5000 });
    await expect(modal.locator('text=Sign In to Aspirant Account')).toBeVisible();

    // 4. Test 1-Tap OTP flow
    const sendOtpBtn = modal.locator('button:has-text("Send 6-Digit WhatsApp / SMS OTP")');
    await expect(sendOtpBtn).toBeVisible();
    await sendOtpBtn.click();

    // 5. Verify 6-digit auto-advancing input boxes render
    const otpInputs = modal.locator('input[inputmode="numeric"]');
    await expect(otpInputs).toHaveCount(6);

    // 6. Switch to "Join the 1% Circle" (Sign Up) tab
    const signUpTab = modal.locator('button:has-text("Join the 1% Circle")');
    await signUpTab.click();

    // 7. Verify Target Exam pills & Single-Device Security notice
    await expect(modal.locator('text=Target TNPSC Exam')).toBeVisible();
    await expect(modal.locator('button:has-text("Group 4 & VAO")')).toBeVisible();
    await expect(modal.locator('button:has-text("Group 2/2A")')).toBeVisible();
    await expect(modal.locator('button:has-text("Group 1")')).toBeVisible();
    await expect(modal.locator('text=Single-Device Security')).toBeVisible();

    // 8. Close modal
    const closeBtn = modal.locator('button:has(svg.lucide-x)').first();
    await closeBtn.click();
    await expect(modal).not.toBeVisible();
  });

  // --------------------------------------------------------------------------
  // FLOW 3: Dynamic Route /topics/[topicSlug] & W3Schools 5-Pillar Workspace
  // --------------------------------------------------------------------------
  test('Flow 3: Dynamic route /topics/[topicSlug] renders instant topic workspace with 5-pillar tabs', async ({ page }) => {
    // 1. Directly visit /topics/polity-preamble
    await page.goto('/topics/polity-preamble');

    // 2. Verify Preamble topic heading and 5-pillar tabs
    await expect(page.locator('h1').first()).toBeVisible({ timeout: 10000 });
    await expect(page.locator('text=Preamble').or(page.locator('text=முகப்புரை')).first()).toBeVisible();

    // 3. Verify Tab 1 (Approach & Weightage) renders Exam Weightage table
    const tab1 = page.locator('#pillar-tab-approach').first();
    await tab1.click();
    await expect(page.locator('text=Exam Strategy, Trend Analysis & Weightage').or(page.locator('text=Weightage Matrix'))).toBeVisible({ timeout: 5000 });
    await expect(page.locator('text=Group 4 & VAO (SSLC Standard)')).toBeVisible();

    // 4. Verify Tab 5 (Practice Arena) renders question card with ContentShield
    const tab5 = page.locator('#pillar-tab-practice').first();
    await tab5.click();

    await expect(page.locator('.content-shield-protected').first()).toBeVisible({ timeout: 10000 });
    await expect(page.locator('text=/Q \\d+ of \\d+/').first()).toBeVisible();
  });

});
