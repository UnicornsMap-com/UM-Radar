#!/usr/bin/env bash
# NORDIC-QA gate v1.0 - checks a $UM-Radar event slug across the enabled Nordic locales.
# Usage: ./docs/i18n/qa-nordic.sh nordic-buy-out-forum-2026
set -u
SLUG="${1:-nordic-buy-out-forum-2026}"
BASE="https://unicornsmap.com"
LOCALES="en nb nn sv da fi"
fail=0
for L in $LOCALES; do
  URL="$BASE/$L/radar/$SLUG"; [ "$L" = "en" ] && URL="$BASE/radar/$SLUG"
  BODY=$(curl -s -m 60 "$URL") || BODY=""
  CODE=$(printf '%s' "$BODY" | wc -c)
  if [ "$CODE" -lt 1000 ]; then echo "$L  FAIL (no body) $URL"; fail=1; continue; fi
  LANGATTR=$(printf '%s' "$BODY" | grep -o '<html lang="[^"]*"' | head -1)
  X402=$(printf '%s' "$BODY" | grep -o 'x402' | wc -l | tr -d ' ')
  HREFLANG=$(printf '%s' "$BODY" | grep -o 'hreflang=' | wc -l | tr -d ' ')
  echo "$L  200 $LANGATTR x402=$X402 hreflang=$HREFLANG"
  case "$LANGATTR" in *"\"$L\""*) ;; *) echo "$L  FAIL lang attr"; fail=1;; esac
  [ "$X402" -ge 1 ] || { echo "$L  FAIL no x402"; fail=1; }
done
HOME=$(curl -s -o /dev/null -w '%{http_code}' -m 45 "$BASE/")
echo "home $HOME"
[ "$HOME" = "200" ] || fail=1
if [ "$fail" -eq 0 ]; then echo "NORDIC-QA: PASS"; else echo "NORDIC-QA: FAIL"; fi
exit "$fail"
