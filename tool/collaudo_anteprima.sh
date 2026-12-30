#!/usr/bin/env bash
# Collaudo del canale di anteprima (quinto giro, blocco M): SOLO LETTURA di
# pagine pubbliche (nessun accesso, nessun dato del viaggio). Controlla che
# il sito risponda, che la versione sia quella di pubspec.yaml e che le
# intestazioni di sicurezza ci siano. Non tocca dati. Giro 12: dal 23/12/2026
# si pubblica direttamente sul sito vero, quindi accetta anche
# https://amaterasutrip.web.app. Correzione 2.1.1: anche i file che l'app
# carica (200 e tipo giusto, mai la pagina HTML) e i link leggibili senza #.
# 2.1.9: anche la mappa in Chrome senza finestra (tool/collaudo_mappa.sh).
# Uso: bash tool/collaudo_anteprima.sh URL
set -u
url="${1:-}"
if [[ -z "$url" || ( "$url" != https://amaterasutrip--* && "${url%/}" != https://amaterasutrip.web.app && "$url" != http://127.0.0.1:* ) ]]; then
  echo "Uso: bash tool/collaudo_anteprima.sh https://amaterasutrip.web.app"
  echo "(oppure un canale https://amaterasutrip--CANALE.web.app o l'emulatore http://127.0.0.1:PORTA)"
  exit 2
fi
url="${url%/}"
fail=0
check() { if eval "$2"; then echo "OK    $1"; else echo "ROSSO $1"; fail=1; fi; }

headers="$(curl -sSI "$url/" || true)"
check "il sito risponde 200" '[[ "$headers" == *" 200"* ]]'
check "nosniff" '[[ "${headers,,}" == *"x-content-type-options: nosniff"* ]]'
check "referrer-policy" '[[ "${headers,,}" == *"referrer-policy:"* ]]'
check "csp (anche solo osservazione)" '[[ "${headers,,}" == *"content-security-policy"* ]]'

want="$(grep -m1 '^version:' pubspec.yaml | sed 's/version: *//; s/+.*//')"
got="$(curl -sS "$url/version.json" | sed -n 's/.*"version":"\([^"]*\)".*/\1/p')"
check "versione $want (sul sito: ${got:-nessuna})" '[[ "$got" == "$want" ]]'

check "main.dart.js presente" '[[ "$(curl -s -o /dev/null -w "%{http_code}" "$url/main.dart.js")" == 200 ]]'
check "informativa privacy" '[[ "$(curl -s -o /dev/null -w "%{http_code}" "$url/privacy/")" == 200 ]]'

# 2.1.1: un file che manca viene servito come pagina HTML (200 ma text/html).
for f in manifest.json amaterasu_drive_oauth.js amaterasu_pretty_links.js \
  flutter_bootstrap.js flutter_service_worker.js favicon.png; do
  t="$(curl -s -o /dev/null -w "%{http_code} %{content_type}" "$url/$f")"
  check "$f ($t)" '[[ "$t" == 200* && "$t" != *text/html* ]]'
done

# 2.1.1: /vedi/... e /invito/... senza # aprono la pagina dell'app con lo
# script che le porta alla versione con #. Provato sullo script vero
# scaricato dal sito, senza far partire l'app (nessuna chiamata al server).
links_js="$(mktemp).cjs"
curl -sS "$url/amaterasu_pretty_links.js" -o "$links_js"
# Su Windows (Git Bash) node vuole il percorso C:/...; altrove resta uguale.
links_node="$(cygpath -m "$links_js" 2>/dev/null || echo "$links_js")"
for p in /vedi/prova /invito/prova /vedi/prova/ "/invito/prova?x=1"; do
  page="$(curl -sS "$url$p")"
  check "$p carica lo script dei link" '[[ "$page" == *amaterasu_pretty_links.js* ]]'
  path="${p%%\?*}"
  query="${p#"$path"}"
  dest="$(MSYS_NO_PATHCONV=1 node -e 'const {amaterasuHashTarget: t} = require(process.argv[1]);
    process.stdout.write(String(t(process.argv[2], process.argv[3], "")));' \
    "$links_node" "$path" "$query" 2>/dev/null)"
  check "$p porta a $dest" '[[ "$dest" == "/#${path%/}$query" ]]'
done
rm -f "$links_js"

# Giro 14: ogni font di FontManifest.json online si scarica (non HTML) e,
# se c'è la build, è identico a quello di build/web.
manifest="$(curl -sS "$url/assets/FontManifest.json")"
fonts="$(printf '%s' "$manifest" | node -e '
  let s = ""; process.stdin.on("data", (d) => s += d).on("end", () => {
    try { for (const f of JSON.parse(s).flatMap((x) => x.fonts)) console.log(f.asset); }
    catch (_) { console.log("MANIFEST-NON-VALIDO"); }
  });')"
check "FontManifest.json leggibile" '[[ -n "$fonts" && "$fonts" != *MANIFEST-NON-VALIDO* ]]'
while IFS= read -r font; do
  [[ -z "$font" || "$font" == MANIFEST-NON-VALIDO ]] && continue
  t="$(curl -s -o /dev/null -w "%{http_code} %{content_type}" "$url/assets/$font")"
  check "font $font ($t)" '[[ "$t" == 200* && "$t" != *text/html* ]]'
  if [[ -f "build/web/assets/$font" ]]; then
    online="$(curl -sS "$url/assets/$font" | sha256sum | cut -d" " -f1)"
    local_sum="$(sha256sum "build/web/assets/$font" | cut -d" " -f1)"
    check "font $font uguale alla build" '[[ "$online" == "$local_sum" ]]'
  fi
done <<< "$fonts"

# 2.1.9: la mappa in un browser vero punta sul luogo giusto.
bash tool/collaudo_mappa.sh || fail=1

if [[ $fail -eq 0 ]]; then echo "COLLAUDO OK"; else echo "COLLAUDO ROSSO"; exit 1; fi
