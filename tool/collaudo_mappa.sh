#!/usr/bin/env bash
# Collaudo 2.1.9 con un browser vero (Chrome senza finestra): i confini del
# mondo di lib/features/trips/map/trip_map_zoom.dart, il primo luogo al
# centro, poi map.getCenter().lng() deve essere quella del luogo (con -180
# a ovest Google la spostava a 180: mappa nera o sul Pacifico).
# Maps JS senza chiave (modalità sviluppo): niente costi, niente segreti.
# Uso: bash tool/collaudo_mappa.sh   (chiamato da collaudo_anteprima.sh)
set -u
zoom=lib/features/trips/map/trip_map_zoom.dart
west="$(sed -n 's/^const tripMapWorldSouthWest = ([^,]*, *\([-0-9.]*\));/\1/p' "$zoom")"
east="$(sed -n 's/^const tripMapWorldNorthEast = ([^,]*, *\([-0-9.]*\));/\1/p' "$zoom")"
chrome=""
for c in "/c/Program Files/Google/Chrome/Application/chrome.exe" \
  "/c/Program Files (x86)/Microsoft/Edge/Application/msedge.exe" \
  "$(command -v google-chrome 2>/dev/null)" "$(command -v chromium 2>/dev/null)"; do
  [[ -n "$c" && -x "$c" ]] && { chrome="$c"; break; }
done
if [[ -z "$chrome" || -z "$west" || -z "$east" ]]; then
  echo "SALTATO mappa nel browser (Chrome o confini non trovati)"
  exit 0
fi
page="$(cygpath -m "$PWD/tool/collaudo/mappa_centro.html" 2>/dev/null || echo "$PWD/tool/collaudo/mappa_centro.html")"
fail=0
while read -r name lat lng; do
  title="$("$chrome" --headless=new --disable-gpu --virtual-time-budget=8000 \
    --dump-dom "file:///${page#/}?lat=$lat&lng=$lng&west=$west&east=$east" 2>/dev/null |
    sed -n 's/.*<title>lng=\([-0-9.]*\) .*/\1/p')"
  if [[ -n "$title" ]] && awk -v a="$title" -v b="$lng" 'BEGIN{d=a-b; if(d<0)d=-d; exit !(d<0.5)}'; then
    echo "OK    mappa su $name (centro lng $title, confini $west..$east)"
  else
    echo "ROSSO mappa su $name (centro lng ${title:-nessuno}, atteso $lng)"; fail=1
  fi
done <<'LUOGHI'
Lisbona 38.72 -9.14
Venezia 45.44 12.33
Tokyo 35.68 139.69
LUOGHI
exit $fail
