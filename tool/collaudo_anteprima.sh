#!/usr/bin/env bash
# Collaudo del canale di anteprima (quinto giro, blocco M): SOLO LETTURA di
# pagine pubbliche (nessun accesso, nessun dato del viaggio). Controlla che
# il sito risponda, che la versione sia quella di pubspec.yaml e che le
# intestazioni di sicurezza ci siano. NON lanciarlo sui dati veri: non li
# tocca, ma lancialo tu quando vuoi. Uso: bash tool/collaudo_anteprima.sh URL
set -u
url="${1:-}"
if [[ -z "$url" || "$url" != https://amaterasutrip--* ]]; then
  echo "Uso: bash tool/collaudo_anteprima.sh https://amaterasutrip--CANALE.web.app"
  echo "(solo canali di anteprima, mai il sito vero)"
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

if [[ $fail -eq 0 ]]; then echo "COLLAUDO OK"; else echo "COLLAUDO ROSSO"; exit 1; fi
