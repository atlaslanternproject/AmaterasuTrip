#!/usr/bin/env bash
# Build di rilascio del sito (correzione 2.1.1): si usa SEMPRE questo
# script. Cache pulita, build con le chiavi di .env.local.json (fuori da
# Git), cartelle di hosting copiate, poi controlli: se manca qualcosa si
# ferma e non si pubblica. Uso: bash tool/build_rilascio.sh
set -euo pipefail
cd "$(dirname "$0")/.."

stop() { echo "FERMO: $1"; exit 1; }

[[ -f .env.local.json ]] || stop ".env.local.json non c'è (chiavi della build)"
node -e 'JSON.parse(require("fs").readFileSync(".env.local.json","utf8"))' \
  || stop ".env.local.json non è un JSON valido"
[[ -z "$(git status --porcelain lib/l10n)" ]] \
  || stop "lib/l10n è già cambiata prima della build"

echo "1/6 flutter clean e pub get"
flutter clean > /dev/null
flutter pub get > /dev/null

echo "2/6 build web (release)"
flutter build web --release --dart-define-from-file=.env.local.json

echo "3/6 cartelle di hosting"
for d in account-deletion data-deletion en invite privacy; do
  [[ -d "hosting/$d" ]] || stop "manca hosting/$d"
  cp -r "hosting/$d" build/web/
done

echo "4/6 font con l'impronta nel nome (giro 14)"
node tool/fingerprint_fonts.cjs build/web

echo "5/6 controlli"
missing=0
while IFS= read -r f; do
  [[ -f "build/web/$f" ]] || { echo "  manca build/web/$f"; missing=1; }
done < <(cd web && find . -type f -printf '%P\n')
for f in main.dart.js flutter.js version.json; do
  [[ -s "build/web/$f" ]] || { echo "  manca build/web/$f"; missing=1; }
done
[[ $missing -eq 0 ]] || stop "la build non ha tutti i file di web/"
node -e '
  const fs = require("fs");
  const m = JSON.parse(fs.readFileSync("build/web/assets/FontManifest.json", "utf8"));
  for (const f of m.flatMap((x) => x.fonts)) {
    if (!/\.f-[0-9a-f]{12}\.[a-z0-9]+$/.test(f.asset)) throw new Error("senza impronta: " + f.asset);
    if (!fs.existsSync("build/web/assets/" + f.asset)) throw new Error("manca " + f.asset);
  }' || stop "FontManifest.json con font senza impronta o mancanti"
grep -q 'amaterasu_pretty_links.js' build/web/index.html \
  || stop "index.html senza lo script dei link leggibili"
if grep -qE 'serviceWorkerSettings: *\{' build/web/flutter_bootstrap.js; then
  stop "flutter_bootstrap.js registra ancora il service worker di Flutter"
fi
[[ -z "$(git status --porcelain lib/l10n)" ]] \
  || stop "la build ha cambiato lib/l10n (vedi git status lib/l10n)"

want="$(grep -m1 '^version:' pubspec.yaml | sed 's/version: *//; s/+.*//')"
grep -q "\"version\":\"$want\"" build/web/version.json \
  || stop "version.json non dice $want"

echo "6/6 BUILD PRONTA: $want in build/web"
echo "Poi: firebase deploy --only hosting e bash tool/collaudo_anteprima.sh"
