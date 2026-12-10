import { chromium } from 'playwright';
import type { Browser, Page } from 'playwright';
import fs from 'fs';
import path from 'path';

interface AuditIssue {
  page: string;
  viewport: 'desktop' | 'mobile';
  type: 'overflow' | 'console-error' | 'overlap' | 'contrast' | 'rendering' | 'warning';
  description: string;
  elementDetails?: any;
}

const ISSUES: AuditIssue[] = [];
const SCREENSHOT_DIR = path.join(process.cwd(), 'audit-screenshots');

if (!fs.existsSync(SCREENSHOT_DIR)) {
  fs.mkdirSync(SCREENSHOT_DIR, { recursive: true });
}

async function auditPage(
  browser: Browser,
  urlPath: string,
  pageName: string,
  isMobile: boolean
) {
  const viewport = isMobile
    ? { width: 390, height: 844 }
    : { width: 1440, height: 900 };
  const viewportName = isMobile ? 'mobile' : 'desktop';

  const context = await browser.newContext({
    viewport,
    userAgent: isMobile
      ? 'Mozilla/5.0 (iPhone; CPU iPhone OS 16_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/16.5 Mobile/15E148 Safari/604.1'
      : 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0.0.0 Safari/537.36'
  });

  const page = await context.newPage();
  const consoleErrors: string[] = [];

  page.on('console', msg => {
    if (msg.type() === 'error') {
      consoleErrors.push(msg.text());
    }
  });

  page.on('pageerror', err => {
    consoleErrors.push(err.message);
  });

  try {
    const fullUrl = `http://localhost:3000${urlPath}`;
    console.log(`[AUDIT] Visiting ${pageName} (${viewportName}): ${fullUrl}`);
    const response = await page.goto(fullUrl, { waitUntil: 'domcontentloaded', timeout: 15000 });
    await page.waitForTimeout(1000);

    if (!response || response.status() >= 400) {
      ISSUES.push({
        page: pageName,
        viewport: viewportName,
        type: 'rendering',
        description: `Page returned HTTP status ${response?.status() || 'null'}`
      });
      return;
    }

    // 1. Record Console Errors
    if (consoleErrors.length > 0) {
      for (const err of consoleErrors) {
        ISSUES.push({
          page: pageName,
          viewport: viewportName,
          type: 'console-error',
          description: err
        });
      }
    }

    // 2. Horizontal Overflow Check
    const overflow = await page.evaluate(() => {
      const docWidth = document.documentElement.clientWidth;
      const bodyScrollWidth = document.body.scrollWidth;
      const docScrollWidth = document.documentElement.scrollWidth;
      const windowWidth = window.innerWidth;

      const wideElements: any[] = [];
      document.querySelectorAll('*').forEach((el) => {
        const rect = el.getBoundingClientRect();
        // Ignore horizontally scrollable carousels/subject ribbons that have intentional overflow-x
        const style = window.getComputedStyle(el);
        const isScrollable = style.overflowX === 'auto' || style.overflowX === 'scroll';
        if (rect.right > windowWidth + 2 && !isScrollable) {
          wideElements.push({
            tag: el.tagName,
            id: el.id,
            className: (el.className || '').toString().slice(0, 80),
            right: Math.round(rect.right),
            width: Math.round(rect.width)
          });
        }
      });

      return {
        windowWidth,
        bodyScrollWidth,
        docScrollWidth,
        hasBodyOverflow: bodyScrollWidth > windowWidth + 1,
        wideElements: wideElements.slice(0, 5)
      };
    });

    if (overflow.hasBodyOverflow) {
      ISSUES.push({
        page: pageName,
        viewport: viewportName,
        type: 'overflow',
        description: `Horizontal body overflow detected: body scrollWidth (${overflow.bodyScrollWidth}px) exceeds window width (${overflow.windowWidth}px)`,
        elementDetails: overflow.wideElements
      });
    }

    // 3. Check for Bottom Navigation Clipping on mobile
    if (isMobile) {
      const bottomNavOcclusion = await page.evaluate(() => {
        const bottomNav = document.querySelector('#mobile-bottom-nav');
        if (!bottomNav) return null;
        const navRect = bottomNav.getBoundingClientRect();
        
        // Find if last interactive button in main is behind the bottom nav
        const main = document.querySelector('main');
        if (!main) return null;
        
        const mainStyle = window.getComputedStyle(main);
        const paddingBottom = parseInt(mainStyle.paddingBottom || '0', 10);
        return {
          hasBottomPadding: paddingBottom >= 60,
          paddingBottom,
          navHeight: navRect.height
        };
      });

      if (bottomNavOcclusion && !bottomNavOcclusion.hasBottomPadding && pageName !== 'Scratchpad') {
        ISSUES.push({
          page: pageName,
          viewport: 'mobile',
          type: 'overlap',
          description: `Main content lacks safe bottom padding for MobileBottomNav (padding-bottom is ${bottomNavOcclusion.paddingBottom}px, nav height is ${Math.round(bottomNavOcclusion.navHeight)}px)`
        });
      }
    }

    // 4. Check for broken images or unloaded assets
    const brokenImages = await page.evaluate(() => {
      const imgs = Array.from(document.querySelectorAll('img'));
      return imgs
        .filter(img => !img.complete || img.naturalWidth === 0)
        .map(img => img.src || img.getAttribute('src'));
    });

    if (brokenImages.length > 0) {
      ISSUES.push({
        page: pageName,
        viewport: viewportName,
        type: 'rendering',
        description: `Broken/unrendered images found: ${brokenImages.join(', ')}`
      });
    }

    // Capture Screenshot
    const screenshotPath = path.join(SCREENSHOT_DIR, `${pageName.toLowerCase().replace(/[^a-z0-9]/g, '_')}_${viewportName}.png`);
    await page.screenshot({ path: screenshotPath, fullPage: false });
    console.log(`[AUDIT] Saved screenshot: ${screenshotPath}`);

  } catch (err: any) {
    ISSUES.push({
      page: pageName,
      viewport: viewportName,
      type: 'rendering',
      description: `Audit threw exception: ${err.message}`
    });
  } finally {
    await context.close();
  }
}

