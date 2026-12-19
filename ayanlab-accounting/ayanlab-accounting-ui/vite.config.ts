import { defineConfig } from 'vite';
import react from '@vitejs/plugin-react';

// Geliştirmede isteklerin yönlendirilmesi:
//  - /accounting/api → accounting backend (8090)
//  - /core           → ayanlab-platform (8102): giriş, token, izinler
export default defineConfig({
  plugins: [react()],
  server: {
    port: 5180,
    proxy: {
      '/accounting/api': process.env.ACCOUNTING_API_URL ?? 'http://localhost:8090',
      '/core': process.env.PLATFORM_API_URL ?? 'http://localhost:8102',
    },
  },
});
