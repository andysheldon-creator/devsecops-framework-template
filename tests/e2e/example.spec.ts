import { test, expect } from '@playwright/test';

/**
 * Example E2E test. Replace STAGING_URL in your environment
 * or configure playwright.config.ts webServer for local dev.
 */
test.describe('Application Health', () => {
  test('should load the homepage', async ({ page }) => {
    await page.goto('/');
    await expect(page).toHaveTitle(/.+/);
  });

  test('should return 200 on health endpoint', async ({ request }) => {
    const response = await request.get('/health');
    expect(response.status()).toBe(200);
  });
});
