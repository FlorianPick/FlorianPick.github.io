// Zeigt einen verständlichen Hinweis, wenn der Player nicht starten kann
// (z. B. privates Surfen ohne Service Worker) – statt einer leeren Fläche.
// Der Player kann den Fehler melden, bevor dieses Skript läuft: deshalb auch den
// aktuellen Zustand prüfen, nicht nur auf das Ereignis warten.
const NETZ = 'Das Kapitel konnte nicht geladen werden. Bitte prüfe die Internetverbindung und lade die Seite neu.'

for (const player of document.querySelectorAll('h5p-player')) {
  const hinweis = player.parentElement.querySelector('.kurs-hinweis')
  let code = null
  const zeige = () => {
    if (!hinweis) return
    if (code === 'network') hinweis.querySelector('p').textContent = NETZ
    hinweis.hidden = false
    player.hidden = true
  }
  player.addEventListener('error', (e) => {
    code = e.detail?.code ?? null
    if (player.state === 'error') zeige()
  })
  player.addEventListener('statechange', (e) => {
    if (e.detail?.state === 'error') zeige()
  })
  if (!('serviceWorker' in navigator) || player.state === 'error') zeige()
}
