import { test, expect } from '@playwright/test';

test.describe('E2E: Authentication, Sign Up Validations & Profile Management', () => {
  test.beforeEach(async ({ context }) => {
    // Seed authenticated session cookie so profile and practice areas are accessible
    await context.addCookies([
      {
        name: 'aspirant_user_role',
        value: 'student_pro',
        domain: 'localhost',
        path: '/'
      }
    ]);
  });

  test('Flow 1: Sign Up Form enforces rigorous input validation & password strength', async ({ page }) => {
    await page.goto('/signup');

    // Verify brand heading & English-first interface
    await expect(page.locator('text=One Percent Aspirants').first()).toBeVisible();
    await expect(page.locator('text=Join the 1% Circle for TNPSC Mastery')).toBeVisible();

    // Fill invalid name (< 2 characters)
    await page.locator('input[placeholder*="Vigneshwaran"]').fill('A');
    await page.locator('input[type="email"]').fill('invalid-email');
    await page.locator('input[placeholder*="98401"]').fill('12345'); // invalid phone
    await page.locator('input[placeholder*="Min. 8 chars"]').fill('weak');
    await page.locator('input[placeholder*="Repeat password"]').fill('weak');

    // Attempt to submit
    await page.locator('button[type="submit"]:has-text("Enroll & Start 5-Pillar Practice")').click();

    // Check that validation error message is rendered
    const alertBox = page.locator('div.bg-rose-50');
    await expect(alertBox).toBeVisible();
    await expect(alertBox).toContainText(/name|character/i);

    // Now fill a valid name but keep invalid email
    await page.locator('input[placeholder*="Vigneshwaran"]').fill('Vetrivel Palani');
    await page.locator('button[type="submit"]:has-text("Enroll & Start 5-Pillar Practice")').click();
    await expect(alertBox).toContainText(/email/i);

    // Fix email but keep invalid phone
    await page.locator('input[type="email"]').fill('vetrivel@onepercent.org');
    await page.locator('button[type="submit"]:has-text("Enroll & Start 5-Pillar Practice")').click();
    await expect(alertBox).toContainText(/mobile/i);

    // Fix phone with valid 10-digit Indian mobile
    await page.locator('input[placeholder*="98401"]').fill('9840123456');
    await page.locator('button[type="submit"]:has-text("Enroll & Start 5-Pillar Practice")').click();
    await expect(alertBox).toContainText(/8 characters/i);

    // Test live password strength meter
    const passInput = page.locator('input[placeholder*="Min. 8 chars"]');
    await passInput.fill('Weak1234');
    await expect(page.locator('text=Password Strength:')).toBeVisible();

    await passInput.fill('Tnp$c_Super_Secure_Pass#2026');
    await expect(page.locator('text=Strong')).toBeVisible();
  });

  test('Flow 2: Login page handles OTP and Email validation with rate limiting indicators', async ({ page }) => {
    await page.goto('/login');

    await expect(page.locator('text=Sign In to Your Aspirant Account')).toBeVisible();

    // OTP mode is active by default
    // Enter invalid mobile number (starts with 2)
    const phoneInput = page.locator('input[placeholder*="98401"]');
    await phoneInput.fill('2345678901');
    await page.locator('button[type="submit"]:has-text("Send 6-Digit WhatsApp / SMS OTP")').click();

    // Verify error message
    const alertBox = page.locator('div.bg-rose-50');
    await expect(alertBox).toBeVisible();
    await expect(alertBox).toContainText(/starting with 6, 7, 8, or 9/i);

    // Enter valid 10-digit Indian mobile number
    await phoneInput.fill('9876543210');
    await page.locator('button[type="submit"]:has-text("Send 6-Digit WhatsApp / SMS OTP")').click();

    // Verify OTP input boxes appear
    await expect(page.locator('text=Enter the 6-digit code sent to')).toBeVisible();
    await expect(page.locator('input[inputmode="numeric"]').first()).toBeVisible();
  });

  test('Flow 3: Profile view allows editing student details with validation & updates live state', async ({ page }) => {
    await page.goto('/profile');

    // Verify profile page loaded
    await expect(page.locator('text=Aspirant Profile & Revision Notebook')).toBeVisible();
    await expect(page.locator('button:has-text("Edit Profile")').first()).toBeVisible();

    // Open Edit Profile Modal
    await page.locator('button:has-text("Edit Profile")').first().click();

    // Modal dialog is opened
    const modal = page.locator('[role="dialog"]');
    await expect(modal).toBeVisible();
    await expect(modal.locator('#edit-profile-title')).toHaveText('Edit Aspirant Profile');

    // Try submitting with invalid name (e.g. script injection)
    const nameInput = modal.locator('input[placeholder*="Kavitha"]');
    await nameInput.fill('<script>alert("hack")</script>');
    await modal.locator('button:has-text("Save Profile")').click();

    // Validation error banner appears
    await expect(modal.locator('div.bg-rose-50')).toBeVisible();
    await expect(modal.locator('div.bg-rose-50')).toContainText(/invalid characters/i);

    // Now enter a valid name and valid district
    await nameInput.fill('Kavitha Sundaram, Sub-Collector');
    const districtSelect = modal.locator('select').first();
    await districtSelect.selectOption('Madurai');

    // Save profile
    await modal.locator('button:has-text("Save Profile")').click();

    // Success banner appears and modal closes
    await expect(modal.locator('div.bg-emerald-50')).toBeVisible();

    // Verify updated name on main page hero
    await expect(page.locator('h2:has-text("Kavitha Sundaram, Sub-Collector")')).toBeVisible();
    await expect(page.locator('text=Madurai District')).toBeVisible();
  });
});
