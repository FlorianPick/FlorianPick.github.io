#!/usr/bin/env bash
#
# Startet den Hugo-Entwicklungsserver mit Live-Reload.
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

set -x
hugo server --bind "$host" --baseURL "http://localhost:1313/" ${args[@]+"${args[@]}"}
