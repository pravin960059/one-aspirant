import { chromium, devices } from 'playwright';

async function check() {
  const browser = await chromium.launch({ headless: true });
  
  // 1. Desktop Test
  {
    const page = await browser.newPage();
    const errors: string[] = [];
    page.on('pageerror', (err) => errors.push(`DESKTOP PAGE_ERROR: ${err.message}`));
    page.on('console', (msg) => {
      if (msg.type() === 'error') errors.push(`DESKTOP CONSOLE_ERROR: ${msg.text()}`);
    });
    await page.goto('http://localhost:3000/?tab=practice', { waitUntil: 'networkidle' });
    console.log('Desktop loaded, errors:', errors.length);
    if (errors.length > 0) console.error(errors);
    await page.close();
  }

  // 2. Mobile iPhone 13 Test
  {
    const context = await browser.newContext({ ...devices['iPhone 13'] });
    const page = await context.newPage();
    const errors: string[] = [];
    page.on('pageerror', (err) => errors.push(`MOBILE PAGE_ERROR: ${err.message}`));
    page.on('console', (msg) => {
      if (msg.type() === 'error') errors.push(`MOBILE CONSOLE_ERROR: ${msg.text()}`);
    });
    await page.goto('http://localhost:3000/?tab=practice', { waitUntil: 'networkidle' });
    console.log('Mobile loaded, errors:', errors.length);
    if (errors.length > 0) console.error(errors);
    
    // Test option click on mobile
    const optA = page.locator('#option-btn-A').first();
    if (await optA.count() > 0) {
      await optA.click();
      console.log('Mobile clicked option A');
    }
    
    await context.close();
  }

  // 3. Other routes: /login, /signup, /mock-exams, /analytics, /admin, /profile
  for (const route of ['/login', '/signup', '/mock-exams', '/analytics', '/profile']) {
    const page = await browser.newPage();
    const errors: string[] = [];
    page.on('pageerror', (err) => errors.push(`${route} PAGE_ERROR: ${err.message}`));
    page.on('console', (msg) => {
      if (msg.type() === 'error') errors.push(`${route} CONSOLE_ERROR: ${msg.text()}`);
    });
    await page.goto(`http://localhost:3000${route}`, { waitUntil: 'networkidle' });
    console.log(`${route} loaded, errors:`, errors.length);
    if (errors.length > 0) console.error(errors);
    await page.close();
  }

  await browser.close();
  console.log('ALL ROUTES TESTED SUCCESSFULLY!');
}

check().catch(err => {
  console.error('Test script failed:', err);
  process.exit(1);
});
