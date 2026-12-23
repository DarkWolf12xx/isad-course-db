import { defineConfig } from 'vite';

export default defineConfig({
  server: {
    allowedHosts: [
      new URL(process.env.APP_ORIGIN || 'http://localhost:5173').hostname
    ],
    proxy: {
      '/api': process.env.API_PROXY || 'http://127.0.0.1:3000'
    },
    fs: {
      deny: [
        '.env',
        '.env.*',
        '*.{crt,pem}',
        '**/.git/**',
        '**/work/**',
        '**/private/**'
      ]
    }
  }
});

