// Baut das Tailwind-CSS (Theme TailBliss + eigene Anpassungen) nach static/css/.
// Das Theme bindet automatisch die erste Datei static/css/main.*.css ein
// (siehe themes/tailbliss/layouts/partials/head.html).
import { defineConfig } from 'vite'
import tailwindcss from '@tailwindcss/vite'
import { resolve } from 'path'

export default defineConfig(({ mode }) => ({
  plugins: [tailwindcss()],
  publicDir: false,
  build: {
    outDir: 'static/css',
    emptyOutDir: true, // alte main.*.css entfernen, damit Hugo nur eine findet
    rollupOptions: {
      input: { main: resolve(import.meta.dirname, 'assets/css/main.css') },
      output: {
        // Entwicklung: Zeitstempel gegen Browser-Cache; Produktion: Inhalts-Hash
        assetFileNames: mode === 'development'
          ? `[name].${Date.now().toString(36)}.[ext]`
          : '[name].[hash].[ext]',
      },
    },
  },
}))
