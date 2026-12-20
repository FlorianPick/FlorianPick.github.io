#!/usr/bin/env bash
#
# Baut CSS und Seite wie in der GitHub Action (Produktion) nach public/.

set -eu

npm run --silent build:css
HUGO_ENVIRONMENT=production hugo build --gc --minify --cleanDestinationDir
echo "Fertig: Seite liegt in public/"