async function runInteractiveModalAudits(browser: Browser) {
  console.log('\n--- Auditing Interactive Modals on Desktop & Mobile ---');
  for (const isMobile of [false, true]) {
    const viewportName = isMobile ? 'mobile' : 'desktop';
    const context = await browser.newContext({
      viewport: isMobile ? { width: 390, height: 844 } : { width: 1440, height: 900 }
    });
    const page = await context.newPage();
    await page.goto('http://localhost:3000', { waitUntil: 'domcontentloaded' });
    await page.waitForTimeout(800);

    // 1. Search Modal (Ctrl+K)
    try {
      const searchTrigger = page.locator('#global-search-trigger');
      if (await searchTrigger.isVisible()) {
        await searchTrigger.click();
        await page.waitForTimeout(300);
        await page.screenshot({
          path: path.join(SCREENSHOT_DIR, `modal_search_${viewportName}.png`)
        });
        await page.keyboard.press('Escape');
        await page.waitForTimeout(200);
      }
    } catch (e: any) {
      ISSUES.push({
        page: 'Home-SearchModal',
        viewport: viewportName,
        type: 'rendering',
        description: `Search modal error: ${e.message}`
      });
    }

    // 2. Auth Modal
    try {
      const loginBtn = page.locator('button:has-text("Log In"), button:has-text("Join 1%")').first();
      if (await loginBtn.isVisible()) {
        await loginBtn.click();
        await page.waitForTimeout(400);
        await page.screenshot({
          path: path.join(SCREENSHOT_DIR, `modal_auth_${viewportName}.png`)
        });
        const closeBtn = page.locator('#close-auth-modal, button:has(svg.lucide-x)').first();
        if (await closeBtn.isVisible()) {
          await closeBtn.click();
        } else {
          await page.keyboard.press('Escape');
        }
        await page.waitForTimeout(300);
      }
    } catch (e: any) {
      ISSUES.push({
        page: 'Home-AuthModal',
        viewport: viewportName,
        type: 'rendering',
        description: `Auth modal error: ${e.message}`
      });
    }

    // 3. Pro Pass Modal
    try {
      const proBtn = page.locator('button:has-text("Pro Pass Active"), button:has-text("Get Pro Pass")').first();
      if (await proBtn.isVisible()) {
        await proBtn.click();
        await page.waitForTimeout(400);
        await page.screenshot({
          path: path.join(SCREENSHOT_DIR, `modal_pro_${viewportName}.png`)
        });
        const closeBtn = page.locator('#close-pro-pass-modal, button:has(svg.lucide-x)').first();
        if (await closeBtn.isVisible()) {
          await closeBtn.click();
        } else {
          await page.keyboard.press('Escape');
        }
        await page.waitForTimeout(300);
      }
    } catch (e: any) {
      ISSUES.push({
        page: 'Home-ProModal',
        viewport: viewportName,
        type: 'rendering',
        description: `Pro modal error: ${e.message}`
      });
    }

    // 4. Scratchpad Modal (on Home)
    try {
      const scratchpadBtn = page.locator('#top-scratchpad-btn, #question-scratchpad-btn').first();
      if (await scratchpadBtn.isVisible()) {
        await scratchpadBtn.click();
        await page.waitForTimeout(500);
        await page.screenshot({
          path: path.join(SCREENSHOT_DIR, `modal_scratchpad_${viewportName}.png`)
        });
        const closeBtn = page.locator('#close-scratchpad-btn').first();
        if (await closeBtn.isVisible()) {
          await closeBtn.click();
        } else {
          await page.keyboard.press('Escape');
        }
      }
    } catch (e: any) {
      ISSUES.push({
        page: 'Home-ScratchpadModal',
        viewport: viewportName,
        type: 'rendering',
        description: `Scratchpad modal error: ${e.message}`
      });
    }

    await context.close();
  }
}

