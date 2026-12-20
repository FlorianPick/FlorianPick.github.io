#!/usr/bin/env bash
#
# Startet den Hugo-Server (tools/run.sh) im Hintergrund und wartet, bis er antwortet.
# Wird vom Devcontainer nach jedem Start aufgerufen (postStartCommand).
# Ausgabe des Servers: /tmp/hugo-server.log  (ansehen: tail -f /tmp/hugo-server.log)

set -eu
cd "$(dirname "$0")/.."

log=/tmp/hugo-server.log
url=http://localhost:1313/

if pgrep -f "hugo server" >/dev/null; then
  echo "Hugo-Server läuft bereits: $url"
  exit 0
fi

# setsid + nohup: der Server läuft weiter, wenn der Startbefehl endet
nohup setsid bash tools/run.sh >"$log" 2>&1 </dev/null &

for _ in $(seq 1 90); do
  if curl -fs -o /dev/null "$url"; then
    echo "Hugo-Server läuft: $url (Log: $log)"
    exit 0
  fi
  sleep 1
done

echo "Hugo-Server antwortet nach 90 s noch nicht. Log:" >&2
tail -n 30 "$log" >&2
exit 1
