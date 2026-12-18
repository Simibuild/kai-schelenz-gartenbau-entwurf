#!/usr/bin/env bash
# Leert den Entwurf, sobald das Datum in ablauf.txt (UTC, ISO) erreicht ist.
# Aufruf: bash .github/ablauf.sh [trocken]
set -euo pipefail
[ -f ablauf.txt ] || { echo "Keine ablauf.txt: bereits geleert oder kein Ablauf gesetzt."; exit 0; }
EXP=$(head -n1 ablauf.txt | tr -d '[:space:]')
NOW=$(date -u +%s)
if date -u -d "$EXP" +%s >/dev/null 2>&1; then EXPS=$(date -u -d "$EXP" +%s); else EXPS=$(date -u -j -f "%Y-%m-%dT%H:%M:%SZ" "$EXP" +%s); fi
if [ "$NOW" -lt "$EXPS" ]; then echo "Noch aktiv bis $EXP ($(( (EXPS-NOW)/3600 )) Std. übrig)."; exit 0; fi
echo "Ablauf erreicht ($EXP)."
[ "${1:-}" = "trocken" ] && { echo "Trockenlauf: nichts geändert."; exit 0; }
cat > index.html <<'HTML'
<!DOCTYPE html>
<html lang="de"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<meta name="robots" content="noindex,nofollow"><title>Entwurf nicht mehr verfügbar</title>
<style>body{margin:0;min-height:100vh;display:grid;place-items:center;font-family:system-ui,sans-serif;background:#f4f6f5;color:#1f1f1f;text-align:center;padding:2rem}p{color:#666}</style></head>
<body><main><h1>Dieser Entwurf ist nicht mehr verfügbar.</h1><p>Bei Interesse melden Sie sich gern erneut.</p></main></body></html>
HTML
rm -rf bilder sequenz ablauf.txt
echo "Seite geleert."
