#!/usr/bin/env bash
# Uso: with-server.sh <comando...>  — sobe build/app em :8080, roda o comando, derruba o servidor
cd "$(dirname "$0")/../.."
python3 -m http.server 8080 --directory build/app >/dev/null 2>&1 &
S=$!; sleep 1
"$@"; R=$?
kill $S 2>/dev/null; exit $R
