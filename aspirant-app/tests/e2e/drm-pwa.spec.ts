import { test, expect } from '@playwright/test';

test.describe('Sprint 6.25: Anti-Scraping DRM, Content Shield & PWA Verification', () => {

  // --------------------------------------------------------------------------
  // 1. PWA Web App Manifest & Assets
  // --------------------------------------------------------------------------
  test('PWA manifest.json is valid and accessible with standalone configuration', async ({ request }) => {
    const res = await request.get('/manifest.json');
    expect(res.status()).toBe(200);

    const manifest = await res.json();
    expect(manifest.name).toBe('One Percent Aspirant — TNPSC');
    expect(manifest.short_name).toBe('1% Aspirant');
    expect(manifest.display).toBe('standalone');
    expect(manifest.theme_color).toBe('#ecfdf5');
    expect(manifest.background_color).toBe('#ecfdf5');
    expect(manifest.icons).toHaveLength(2);
    expect(manifest.icons[0].sizes).toBe('192x192');
    expect(manifest.icons[1].sizes).toBe('512x512');
  });

  test('PWA maskable icons are served with valid PNG responses', async ({ request }) => {
    const icon192 = await request.get('/icons/icon-192.png');
    expect(icon192.status()).toBe(200);
    expect(icon192.headers()['content-type']).toContain('image/png');

    const icon512 = await request.get('/icons/icon-512.png');
    expect(icon512.status()).toBe(200);
    expect(icon512.headers()['content-type']).toContain('image/png');
  });

  // --------------------------------------------------------------------------
  // 2. Client-Side Content DRM & Anti-Copy Shield
  // --------------------------------------------------------------------------
  test('ContentShield disables text selection, blocks print, and injects zero-width honeypot watermark', async ({ page }) => {
    await page.goto('/');

    // 1. Verify protected container has user-select: none
    const shieldEl = page.locator('.content-shield-protected').first();
    await expect(shieldEl).toBeVisible({ timeout: 10000 });

    const userSelectStyle = await shieldEl.evaluate((el) => {
      const computed = window.getComputedStyle(el);
      return (
        computed.getPropertyValue('user-select') ||
        computed.getPropertyValue('-webkit-user-select') ||
        (el as HTMLElement).style.userSelect ||
        computed.userSelect
      );
    });
    expect(userSelectStyle).toBe('none');

    // 2. Verify invisible zero-width honeypot exists in DOM
    const honeypot = page.locator('.sr-only-honeypot').first();
    await expect(honeypot).toBeAttached();
    const honeypotText = await honeypot.textContent();
    expect(honeypotText).toContain('TNPSC-ASPIRANT-DRM-WATERMARK');

    // 3. Verify @media print protection CSS is present in DOM
    await page.waitForFunction(() => {
      const styles = Array.from(document.querySelectorAll('style'));
      return styles.some((s) => (s.textContent || s.innerHTML).includes('@media print') && (s.textContent || s.innerHTML).includes('display: none !important'));
    }, { timeout: 10000 });
    const printStyle = await page.evaluate(() => {
      const styles = Array.from(document.querySelectorAll('style'));
      return styles.some((s) => (s.textContent || s.innerHTML).includes('@media print') && (s.textContent || s.innerHTML).includes('display: none !important'));
    });
    expect(printStyle).toBe(true);
  });

  // --------------------------------------------------------------------------
  // 3. Offline Fallback Route
  // --------------------------------------------------------------------------
  test('Offline fallback route /offline displays bilingual guidance and retry button', async ({ page }) => {
    await page.goto('/offline');

    await expect(page.locator('text=Offline Practice Mode • ஆஃப்லைன் பயிற்சி')).toBeVisible();
    await expect(page.locator('text=இணைய இணைப்பு துண்டிக்கப்பட்டது')).toBeVisible();
    await expect(page.locator('text=You are currently working offline')).toBeVisible();
    await expect(page.locator('button:has-text("Retry Connection")')).toBeVisible();
  });

});
