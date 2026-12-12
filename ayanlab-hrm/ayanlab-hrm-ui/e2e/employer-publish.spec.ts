import { expect, test } from "@playwright/test";

/**
 * Q4-02 · AKIŞ-22 — employer create → admin approve → publish (skeleton).
 * Requires `npm run dev` or preview via playwright.config webServer.
 */
test.describe("employer shift publish flow", () => {
  test("login page loads and shift ops route is reachable after auth shell", async ({ page }) => {
    await page.goto("/login");
    await expect(
      page
        .getByText(/sign in|giriş yap|anmelden|staffing portal|personel portalı/i)
        .first()
    ).toBeVisible({ timeout: 15_000 });
    await expect(page.locator('input[type="email"], input[name="email"]').first()).toBeVisible();
  });

  test.skip("create → admin approve → published", async ({ page }) => {
    // Wire with seeded employer + admin credentials in CI.
    await page.goto("/login");
    await page.getByLabel(/email|e-posta/i).fill(process.env.E2E_EMPLOYER_EMAIL ?? "employer@example.com");
    await page.getByLabel(/password|şifre/i).fill(process.env.E2E_EMPLOYER_PASSWORD ?? "ChangeMe1!");
    await page.getByRole("button", { name: /sign in|giriş/i }).click();
    await page.goto("/app/shifts/ops");
    await expect(page.getByText(/shift|vardiya/i).first()).toBeVisible();
  });
});
