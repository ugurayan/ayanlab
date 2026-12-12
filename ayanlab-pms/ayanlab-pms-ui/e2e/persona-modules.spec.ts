import { test, expect, type Page } from "@playwright/test";

async function quickSignIn(page: Page, email: string) {
  await page.goto("/login");
  await page.getByText("AyanLab Property Management").waitFor({ state: "visible" });
  await page.getByRole("button", { name: new RegExp(email.replace(".", "\\."), "i") }).click();
}

test("property owner lands on the owner portal and sees no leasing menu", async ({ page }) => {
  await quickSignIn(page, "owner@demo.ayanlab");
  await expect(page).toHaveURL(/\/app\/portals\/owner/);
  await expect(page.getByRole("button", { name: "Leasing" })).toHaveCount(0);
  await expect(page.getByRole("button", { name: "Associations" })).toHaveCount(0);
});

test("maintenance worker lands on tasks and cannot see accounting", async ({ page }) => {
  await quickSignIn(page, "worker@demo.ayanlab");
  await expect(page).toHaveURL(/\/app\/tasks/);
  await expect(page.getByRole("button", { name: "Accounting" })).toHaveCount(0);
});

test("accountant sees analytics as locked and gets the upsell page", async ({ page }) => {
  await quickSignIn(page, "accountant@demo.ayanlab");
  await expect(page).toHaveURL(/\/app\/dashboard/);
  await page.goto("/app/reports/analytics");
  await expect(page.getByText("Not purchased").first()).toBeVisible();
  await expect(page.getByRole("button", { name: "Add module" })).toBeVisible();
});

test("purchased module opens normally for the property manager", async ({ page }) => {
  await quickSignIn(page, "pm@demo.ayanlab");
  await expect(page).toHaveURL(/\/app\/dashboard/);
  await page.goto("/app/leasing/leases");
  await expect(page.getByRole("button", { name: "Add module" })).toHaveCount(0);
});

test("signup wizard creates an organization administrator and signs in", async ({ page }) => {
  const stamp = Date.now();
  await page.goto("/signup");
  await expect(page.getByText("Create your account", { exact: true })).toBeVisible();

  await page.locator("#su-first").fill("Test");
  await page.locator("#su-last").fill("Wizard");
  await page.locator("#su-email").fill(`wizard.${stamp}@example.com`);
  await page.locator("#su-phone").fill("5555550100");
  await page.locator("#su-pass").fill("password123");
  await page.locator("#su-pass2").fill("password123");
  await page.getByRole("button", { name: "Next" }).click();

  await expect(page.getByText(/Enter the codes we sent/)).toBeVisible();
  await page.locator("#su-code-email").fill("123456");
  await page.locator("#su-code-mobile").fill("123456");
  await page.getByRole("button", { name: "Next" }).click();

  await expect(page.getByText("Who is this account for?")).toBeVisible();
  await page.getByRole("radio", { name: /^Organization/ }).check();
  await page.getByRole("button", { name: "Next" }).click();

  await expect(page.getByText("How do you want to set up the organization?")).toBeVisible();
  await page.getByRole("radio", { name: "Create a new organization" }).check();
  await page.locator("#su-legal").fill("Wizard Property Co.");
  await page.locator("#su-short").fill("wizard-co");
  await page.locator("#su-cemail").fill("ops@wizard.example");
  await page.locator("#su-cphone").fill("5555550199");
  await page.locator("#su-addr").fill("1 Main St");
  await page.locator("#su-city").fill("Austin");
  await page.getByRole("button", { name: "Next" }).click(); // details -> modules
  await expect(page.getByText("Monthly total")).toBeVisible();
  await page.getByRole("button", { name: "Next" }).click(); // modules -> review (core + rentals preselected)

  await page.getByRole("button", { name: "Create account" }).click();
  await expect(page).toHaveURL(/\/app\/dashboard/);
  await expect(page.getByRole("heading", { name: "Dashboard" })).toBeVisible();
});
