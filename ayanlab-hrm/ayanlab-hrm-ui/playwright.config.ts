import { defineConfig, devices } from "@playwright/test";

const baseURL = process.env.PLAYWRIGHT_BASE_URL ?? "http://127.0.0.1:4174";
const skipWebServer = process.env.PLAYWRIGHT_SKIP_WEBSERVER === "1";

export default defineConfig({
  testDir: "./e2e",
  timeout: 60_000,
  fullyParallel: true,
  forbidOnly: !!process.env.CI,
  retries: process.env.CI ? 1 : 0,
  use: {
    baseURL,
    ...devices["Desktop Chrome"],
    trace: "on-first-retry"
  },
  ...(skipWebServer
    ? {}
    : {
        webServer: {
          // Prefer vite build-only when tsc -b i18n typing fails locally.
          command:
            process.env.PLAYWRIGHT_BUILD_CMD ??
            "npx vite build && npm run preview -- --host 127.0.0.1 --port 4174",
          url: "http://127.0.0.1:4174/login",
          reuseExistingServer: !process.env.CI,
          timeout: 180_000
        }
      })
});
