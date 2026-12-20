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
        // Entwicklung: fester Name main.dev.css. Ein wechselnder Name (Zeitstempel) lässt
        // die vom Hugo-Server schon gerenderten Seiten auf eine gelöschte Datei zeigen,
        // dann fehlt das ganze Design. Gegen den Browser-Cache: hugo server --noHTTPCache.
        // Produktion: Inhalts-Hash.
        assetFileNames: mode === 'development' ? '[name].dev.[ext]' : '[name].[hash].[ext]',
      },
    },
  },
}))
