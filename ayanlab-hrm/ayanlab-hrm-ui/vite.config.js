import { defineConfig } from 'vite';
import react from '@vitejs/plugin-react';
export default defineConfig({
    plugins: [react()],
    server: {
        // docs/PORTS.md — host never uses 8080
        port: 3104,
        host: '0.0.0.0',
    },
});
