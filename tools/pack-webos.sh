#!/usr/bin/env bash
# Gera dist/com.givan.bombit2_<versão>_all.ipk (app web para LG webOS TV).
set -euo pipefail
cd "$(dirname "$0")/.."
node tools/embed-assets.mjs
cp webos/appinfo.json webos/start.html webos/icon.png webos/largeIcon.png build/app/
mkdir -p dist
npx --yes -p @webos-tools/cli@3 ares-package --no-minify build/app -o dist
ls -la dist/*.ipk
