# florian-pick.de

Persönliche Homepage, gebaut mit [Jekyll](https://jekyllrb.com/) und dem Theme
[Chirpy](https://github.com/cotes2020/jekyll-theme-chirpy), gehostet auf GitHub Pages.

## Lokal entwickeln (Devcontainer)

Voraussetzungen auf dem Mac: VS Code mit der Erweiterung **Dev Containers**
(`ms-vscode-remote.remote-containers`) und eine laufende Docker-Engine (hier: `colima start`).

1. Ordner in VS Code öffnen und **Reopen in Container** wählen.
2. Im Container `Cmd+Shift+B` drücken (Task „Run Jekyll Server“)
   oder im Terminal `bash tools/run.sh` ausführen.
3. Die Seite läuft unter <http://localhost:4000> und lädt bei Änderungen automatisch neu.

## Inhalte

| Was               | Wo                                   |
| ----------------- | ------------------------------------ |
| About me          | `_tabs/about-me.md`                  |
| Blogbeiträge      | `_posts/JJJJ-MM-TT-titel.md`         |
| Seitentitel, URL… | `_config.yml`                        |
| Profilbild        | `assets/img/avatar.png`              |
| Beitragsbilder    | `assets/img/posts/`                  |
| Favicons          | `assets/img/favicons/`               |
| Kurs (H5P)        | `kurs/` (Seiten, Player, Pakete)     |

Ein Kurskapitel bindet das H5P-Paket aus `kurs/h5p/` so ein:

```liquid
{% include h5p-kapitel.html paket="kapitel-1.h5p" %}
```

## Veröffentlichen

Jeder Push auf `main` startet den Workflow `.github/workflows/pages-deploy.yml`,
der die Seite baut, prüft und auf GitHub Pages veröffentlicht.
