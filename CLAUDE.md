# CLAUDE.md - Amaterasu Trip

Istruzioni fisse per chi lavora sul progetto (Claude incluso). Ripartenza:
"Riprendi da docs/PROGRESS-sezioni.md". Manuale: docs/manuale/.

## Cos'è
Piattaforma web per organizzare un viaggio (vacanza, weekend, giornata):
l'utente scrive, crea attività e raccoglie biglietti, mappe, spese, note.
NON usa AI. Flutter (lib/) + Firebase: Auth, Firestore, Storage, App Check,
Cloud Functions (functions/), Hosting (hosting/). Test delle regole in
rules-tests/. Obiettivo: la 2.0.0 come base definitiva (docs/v2.0.0/, privata).

## Chi sono
Principiante con Flutter e Firebase. Rispondi sempre in italiano semplice.
Fai tu le modifiche e spiega in breve cosa hai fatto e perché.

## Regole numerate
1. Valutare prima di modificare: in docs/PROGRESS-sezioni.md 3 righe (esiste
   già? modificare, estrarre in un modulo condiviso o unificare? cosa tocca e
   quali test). Riusare in modo IDENTICO, mai varianti nuove.
2. Branch sempre, mai su main. Commit sul branch a fine passo; push, unione
   su main e deploy solo quando lo chiedo io. Prima di modifiche grandi
   ricordami di fare commit.
3. Nessun deploy su Firebase (hosting, funzioni, regole) senza il mio ok.
   Quando lo chiedo, si pubblica sempre direttamente sul sito vero
   (amaterasutrip.web.app), senza canali di anteprima da farmi provare:
   prima check_all verde, poi segnare il rilascio online per tornare
   indietro, controllare il sito subito dopo e ripristinarlo se non va.
   La build del sito si fa SEMPRE con bash tool/build_rilascio.sh (cache
   pulita, controlli; se si ferma non si pubblica), poi
   bash tool/collaudo_anteprima.sh https://amaterasutrip.web.app.
4. firestore.rules e storage.rules: mai toccarle senza spiegarmi l'impatto,
   sempre con i loro test (rules-tests/).
5. Mai chiavi, segreti, .env o credenziali nel codice: il repository è
   PUBBLICO (anche docs/ è visibile su GitHub Pages). docs/v2.0.0/ resta fuori
   da Git. Chiavi pubbliche per natura (Firebase web, reCAPTCHA del sito) solo
   con un commento che lo dice.
6. Moduli approvati (bucket list, budget/spese, gestione viaggio,
   impostazioni, alloggi): nessun cambio di funzioni, dati o regole senza il
   mio ok. Ammesso il riordino (spostare, dividere, token del tema) con
   aspetto e comportamento identici e tutti i controlli verdi.
7. Soldi: i calcoli restano sul server, in unità minime intere; test del
   budget e di parità app/server identici prima e dopo, più le suite con gli
   emulatori.
8. Fine di ogni passo: bash tool/check_all.sh verde, versione in pubspec.yaml,
   voce delle Novità it/en (assets/changelog/changelog.json, poi
   bash tool/check_changelog.sh X.Y.Z), commit.
9. Versioni 1.MINORE.CORREZIONE+BUILD: funzioni nuove MINORE +1 e CORREZIONE a
   0; pulizie e correzioni CORREZIONE +1; BUILD +1 sempre. MAI 2.0.0 senza il
   mio ok esplicito.
10. Costi sotto 5 euro al mese: nessuna chiamata esterna in cicli o per card,
    foto Google solo al tocco, ogni API esterna in docs/audit/API-ESTERNE.md.
11. AtlasLantern (Desktop\AtlasLantern_v2) è SEMPRE E SOLO IN LETTURA: si
    studiano le sue soluzioni e si riscrivono qui con nomi e token Amaterasu;
    mai modificarne i file né copiarne chiavi o configurazioni Firebase.
12. Decisioni fisse: nessuna AI, solo web (Android deprecato), solo tema
    scuro, ruoli Organizzatore, Può modificare e Solo lettura (2.1.0,
    accesi di serie dal 24/12/2026; solo l'Organizzatore invita; tabella
    unica shared/trip-permissions.json), nessun registro errori né statistiche
    d'uso, l'app non è un navigatore (i percorsi aprono Google Maps), sempre e
    solo lo username delle persone.
