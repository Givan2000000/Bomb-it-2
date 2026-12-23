#!/usr/bin/env bash
# Compila para webOS (ARM) e gera o .ipk. Usa o SDK do webosbrew.
set -euo pipefail
cd "$(dirname "$0")/.."
SDK="${WEBOS_SDK:-$HOME/webos-ndk/arm-webos-linux-gnueabi_sdk-buildroot}"
if [ ! -d "$SDK" ]; then
  mkdir -p "$HOME/webos-ndk"
  curl -sSfL https://github.com/openlgtv/buildroot-nc4/releases/download/2026.11-webos/arm-webos-linux-gnueabi_sdk-buildroot-x86_64.tar.gz | tar xz -C "$HOME/webos-ndk"
  "$SDK/relocate-sdk.sh"
fi
OUT=build/native; rm -rf "$OUT"; mkdir -p "$OUT" dist
"$SDK/bin/arm-webos-linux-gnueabi-g++" -O2 -static-libstdc++ native/main.cpp -o "$OUT/bombit" $("$SDK/bin/pkg-config" --cflags --libs sdl2)
cp webos/icon.png webos/largeIcon.png "$OUT/"
cat > "$OUT/appinfo.json" <<J
{"id":"com.givan.bombit2.native","version":"0.1.0","vendor":"Givan","type":"native","main":"bombit","title":"Bomb It 2 Nativo","icon":"icon.png","largeIcon":"largeIcon.png","requiredACG":[]}
J
npx --yes -p @webos-tools/cli@3 ares-package "$OUT" -o dist
