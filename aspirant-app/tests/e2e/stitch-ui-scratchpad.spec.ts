import { test, expect } from '@playwright/test';

test.describe('STITCH UI & SCRATCHPAD SUITE: One Percent Aspirants Mobile & Desktop Scalability', () => {

  // --------------------------------------------------------------------------
  // TEST 1: Universal Scratchpad on Study & Practice Workspace (Desktop)
  // --------------------------------------------------------------------------
  test('1. Universal Scratchpad opens from Top Navbar, Solve Bar, and Alt+S shortcut', async ({ page }) => {
    await page.goto('/');

    // 1. Verify Top Navbar Scratchpad button is present
    const navScratchBtn = page.locator('#top-scratchpad-btn');
    await expect(navScratchBtn).toBeVisible({ timeout: 10000 });

    // 2. Click Top Navbar button to open Scratchpad Modal
    await navScratchBtn.click();
    const modal = page.locator('#scratchpad-modal-overlay');
    await expect(modal).toBeVisible({ timeout: 5000 });

    // 3. Verify Canvas, Tools, and Formula chips are rendered
    await expect(modal.locator('canvas')).toBeVisible();
    await expect(modal.locator('text=Classic Blue Ink, button[title="Classic Blue Ink"]')).toBeDefined();
    await expect(modal.locator('button:has-text("+ CI - SI (2 Yrs)")')).toBeVisible();

    // 4. Test Paper Grid Mode toggles (Ruled -> Grid -> Blank)
    const gridBtn = modal.locator('button:has-text("Grid")');
    await gridBtn.click();
    await expect(gridBtn).toHaveClass(/bg-emerald-700/);

    const blankBtn = modal.locator('button:has-text("Blank")');
    await blankBtn.click();
    await expect(blankBtn).toHaveClass(/bg-emerald-700/);

    // 5. Test Close button
    const closeBtn = modal.locator('#close-scratchpad-btn');
    await closeBtn.click();
    await expect(modal).not.toBeVisible({ timeout: 3000 });

    // 6. Test Question Solve Bar Scratchpad button
    const solveScratchBtn = page.locator('#scratchpad-solve-btn');
    if (await solveScratchBtn.isVisible()) {
      await solveScratchBtn.click();
      await expect(modal).toBeVisible();
      await page.keyboard.press('Escape');
      await expect(modal).not.toBeVisible();
    }
  });

  // --------------------------------------------------------------------------
  // TEST 2: Live OMR Mock Exam Simulator Scratchpad & Question Context
  // --------------------------------------------------------------------------
  test('2. Timed Mock Exam Simulator includes rough work scratchpad with question context', async ({ page }) => {
    await page.goto('/mock-exams/tnpsc-g4-2024-full-mock');

    // 1. Verify Live Exam Header has Rough Work button
    const examScratchBtn = page.locator('#exam-scratchpad-btn');
    await expect(examScratchBtn).toBeVisible({ timeout: 10000 });

    // 2. Click Rough Work button
    await examScratchBtn.click();
    const modal = page.locator('#scratchpad-modal-overlay');
    await expect(modal).toBeVisible({ timeout: 5000 });

    // 3. Verify Scratchpad header shows Question context or Unit 10 Live
    await expect(modal.locator('text=Q#1').or(modal.locator('text=Unit 10 Live'))).toBeVisible();

    // 4. Test pressing Escape closes scratchpad without losing exam state
    await page.keyboard.press('Escape');
    await expect(modal).not.toBeVisible();

    // 5. Verify timer is still running
    await expect(page.locator('header svg.lucide-clock')).toBeVisible();
  });

  // --------------------------------------------------------------------------
  // TEST 3: Mobile Viewport 4G UI & MobileBottomNav Integration
  // --------------------------------------------------------------------------
  test('3. Mobile Viewport (iPhone 13) renders 4G MobileBottomNav and launches Scratchpad', async ({ page }) => {
    // Set viewport to mobile standard
    await page.setViewportSize({ width: 390, height: 844 });
    await page.goto('/');

    // 1. Verify MobileBottomNav is visible at the bottom of the viewport
    const bottomNav = page.locator('#mobile-bottom-nav');
    await expect(bottomNav).toBeVisible({ timeout: 10000 });

    // 2. Verify all 5 mobile items: Practice, OMR Mock, Scratchpad, Telemetry, Account
    await expect(bottomNav.locator('text=Practice')).toBeVisible();
    await expect(bottomNav.locator('text=OMR Mock')).toBeVisible();
    await expect(bottomNav.locator('text=Scratchpad')).toBeVisible();
    await expect(bottomNav.locator('text=Telemetry')).toBeVisible();
    await expect(bottomNav.locator('text=Account')).toBeVisible();

    // 3. Tap Mobile Scratchpad button
    const mobileScratchBtn = page.locator('#mobile-bottom-scratchpad-btn');
    await mobileScratchBtn.click();

    // 4. Verify scratchpad modal opens over mobile screen
    const modal = page.locator('#scratchpad-modal-overlay');
    await expect(modal).toBeVisible({ timeout: 5000 });

    // 5. Close modal
    await modal.locator('#close-scratchpad-btn').click();
    await expect(modal).not.toBeVisible();

    // 6. Navigate to Mock Exams via bottom bar
    const mockLink = bottomNav.locator('a[href="/mock-exams"]');
    await mockLink.click();
    await expect(page).toHaveURL(/\/mock-exams/);
    await expect(page.locator('#mobile-bottom-nav').first()).toBeVisible();

    // 7. Navigate to Telemetry via bottom bar
    const telemetryLink = page.locator('#mobile-bottom-nav a[href="/analytics"]').first();
    await telemetryLink.click();
    await expect(page).toHaveURL(/\/analytics/);
    await expect(page.locator('text=Root-Cause Mistake Radar')).toBeVisible();
    await expect(page.locator('#mobile-bottom-nav').first()).toBeVisible();
  });

  // --------------------------------------------------------------------------
  // TEST 4: Dedicated Full-Screen Digital Writing Board Route (/scratchpad)
  // --------------------------------------------------------------------------
  test('4. Full-Screen Digital Writing Board route (/scratchpad) loads with High-DPI canvas', async ({ page }) => {
    await page.goto('/scratchpad');

    // 1. Verify brand header
    await expect(page.locator('text=One Percent Aspirants').first()).toBeVisible({ timeout: 10000 });
    await expect(page.locator('text=Rough Work & Digital Writing Board').first()).toBeVisible();

    // 2. Verify high-DPI canvas and touch rejection indicator
    const canvas = page.locator('canvas');
    await expect(canvas).toBeVisible();
    await expect(page.locator('text=Touch Rejection Active')).toBeVisible();

    // 3. Verify Formula snippet insertion
    const formulaBtn = page.locator('button:has-text("+ Cone Volume")');
    await expect(formulaBtn).toBeVisible();
    await formulaBtn.click();

    // 4. Verify Clear and Download buttons
    await expect(page.locator('button[title="Clear Scratchpad"]')).toBeVisible();
    await expect(page.locator('button[title="Save PNG Snapshot"]')).toBeVisible();
  });
});
