import react from '@vitejs/plugin-react'
import { defineConfig } from 'vitest/config'

// https://vite.dev/config/
export default defineConfig({
  plugins: [react()],
  server: {
    // Dans Docker sous Windows, les changements de fichiers ne sont pas signalés
    // au conteneur : on vérifie les fichiers régulièrement (VITE_USE_POLLING=true).
    watch: { usePolling: process.env.VITE_USE_POLLING === 'true' },
  },
  test: {
    environment: 'jsdom',
    setupFiles: './src/test/setup.ts',
  },
})