async function main() {
  console.log('====================================================');
  console.log('🚀 STARTING COMPREHENSIVE UI AUDIT (DESKTOP & MOBILE)');
  console.log('====================================================');

  const browser = await chromium.launch({ headless: true });

  const pagesToTest = [
    { path: '/', name: 'Practice_Home' },
    { path: '/topics/polity-preamble', name: 'Topic_Workspace' },
    { path: '/mock-exams', name: 'Mock_Catalog' },
    { path: '/mock-exams/mock-g4-2024-full', name: 'Mock_Exam_Simulator' },
    { path: '/analytics', name: 'Mistake_Radar_Analytics' },
    { path: '/scratchpad', name: 'Scratchpad_Full' },
    { path: '/profile', name: 'Aspirant_Profile' }
  ];

  for (const pageItem of pagesToTest) {
    // Audit Desktop
    await auditPage(browser, pageItem.path, pageItem.name, false);
    // Audit Mobile
    await auditPage(browser, pageItem.path, pageItem.name, true);
  }

  // Audit Modals
  await runInteractiveModalAudits(browser);

  await browser.close();

  console.log('\n====================================================');
  console.log(`📋 AUDIT COMPLETE: ${ISSUES.length} ISSUES DETECTED`);
  console.log('====================================================');

  fs.writeFileSync(
    path.join(process.cwd(), 'audit-report.json'),
    JSON.stringify(ISSUES, null, 2)
  );

  console.log(JSON.stringify(ISSUES, null, 2));
}

main().catch(err => {
  console.error('Fatal audit error:', err);
  process.exit(1);
});
