# florian-pick.de

Persönliche Homepage, gebaut mit [Hugo](https://gohugo.io/) und dem Theme
[Blowfish](https://blowfish.page/), gehostet auf GitHub Pages.

## Repository klonen

Das Theme liegt als Git-Submodul in `themes/blowfish`. Deshalb mit Submodulen klonen:

```sh
git clone --recurse-submodules https://github.com/FlorianPick/FlorianPick.github.io.git
```

(Im Devcontainer passiert `git submodule update --init` automatisch.)

## Lokal entwickeln (Devcontainer)

Voraussetzungen auf dem Mac: VS Code mit der Erweiterung **Dev Containers**
(`ms-vscode-remote.remote-containers`) und eine laufende Docker-Engine (hier: `colima start`).

1. Ordner in VS Code öffnen und **Reopen in Container** wählen.
2. Im Container `Cmd+Shift+B` drücken (Task „Run Hugo Server“)
   oder im Terminal `bash tools/run.sh` ausführen (`-D` zeigt auch Entwürfe).
3. Die Seite läuft unter <http://localhost:1313> und lädt bei Änderungen automatisch neu.

## Inhalte

| Was                    | Wo                                         |
| ---------------------- | ------------------------------------------ |
| Über mich              | `content/ueber-mich.md`                    |
| Blogbeiträge           | `content/posts/titel.md` (URL = Dateiname) |
| Seitentitel, Autor     | `config/_default/languages.de.toml`        |
| Menü                   | `config/_default/menus.de.toml`            |
| Theme-Optionen         | `config/_default/params.toml`              |
| URL, Feed, Permalinks  | `config/_default/hugo.toml`                |
| Profilbild             | `assets/img/avatar.png`                    |

Neuer Beitrag: `hugo new content posts/mein-titel.md` (wird als Entwurf angelegt,
zum Veröffentlichen `draft: false` setzen).

## Versionen

Hugo ist auf **0.172.3 (extended)** festgelegt, passend zu Blowfish v3.13.0
(siehe `themes/blowfish/config.toml`). Bei einem Theme-Update die Hugo-Version in
`.devcontainer/devcontainer.json` und `.github/workflows/pages-deploy.yml` mit anpassen.

## Veröffentlichen

Jeder Push auf `main` startet den Workflow `.github/workflows/pages-deploy.yml`,
der die Seite mit Hugo baut und auf GitHub Pages veröffentlicht.
