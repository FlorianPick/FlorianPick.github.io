#!/usr/bin/env bash
#
# Baut das CSS (Vite + Tailwind) und startet den Hugo-Entwicklungsserver mit Live-Reload.
#
# Optionen:
#   -H, --host HOST     Adresse, an die der Server bindet (Standard: 0.0.0.0)
#   -D, --drafts        Entwürfe (draft: true) mit anzeigen
#   -h, --help          Hilfe anzeigen

set -eu

host="0.0.0.0"
args=()

while (($#)); do
  case "$1" in
  -H | --host) host="$2"; shift 2 ;;
  -D | --drafts) args+=("--buildDrafts"); shift ;;
  -h | --help) sed -n '3,9p' "$0"; exit 0 ;;
  *) echo "Unbekannte Option: $1"; exit 1 ;;
  esac
done

# Im Container kommen Dateiänderungen vom Mac nicht immer per inotify an: abfragen
if [ -f /.dockerenv ] || grep -qs docker /proc/1/cgroup; then
  args+=("--poll" "700ms")
fi

# Läuft schon ein Server (z. B. automatisch nach dem Containerstart)? Dann nicht doppelt starten.
if pgrep -f "hugo server" >/dev/null; then
  echo "Hugo-Server läuft bereits: http://localhost:1313/ (Log: tail -f /tmp/hugo-server.log)"
  exit 0
fi

# CSS einmal bauen und danach bei Änderungen (neue Tailwind-Klassen) im Hintergrund neu bauen
npm run --silent build:css:dev
npm run --silent watch:css >/dev/null &
css_pid=$!
trap 'kill "$css_pid" 2>/dev/null' EXIT

set -x
# --disableFastRender wie im Theme (package.json "dev"): Das CSS bekommt bei jedem Build einen
# neuen Dateinamen; nur mit komplettem Neu-Rendern zeigen alle Seiten auf die aktuelle Datei.
hugo server --bind "$host" --baseURL "http://localhost:1313/" \
  --disableFastRender --noHTTPCache ${args[@]+"${args[@]}"}
