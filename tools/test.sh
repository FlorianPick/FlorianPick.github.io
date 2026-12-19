#!/usr/bin/env bash
#
# Baut die Seite wie in der GitHub Action (Produktion) nach public/.

set -eu

HUGO_ENVIRONMENT=production hugo build --gc --minify --cleanDestinationDir
echo "Fertig: Seite liegt in public/"
