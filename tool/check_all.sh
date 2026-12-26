#!/usr/bin/env bash
# Amaterasu Trip - esegue tutti i controlli automatici del progetto.
# Uso (dalla cartella principale, con Git Bash): bash tool/check_all.sh
# Ferma tutto al primo errore e stampa un riepilogo finale.
# Gli emulatori usano firebase.emulators.security-test.json e progetti
# "demo-*": non toccano mai il progetto Firebase reale.

set -u
cd "$(dirname "$0")/.."
ROOT="$(pwd)"
EMU_CONFIG="firebase.emulators.security-test.json"
RESULTS=()

step() {
  local name="$1"; shift
  echo ""
  echo "=================================================="
  echo " $name"
  echo "=================================================="
  if "$@"; then
    RESULTS+=("OK    $name")
  else
    RESULTS+=("FAIL  $name")
    summary
    echo ""
    echo "CONTROLLI FALLITI: $name"
    exit 1
  fi
}

summary() {
  echo ""
  echo "================ RIEPILOGO ================"
  for r in "${RESULTS[@]}"; do echo "$r"; done
}

# pub get prima di tutto: rigenera i testi tradotti (generate: true) prima
# dell'analisi, altrimenti dopo una modifica a pubspec.yaml l'analisi
# può partire mentre i file di lib/l10n sono in rigenerazione.
flutter_pub_get() { flutter pub get && flutter gen-l10n; }
flutter_analyze() { flutter analyze; }
# I test girano due volte: con le novità accese (come il sito) e spente
# (AMATERASU_ANTEPRIMA=false, la grafica di prima). Devono essere verdi
# in tutte e due.
flutter_tests() { flutter test; }
flutter_tests_off() { flutter test --dart-define=AMATERASU_ANTEPRIMA=false; }
# Giro 11, Parte 2: le novità della 2.1.0 (spente di serie) accese, come
# nella build di anteprima.
# Giro 12 (D): la 2.1.0 è accesa di serie; questo giro prova lo stato spento.
flutter_tests_210() { flutter test --dart-define=AMATERASU_210=false; }
l10n_check() { dart run tool/check_l10n.dart; }
functions_lint() { npm --prefix functions run lint; }
functions_build() { npm --prefix functions run build; }

node_tests() {
  local lib="$ROOT/functions/lib/account-deletion"
  node --test functions/test/budget-calc-parity.test.cjs \
    functions/test/budget-v2-parity.test.cjs \
    functions/test/budget-history.test.cjs \
    functions/test/delete-trip-storage.test.cjs \
    functions/test/trip-duplication-policy.test.cjs \
    functions/test/budget-declared-payment.test.cjs \
    functions/test/budget-expense-source.test.cjs \
    functions/test/transport-zone-plan.test.cjs \
    functions/test/trip-weather.test.cjs \
    functions/test/audit-changes.test.cjs \
    functions/test/budget-spending.test.cjs \
    functions/test/budget-spending-backfill.test.cjs \
    functions/test/app-check-monitor.test.cjs \
    functions/test/trip-permissions.test.cjs \
    functions/test/link-helpers.test.cjs \
    functions/test/budget-expense-receipt.test.cjs \
    functions/test/trip-drive-folders.test.cjs \
    test/web/pretty_links.test.cjs \
    test/web/fingerprint_fonts.test.cjs || return 1
  # Questi test ricevono il percorso del file compilato come argomento.
  node functions/test/account-deletion-cleanup-orchestrator.test.cjs \
    "$lib/account-deletion-cleanup-orchestrator.js" || return 1
  node functions/test/account-deletion-trip-inventory.test.cjs \
    "$lib/account-deletion-trip-inventory.js" || return 1
  node functions/test/firestore-account-deletion-cleanup-port.test.cjs \
    "$lib/firestore-account-deletion-cleanup-port.js" || return 1
}

emu_budget_rules() {
  firebase emulators:exec --config "$EMU_CONFIG" \
    --project demo-amaterasu-budget --only firestore,auth \
    "node functions/test/budget-firestore-rules-emulator.cjs"
}

emu_budget_privacy() {
  firebase emulators:exec --config "$EMU_CONFIG" \
    --project demo-amaterasu-budget-privacy --only firestore,auth \
    "node functions/test/budget-privacy-gate.cjs"
}

emu_budget_rc() {
  FIREBASE_FUNCTIONS_EMULATOR_HOST=127.0.0.1:15001 \
    firebase emulators:exec --config "$EMU_CONFIG" \
    --project demo-amaterasu-budget-rc --only firestore,auth,functions \
    "node functions/test/budget-rc-integration.cjs"
}

# Regole di Firebase Storage (storage.rules). Richiede
# "npm --prefix rules-tests install" (o "npm ci") una volta.
emu_storage_rules() {
  firebase emulators:exec --config "$EMU_CONFIG" \
    --project demo-amaterasu-storage --only storage \
    "node --test rules-tests/storage-rules.test.cjs"
}

# Regole Firestore: soggiorni (Hotel/Alloggi), regole generali (21 test),
# budget personale (B7.1), metodi di pagamento (B7.5.2) e sezioni del
# viaggio (rules-tests/sections: trasporti, prenotazioni, ...).
emu_firestore_rules() {
  firebase emulators:exec --config "$EMU_CONFIG" \
    --project demo-amaterasu-rules --only firestore \
    "node --test rules-tests/stays-rules.test.mjs && node --test rules-tests/firestore.rules.test.mjs && node --test rules-tests/feedback-rules.test.mjs && node rules-tests/b71-personal-budget-rules.cjs && node rules-tests/b752-payment-methods.cjs && node --test rules-tests/sections/*.test.mjs"
}

