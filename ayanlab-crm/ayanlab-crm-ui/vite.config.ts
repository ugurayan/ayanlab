import { defineConfig } from "vite";
import react from "@vitejs/plugin-react";

// Backends can be pointed elsewhere per run, e.g. CRM_BACKEND_URL=http://localhost:8306 PLATFORM_BACKEND_URL=http://localhost:8202.
const crmTarget = process.env.CRM_BACKEND_URL ?? "http://localhost:8106";
const platformTarget = process.env.PLATFORM_BACKEND_URL ?? "http://localhost:8202";

const proxy = {
  "/crm": { target: crmTarget, changeOrigin: true },
  // Platform endpoints used by the sign-up wizard (organisation, verification).
  "/core": { target: platformTarget, changeOrigin: true }
};

export default defineConfig({
  plugins: [react()],
  server: { port: 3106, host: true, proxy },
  preview: { port: 3106, host: true, proxy }
});
