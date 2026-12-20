# florian-pick.de

Persönliche Homepage, gebaut mit [Hugo](https://gohugo.io/) und dem Theme
[TailBliss](https://github.com/nusserstudios/tailbliss) (Tailwind CSS 4, Vite, Alpine.js), gehostet auf GitHub Pages.

## Repository klonen

Das Theme liegt als Git-Submodul in `themes/tailbliss`. Deshalb mit Submodulen klonen:

```sh
git clone --recurse-submodules https://github.com/FlorianPick/FlorianPick.github.io.git
```

(Im Devcontainer passieren `git submodule update --init` und `npm ci` automatisch.)

## CSS-Build

TailBliss nutzt Tailwind CSS 4. Das CSS wird mit Vite aus `assets/css/main.css` nach
`static/css/main.<hash>.css` gebaut (nicht eingecheckt); das Theme bindet die Datei automatisch ein.

```sh
npm ci                  # einmalig: Vite, Tailwind & Co. installieren
npm run build:css       # CSS für die Produktion bauen
npm run watch:css       # CSS bei Änderungen neu bauen (macht tools/run.sh automatisch)
```

Farben (Teal als Akzent, Zink als Grau) und eigene CSS-Regeln stehen in `assets/css/main.css`.

## Lokal entwickeln (Devcontainer)

Voraussetzungen auf dem Mac: VS Code mit der Erweiterung **Dev Containers**
(`ms-vscode-remote.remote-containers`) und eine laufende Docker-Engine (hier: `colima start`).

1. Ordner in VS Code öffnen und **Reopen in Container** wählen.
2. Nach dem Start des Containers startet der Hugo-Server automatisch im Hintergrund
   (`postStartCommand` → `tools/start-server.sh`, Log: `tail -f /tmp/hugo-server.log`).
   Er baut zuerst das CSS und hält es bei Änderungen aktuell.
3. Die Seite läuft unter <http://localhost:1313> und lädt bei Änderungen automatisch neu.

Von Hand (z. B. mit Entwürfen): Server beenden mit `pkill -f "hugo server"`, dann
`bash tools/run.sh -D` oder `Cmd+Shift+B` (Task „Run Hugo Server“).

`node_modules` liegt im Container in einem eigenen Docker-Volume (`florian-pick-node-modules`),
damit sich Linux- und macOS-Pakete nicht in die Quere kommen.

## Inhalte

| Was                    | Wo                                         |
| ---------------------- | ------------------------------------------ |
| About me               | `content/about-me.md`                      |
| Blog (Übersicht)       | `content/posts/_index.md`                  |
| Blogbeiträge           | `content/posts/titel.md` (URL = Dateiname) |
| Titelbilder            | `assets/images/posts/` (PNG/JPG, kein SVG) |
| Startseite             | `layouts/index.html`                       |
| Theme-Anpassungen      | `layouts/` (überschreibt `themes/tailbliss/layouts/`) |
| Seitentitel, Autor     | `config/_default/languages.de.toml`        |
| Menü                   | `config/_default/menus.de.toml`            |
| Theme-Optionen         | `config/_default/params.toml`              |
| URL, Feed, Permalinks  | `config/_default/hugo.toml`                |
| Profilbild             | `assets/img/avatar.png`                    |

Neuer Beitrag: `hugo new content posts/mein-titel.md` (wird als Entwurf angelegt,
zum Veröffentlichen `draft: false` setzen). Für die Kachel in der Übersicht im Front Matter
`summary` (Kurztext) und `featured_image: images/posts/bild.png` (Pfad in `assets/`) angeben.
Das Theme verkleinert die Bilder mit Hugo, deshalb PNG oder JPG statt SVG.

## Versionen

Hugo ist auf **0.172.3 (extended)** festgelegt (TailBliss braucht mindestens 0.163).
Bei einem Update die Hugo-Version in `.devcontainer/devcontainer.json` und
`.github/workflows/pages-deploy.yml` mit anpassen. `layouts/partials/head.html` ist eine
angepasste Kopie aus dem Theme und sollte bei Theme-Updates abgeglichen werden.

## Veröffentlichen

Jeder Push auf `main` startet den Workflow `.github/workflows/pages-deploy.yml`,
der erst das CSS (Node/Vite) und dann die Seite mit Hugo baut und auf GitHub Pages veröffentlicht.