# "Segna come pagato": pagamenti dichiarati dal creditore e annullati.
emu_declared_payment() {
  FIREBASE_FUNCTIONS_EMULATOR_HOST=127.0.0.1:15001 \
    firebase emulators:exec --config "$EMU_CONFIG" \
    --project demo-amaterasu-budget-paid --only firestore,auth,functions \
    "node functions/test/budget-declared-payment.emulator.cjs"
}

# Regola dei 3 giorni (Spese v2): settleBudgetRevision e approveBudgetRevision
# con lo stesso blocco che applica la modifica.
# Giro 11, G e J (2.1.0): functions dei ruoli e dei link leggibili.
emu_roles_links() {
  FIREBASE_FUNCTIONS_EMULATOR_HOST=127.0.0.1:15001 \
    firebase emulators:exec --config "$EMU_CONFIG" \
    --project demo-amaterasu-links --only firestore,auth,functions \
    "node functions/test/roles-and-links.emulator.cjs"
}

# Giro 15 (2.1.4): il vecchio link di invito crea una richiesta di entrare.
emu_old_invite() {
  FIREBASE_FUNCTIONS_EMULATOR_HOST=127.0.0.1:15001 \
    firebase emulators:exec --config "$EMU_CONFIG" \
    --project demo-amaterasu-oldinvite --only firestore,auth,functions \
    "node functions/test/old-invite-request.emulator.cjs"
}

# Giro 12, A (2.1.0): ricevuta della spesa senza modifica da approvare.
emu_expense_receipt() {
  FIREBASE_FUNCTIONS_EMULATOR_HOST=127.0.0.1:15001 \
    firebase emulators:exec --config "$EMU_CONFIG" \
    --project demo-amaterasu-receipt --only firestore,auth,functions \
    "node functions/test/budget-expense-receipt.emulator.cjs"
}

# Giro 12, B (2.1.0): id delle sottocartelle Drive, solo l'Organizzatore.
emu_drive_folders() {
  FIREBASE_FUNCTIONS_EMULATOR_HOST=127.0.0.1:15001 \
    firebase emulators:exec --config "$EMU_CONFIG" \
    --project demo-amaterasu-drive --only firestore,auth,functions \
    "node functions/test/trip-drive-folders.emulator.cjs"
}

emu_settle_revision() {
  FIREBASE_FUNCTIONS_EMULATOR_HOST=127.0.0.1:15001 \
    firebase emulators:exec --config "$EMU_CONFIG" \
    --project demo-amaterasu-revision --only firestore,auth,functions \
    "node functions/test/budget-settle-revision.emulator.cjs"
}

# deleteTrip con le copertine in Storage (Firestore+Auth+Storage+Functions).
# Cancellazione account (1.113.0): note, checklist personali e budget
# privato dell'utente eliminati, uscita dai membri, proprietario fermato.
emu_account_deletion() {
  firebase emulators:exec --config "$EMU_CONFIG" \
    --project demo-amaterasu-deletion --only firestore \
    "node --test functions/test/account-deletion-trip-data.emulator.cjs"
}

emu_delete_trip_storage() {
  firebase emulators:exec --config "$EMU_CONFIG" \
    --project demo-amaterasu-delete-trip \
    --only firestore,auth,storage,functions \
    "node functions/test/delete-trip-storage.emulator.cjs normal"
}

# Stesso test con Storage irraggiungibile (porta chiusa 127.0.0.1:1, mai
# Google): deleteTrip deve dare errore e lasciare il viaggio intatto.
emu_delete_trip_storage_down() {
  FIREBASE_STORAGE_EMULATOR_HOST=127.0.0.1:1 \
    firebase emulators:exec --config "$EMU_CONFIG" \
    --project demo-amaterasu-delete-trip --only firestore,auth,functions \
    "node functions/test/delete-trip-storage.emulator.cjs storage-down"
}

step "flutter pub get e gen-l10n" flutter_pub_get
step "flutter analyze" flutter_analyze
step "flutter test (novità accese)" flutter_tests
step "flutter test (novità spente)" flutter_tests_off
step "flutter test (novità 2.1.0 spente)" flutter_tests_210
step "controllo traduzioni (l10n)" l10n_check
step "functions: lint" functions_lint
step "functions: build" functions_build
step "test node" node_tests
step "emulatore: regole budget" emu_budget_rules
step "emulatore: privacy budget" emu_budget_privacy
step "emulatore: integrazione budget" emu_budget_rc
step "emulatore: regole Storage" emu_storage_rules
step "emulatore: regole Firestore e soggiorni" emu_firestore_rules
step "emulatore: segna come pagato" emu_declared_payment
step "emulatore: regola dei 3 giorni" emu_settle_revision
step "emulatore: ruoli e link leggibili (2.1.0)" emu_roles_links
step "emulatore: vecchio link di invito (2.1.4)" emu_old_invite
step "emulatore: ricevuta della spesa (2.1.0)" emu_expense_receipt
step "emulatore: sottocartelle Drive (2.1.0)" emu_drive_folders
step "emulatore: cancellazione account e dati di viaggio" emu_account_deletion
step "emulatore: deleteTrip e copertine" emu_delete_trip_storage
step "emulatore: deleteTrip con Storage in errore" emu_delete_trip_storage_down

summary
echo ""
echo "TUTTI I CONTROLLI SUPERATI"
