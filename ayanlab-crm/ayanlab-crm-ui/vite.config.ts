import { defineConfig } from "vite";
import react from "@vitejs/plugin-react";

const proxy = {
  "/core": { target: "http://localhost:8102", changeOrigin: true },
  "/crm": { target: "http://localhost:8106", changeOrigin: true }
};

export default defineConfig({
  plugins: [react()],
  server: { port: 3106, host: true, proxy },
  preview: { port: 3106, host: true, proxy }
});
