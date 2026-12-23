# Report Spese v2 (15/12/2026)

Tutto dietro l'interruttore `amaterasuSpeseV2Enabled` (lib/core/config/
amaterasu_flags.dart), spento. Con l'interruttore spento l'app è identica
a prima (golden e test verdi a ogni passo). Si prova con
`flutter run -d chrome --dart-define=AMATERASU_ANTEPRIMA=true`.

Regola 7 (soldi): nessun calcolo che salva dati è cambiato. Le spese si
salvano con la stessa `BudgetApi.create` di oggi, in unità minime intere; i
calcoli nuovi sono solo in lettura. Nessun cambio a firestore.rules o
storage.rules, nessun deploy, nessun dato riscritto.

## Passi

| Passo | Branch | Versione | Stato |
|---|---|---|---|
| 1 Base | spese-v2/base | 1.128.0+152 | Fatto |
| 2 Nuova spesa | spese-v2/nuova-spesa | 1.129.0+153 | Parziale |
| 3 Home e Conti | spese-v2/home-e-conti | 1.130.0+154 | Parziale |
| 4 Budget, computer, report | spese-v2/budget-computer-report | 1.131.0+155 | Completato dopo |
| 5 Pulizia | spese-v2/pulizia | 1.132.0+156 | Fatto |
| Regola dei 3 giorni | spese-v2/regola-3-giorni | 1.133.0+157 | Fatto, da pubblicare |
| 4 completato | spese-v2/budget-computer | 1.134.0+158 - 1.136.0+160 | Fatto (tabella parziale) |

### 1 Base
- Conti più corti: `budget_min_transfers.dart` (app) e
  `functions/src/budget/budget-min-transfers.ts` (server), stessi casi in
  `test/fixtures/budget_v2_parity.json` (test di parità app e server).
- Regola dei 3 giorni per le modifiche alle spese di gruppo: solo calcolo
  (`expense_revision_auto_apply_policy.dart` e
  `budget-revision-auto-apply.ts`). Applicarla davvero vuol dire cambiare una
  funzione e fare il deploy: decisione tua.

### 2 Nuova spesa
- Fatto: popup al centro a passi (Quanto e cosa; Di gruppo o Solo mia, Già
  pagata / Da pagare / Prevista; Come si divide: Uguale, Importi, %, Parti con
  la parte di ognuno; Controlla e salva con la ricevuta facoltativa).
- Fatto: Spesa veloce da "Al volo" (fase Durante): importo e nome, parti
  uguali tra tutti.
- Fatto: un solo dialogo, i quattro "Crea spesa" passano da
  `spese_v2_create.dart`.
- Parziale (Shopping): "Comprato" apre la spesa già compilata e collegata;
  manca la riga "In Spese · pagato da" e il prezzo reale letto dalla spesa.
- Non fatto: dettaglio spesa nuovo (la modifica in attesa con i 3 giorni
  chiede la funzione sul server).
- Limiti: la valuta è quella di partenza; "Chi ha pagato" è solo chi crea
  (il server oggi non accetta altre persone come pagatori); niente "circa X €".

### 3 Home e Conti
- Fatto: "La tua situazione" e "Conti più corti" (con interruttore) in cima
  ai conti; lo storico dei rimborsi non si vede più qui (resta nell'Audit
  Trail). La voce "Conti" nella fase Dopo c'è dal passo 6j.
- Parziale: "Ho pagato" / "Confermo" / "Rifiuta" / "Mi ha pagato" restano il
  pannello rimborsi di oggi, spesa per spesa; un rimborso "corto" tra due
  persone senza una spesa in comune non si registra senza cambiare il server.
  L'interruttore dei Conti più corti non si ricorda tra le sessioni.
- Non fatto: Home Spese con filtri Gruppo / Personali, "Chiudi il viaggio"
  con i conti come passo 1, Hikari nei Conti.

### 4 Budget, computer, report
- Fatto: "Report spese" (CSV o PDF) solo nella pagina Esporta del viaggio;
  nella pagina Spese resta solo Aggiorna.
- Fatto (1.134.0): media al giorno nel riepilogo del budget (Del gruppo:
  media del gruppo e la tua; Il mio: una media), giorni dal primo
  all'ultimo giorno con spese.
- Fatto (1.135.0): sul computer due colonne (spese a sinistra, budget e
  grafici a destra) e la vista a tabella delle spese (solo lettura: modifiche
  e rimborsi restano nelle schede). Parziale: la tabella non si ordina
  toccando le colonne (usa l'ordine dei filtri) e non mostra la valuta
  di visualizzazione.
- Fatto (1.136.0): report spese dentro il PDF del viaggio (spunta "Aggiungi
  il report spese" nel blocco PDF di Esporta). Il PDF separato e il CSV
  restano nel blocco "Report spese".

### 5 Pulizia
- Guardiano `test/guardians/spese_v2_components_test.dart`: in
  lib/features/trips/budget/v2 nessun colore, testo scritto a mano, popup,
  pulsante o spazio fuori dai componenti comuni e dai token.
- Prove manuali: sezione 9 di docs/budget-checklist-prove-manuali.md.
- Migrazione dei dati: non serve. Le Spese v2 leggono e scrivono gli stessi
  documenti di oggi, quindi docs/design/SPESE-V2-MIGRAZIONE.md non è stato
  scritto.

## File del vecchio modulo che si potranno togliere (NON tolti)

Solo dopo il tuo ok e quando le Spese v2 saranno accese per tutti:
- lib/features/trips/budget/presentation/budget_create_dialog.dart
- budget_create_dialog_currency.dart, budget_create_dialog_kind.dart,
  budget_create_dialog_preview.dart, budget_create_dialog_save.dart,
  budget_create_dialog_weights.dart (stessa cartella)
- budget_create_section.dart (usato solo dal dialogo)
- il ramo "Esporta" del menu in
  lib/features/trips/presentation/pages/workspace/expenses/trip_expenses_export_button.dart
- lo storico dei rimborsi dentro budget_user_settlement_summary.dart

Restano: budget_dialog_chrome.dart e budget_currency_choice.dart (usati
anche altrove), tutti i calcoli e BudgetApi.

## Decisioni del 15/12/2026
1. Regola dei 3 giorni sul server: SÌ. Fatta: settleBudgetRevision con test
   con emulatori; approveBudgetRevision usa lo stesso blocco. Il deploy lo
   fai tu dopo il backup (ordine nelle note private).
2. Più persone in "Chi ha pagato": NO per ora. Idea 2.x: pagatori multipli
   (cambio della funzione di creazione e del popup, passo 2).
3. Parti mancanti del passo 4: fatte su spese-v2/budget-computer (media al
   giorno, due colonne e tabella sul computer, report nel PDF unico), dietro
   lo stesso interruttore.

## Da decidere
- Quando accendere le Spese v2 e poi togliere i file vecchi.
