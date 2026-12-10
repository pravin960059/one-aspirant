import { chromium } from 'playwright';

async function main() {
  const browser = await chromium.launch();
  const page = await browser.newPage({ viewport: { width: 390, height: 844 } });

  page.on('console', msg => console.log(`[BROWSER ${msg.type()}]`, msg.text()));
  page.on('pageerror', err => console.log(`[PAGE ERROR]`, err.message, err.stack));

  console.log('Navigating to http://localhost:3000/?tab=practice');
  try {
    const res = await page.goto('http://localhost:3000/?tab=practice', { waitUntil: 'domcontentloaded', timeout: 15000 });
    console.log('Response status:', res?.status());
    await page.waitForTimeout(3000);
    const html = await page.content();
    console.log('Body snippet:', html.slice(0, 500));
  } catch (e: any) {
    console.error('Goto failed:', e.message);
  } finally {
    await browser.close();
  }
}

main();
