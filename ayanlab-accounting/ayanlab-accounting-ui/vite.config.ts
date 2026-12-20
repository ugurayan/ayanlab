import { defineConfig } from 'vite';
import react from '@vitejs/plugin-react';

// Portlar: UI 3109, backend 8109 (platform 3102/8102, HRM 3104/8104, PMS 3105/8105).
// Geliştirmede isteklerin yönlendirilmesi:
//  - /accounting/api → accounting backend (8109)
//  - /core           → ayanlab-platform (8102): giriş, token, izinler
export default defineConfig({
  plugins: [react()],
  server: {
    port: 3109,
    proxy: {
      '/accounting/api': process.env.ACCOUNTING_API_URL ?? 'http://localhost:8109',
      '/core': process.env.PLATFORM_API_URL ?? 'http://localhost:8102',
    },
  },
  preview: { port: 3109, host: true },
});
