import { fileURLToPath, URL } from 'node:url'

import { defineConfig } from 'vite'
import vue from '@vitejs/plugin-vue'
import vueDevTools from 'vite-plugin-vue-devtools'

// https://vite.dev/config/
export default defineConfig(({ mode }) => ({
  plugins: [
    vue(),
    vueDevTools(),
  ],
  // Keep console output out of production bundles so patient data, API
  // payloads and error objects are not readable from the browser console.
  // Scoped to production on purpose: dropping these in dev would make
  // debugging impossible.
  esbuild: mode === 'production'
    ? { drop: ['console', 'debugger'] }
    : {},
  resolve: {
    alias: {
      '@': fileURLToPath(new URL('./src', import.meta.url))
    },
  },
  test: {
    environment: 'happy-dom',
    include: ['src/**/*.spec.js'],
  },
}))