13. Novità visibili dietro un interruttore in lib/core/config/amaterasu_flags.dart
    (spento finché non lo accendo io): gli utenti non devono vedere cambi a
    metà strada.
14. Grafica: stile attuale (tema scuro, toni caldi, token del tema) e
    docs/design/DIRETTIVE-UI.md. Nessun banner decorativo; restano la
    copertina del viaggio e la foto del luogo in testa alle card. Icona
    diversa per ogni sezione, stesso colore di accento. L'aspetto dei
    moduli approvati cambia solo dopo l'ok su docs/audit/COERENZA.md.
15. A ogni rilascio: voce nuova in cima al file delle Novità (it/en).

## Convenzioni del codice
- File sotto 200 righe, un compito per file; per dividere una schermata si
  usano i file `part` con `extension` sulla classe State.
- Ogni file Dart nostro inizia con 2-4 righe di commento in italiano. I file
  generati (lib/l10n/app_localizations*.dart, lib/firebase_options.dart) non
  si toccano.
- Testi solo in lib/l10n (app_it.arb e app_en.arb), chiavi con il prefisso
  dell'area. Colori, spazi e raggi solo dai token (AmaterasuColors,
  AmaterasuSpacing, AmaterasuRadius). Componenti comuni: vedi
  docs/manuale/GUIDA-STILE.md.
- Cloud Functions: una per file, riesportata da functions/src/index.ts.
- Test guardiani in test/ (popup, testi, intestazioni, colori, tooltip): un
  file nuovo che li viola li fa fallire.

## Stato (14/12/2026, versione 1.119.x)
Fatto: accesso (email, Google), profilo, impostazioni, gestione viaggio,
Home globale e Home del viaggio per fase (Prima/Durante/Dopo), bucket list,
alloggi, trasporti, prenotazioni, ristoranti, luoghi salvati, note, shopping,
checklist, ricordi (con mappa dei ricordi), Itinerario (giorno per giorno,
linea del tempo, mappa), Mappa del viaggio, Cerca, Statistiche, Meteo, Info
paese, Converti, Esporta, Audit Trail, budget e spese (con budget per
categoria, percentuali e parti), esportazione dei propri dati, cancellazione
dell'account con pulizia sul server.
Sicurezza: App Check in sola verifica sulle funzioni (log "appcheck-missing";
il blocco solo dopo log puliti e con il mio ok), CSP in sola osservazione
(log "csp-violation"), nosniff e Referrer-Policy attivi, informativa su
https://amaterasutrip.web.app/privacy/.
Prossimo: fase 1 di docs/v2.0.0/LANCIO.md (fondamenta invisibili).

## Mascotte Hikari
- Immagini in assets/mascot/hikari_<espressione>.webp (512 px, fondo
  trasparente). Generate con AI per conto di Yato. Decisione di Yato del
  22/12/2026: la 2.0.0 esce con queste immagini; vanno sostituite con
  immagini dai diritti chiari prima di vendere l'app.
- Un solo componente (AmaterasuMascot) e un solo posto per gli abbinamenti
  argomento -> espressione (hikari_mood.dart). Hikari non scrive mai da sola:
  tutto quello che dice sta in app_it.arb / app_en.arb, scritto a mano.
- Dove compare: popup comuni (conferma distruttiva = seria), riquadro di
  errore (rete = preoccupata), sezioni vuote (indica), ricerca senza
  risultati (confusa), Novità (saluta), suggerimenti (pensa), Home del
  viaggio (Prima = pronta, Dopo = festeggia). Al massimo una per schermata.
- Ferma con "Riduci animazioni"; dietro l'interruttore della mascotte.

## Documenti
docs/manuale/ (MANUALE, GUIDA-STILE, STATO-DEL-PROGETTO), docs/design/
(DIRETTIVE-UI, piani), docs/audit/ (costi, API esterne, conformità, audit),
docs/PROGRESS-sezioni.md (ultimi passi), docs/archivio/ (cronologia).
