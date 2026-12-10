import { chromium } from 'playwright';

async function main() {
  const browser = await chromium.launch({ headless: true });
  const context = await browser.newContext({
    viewport: { width: 390, height: 844 },
    userAgent: 'Mozilla/5.0 (iPhone; CPU iPhone OS 16_5 like Mac OS X)'
  });
  const page = await context.newPage();

  // Test 1: Home page (Practice Arena)
  console.log('--- 1. Testing Home page sticky navbar on scroll ---');
  await page.goto('http://localhost:3000', { waitUntil: 'domcontentloaded' });
  await page.waitForTimeout(1000);

  const navWrapper = page.locator('#top-navbar-sticky-wrapper');
  const initialRect = await navWrapper.boundingBox();
  console.log('Home initial navbar rect:', initialRect);

  await page.evaluate(() => window.scrollTo(0, 1200));
  await page.waitForTimeout(400);

  const scrolledRect = await navWrapper.boundingBox();
  console.log('Home scrolled navbar rect (y should be 0):', scrolledRect);
  const isHomeSticky = scrolledRect && Math.abs(scrolledRect.y) <= 1;
  console.log(`>>> Home Sticky Status: ${isHomeSticky ? 'PASSED (STAYS AT TOP)' : 'FAILED'}`);
  await page.screenshot({ path: 'tests/sticky-home-scrolled.png' });

  // Test 2: Mock Exams page
  console.log('--- 2. Testing Mock Exams page sticky navbar on scroll ---');
  await page.goto('http://localhost:3000/mock-exams', { waitUntil: 'domcontentloaded' });
  await page.waitForTimeout(1000);
  const mockHeader = page.locator('header').first();
  await page.evaluate(() => window.scrollTo(0, 800));
  await page.waitForTimeout(400);
  const mockScrolledRect = await mockHeader.boundingBox();
  console.log('Mock scrolled header rect (y should be 0):', mockScrolledRect);
  const isMockSticky = mockScrolledRect && Math.abs(mockScrolledRect.y) <= 1;
  console.log(`>>> Mock Sticky Status: ${isMockSticky ? 'PASSED (STAYS AT TOP)' : 'FAILED'}`);
  await page.screenshot({ path: 'tests/sticky-mock-scrolled.png' });

  // Test 3: Analytics page
  console.log('--- 3. Testing Analytics page sticky navbar on scroll ---');
  await page.goto('http://localhost:3000/analytics', { waitUntil: 'domcontentloaded' });
  await page.waitForTimeout(1000);
  const analyticsHeader = page.locator('header').first();
  await page.evaluate(() => window.scrollTo(0, 800));
  await page.waitForTimeout(400);
  const analyticsScrolledRect = await analyticsHeader.boundingBox();
  console.log('Analytics scrolled header rect (y should be 0):', analyticsScrolledRect);
  const isAnalyticsSticky = analyticsScrolledRect && Math.abs(analyticsScrolledRect.y) <= 1;
  console.log(`>>> Analytics Sticky Status: ${isAnalyticsSticky ? 'PASSED (STAYS AT TOP)' : 'FAILED'}`);
  await page.screenshot({ path: 'tests/sticky-analytics-scrolled.png' });

  // Test 4: Profile page
  console.log('--- 4. Testing Profile page sticky navbar on scroll ---');
  await page.goto('http://localhost:3000/profile', { waitUntil: 'domcontentloaded' });
  await page.waitForTimeout(1000);
  const profileHeader = page.locator('header').first();
  await page.evaluate(() => window.scrollTo(0, 800));
  await page.waitForTimeout(400);
  const profileScrolledRect = await profileHeader.boundingBox();
  console.log('Profile scrolled header rect (y should be 0):', profileScrolledRect);
  const isProfileSticky = profileScrolledRect && Math.abs(profileScrolledRect.y) <= 1;
  console.log(`>>> Profile Sticky Status: ${isProfileSticky ? 'PASSED (STAYS AT TOP)' : 'FAILED'}`);
  await page.screenshot({ path: 'tests/sticky-profile-scrolled.png' });

  await browser.close();
  console.log('ALL TESTS EXECUTED SUCCESSFULLY!');
}

main().catch(err => {
  console.error(err);
  process.exit(1);
});
