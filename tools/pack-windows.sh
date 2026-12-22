#!/usr/bin/env bash
# Gera dist/BombIt-Widescreen-Windows.zip: Electron (win32-x64) + app web (build/app) + desktop/main.js.
# Requisitos: node/npm, curl, unzip, zip. Variaveis: ELECTRON_VERSION (padrao 45.8.2), ELECTRON_ZIP (zip ja baixado).
set -euo pipefail
cd "$(dirname "$0")/.."
VER="${ELECTRON_VERSION:-45.8.2}"
OUT=dist/BombIt-Widescreen-Windows.zip
WORK=$(mktemp -d); trap 'rm -rf "$WORK"' EXIT

node tools/embed-assets.mjs                       # gera build/app (Ruffle + SWF embutidos)
ZIP="${ELECTRON_ZIP:-}"
if [ -z "$ZIP" ]; then
  ZIP="$WORK/electron.zip"
  curl -fL -o "$ZIP" "https://github.com/electron/electron/releases/download/v$VER/electron-v$VER-win32-x64.zip"
fi
mkdir -p "$WORK/BombIt" && unzip -q "$ZIP" -d "$WORK/BombIt"
rm -f "$WORK/BombIt/resources/default_app.asar"
mv "$WORK/BombIt/electron.exe" "$WORK/BombIt/BombIt.exe"
APP="$WORK/BombIt/resources/app"; mkdir -p "$APP/web"
cp desktop/main.js desktop/package.json "$APP/"
cp -r build/app/* "$APP/web/"
cp desktop/Jogar-janela.bat desktop/LEIA-ME.txt "$WORK/BombIt/"
mkdir -p dist && rm -f "$OUT"
( cd "$WORK" && zip -qr -6 "$OLDPWD/$OUT" BombIt )
echo "gerado: $OUT ($(du -h "$OUT" | cut -f1))"
