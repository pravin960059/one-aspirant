import { test, expect } from '@playwright/test';

test.describe('SPRINT 7: Admin 1-Click Sync, PYQ Matrix Radar & Webhook E2E', () => {

  test('Flow 7: Admin 1-Click Google Drive & PYQ Sheet Sync Studio', async ({ context, page }) => {
    // 1. Authorize Admin session via cookie
    await context.addCookies([
      {
        name: 'aspirant_user_role',
        value: 'admin',
        domain: 'localhost',
        path: '/'
      }
    ]);

    // 2. Navigate to /admin/import
    await page.goto('/admin/import');
    await expect(page.locator('text=Admin Bulk Data Bridge & Question Importer')).toBeVisible({ timeout: 15000 });

    // 3. Verify Synchronization Bridge Section and Metrics
    await expect(page.locator('text=Client Google Drive & PYQ Sheet Real-Time Synchronization Bridge')).toBeVisible();
    await expect(page.locator('text=Ground-Truth Matrix Entries')).toBeVisible();
    await expect(page.locator('text=Cropped Diagram Assets')).toBeVisible();

    // 4. Verify 9-Subject Matrix Coverage Table
    await expect(page.locator('text=PYQ Sheet Matrix Coverage Breakdown (9 Subject Tabs)')).toBeVisible();
    await expect(page.locator('text=Polity').first()).toBeVisible();
    await expect(page.locator('text=Aptitude').first()).toBeVisible();

    // 5. Test Missing Question Numbers Radar Expand/Collapse using retry-on-hydrate pattern
    const radarBtn = page.locator('#radar-toggle-btn');
    await expect(radarBtn).toBeVisible();
    await expect(async () => {
      await radarBtn.click();
      await expect(page.locator('text=Unmapped Question Numbers in Client Sheet')).toBeVisible({ timeout: 1500 });
    }).toPass({ timeout: 10000 });

    // 6. Test Google Sheet Webhook Modal & Apps Script Snippet
    const webhookModalBtn = page.locator('button:has-text("Google Sheet Webhook")');
    await webhookModalBtn.click();
    await expect(page.locator('text=Google Sheets Automated Sync Webhook Setup')).toBeVisible();
    await expect(page.locator('text=function onEdit(e)')).toBeVisible();
    await page.locator('button:has-text("Done"), button:has-text("Close")').first().click();

    // 7. Click "Sync Now with Client Google Drive & PYQ Sheet" and assert live terminal logs
    const syncNowBtn = page.locator('#sync-now-button');
    await expect(syncNowBtn).toBeVisible();
    await syncNowBtn.click();

    // Verify live terminal logs update with completion
    await expect(
      page.locator('text=Complete Data Bridge Synchronization Successful').or(page.locator('text=Synchronization Successful')).or(page.locator('text=executed successfully')).first()
    ).toBeVisible({ timeout: 20000 });
  });

});
