# Avanzamento delle sezioni (lavoro a tappe)

Regole: un branch per tappa da main, un commit per passo,
`bash tool/check_all.sh` dopo ogni passo, poi release come la
1.13.0 (merge --no-ff, minor +1 e build +1, tag, push, regole
prima se cambiate, functions solo se cambiate, build web,
pagine di hosting/, deploy hosting, verifiche). Se un passo
fallisce ci si ferma. Ripartendo da una sessione nuova si
riprende dalla prima tappa non finita.

| Tappa | Stato | Branch | Versione |
|---|---|---|---|
| 0. Modulo Luogo condiviso (lib/core/places) | fatta, pubblicata il 22/11/2026 | feature/luogo-condiviso (eliminato) | 1.14.0+18 |
| 1. Hotel e alloggi, migliorie | fatta, pubblicata 1.15.0 il 22/11/2026 | feature/alloggi-migliorie | 1.15.0+19 |
| 2. Trasporti | fatta, pubblicata 1.16.0 il 23/11/2026 | feature/trasporti | 1.16.0+20 |
| 3. Prenotazioni | fatta, pubblicata 1.17.0 il 23/11/2026 | feature/prenotazioni | 1.17.0+21 |
| 4. Ristoranti | fatta, pubblicata 1.18.0 il 23/11/2026 | feature/ristoranti | 1.18.0+22 |
| 5. Luoghi salvati | fatta, pubblicata 1.19.0 il 23/11/2026 | feature/luoghi-salvati | 1.19.0+23 |
| 6. Note | fatta, pubblicata 1.20.0 il 23/11/2026 | feature/note | 1.20.0+24 |
| 7. Shopping e valigia | fatta, pubblicata 1.21.0 il 23/11/2026 | feature/shopping | 1.21.0+25 |
| 8. Ricordi | fatta, pubblicata 1.22.0 il 24/11/2026 | feature/ricordi | 1.22.0+26 |
| 9. Spese, esportazione CSV/PDF | fatta, pubblicata 1.23.0 il 24/11/2026 | feature/esporta-spese | 1.23.0+27 |
| 10. Analisi Drive e budget per categoria | fatta (solo analisi) | docs/analisi-drive-budget | - |

## Tappa 0 - Modulo Luogo condiviso

Commit:
- b01569b refactor(places): dati del luogo in lib/core/places
  (contatti, foto, cache, ponte JS web/amaterasu_place_info.js,
  provider di ricerca, controllo telefono/email).
- 1af6285 refactor(places): ricerca, carosello foto, pop-up
  Contatta e riempimento automatico condivisi; gli alloggi li
  usano con gli stessi 57 test di prima.
- c8a3cc9 docs: CLAUDE.md e questo file.
- c9fce93 release 1.14.0+18 (tag v1.14.0). Regole e functions
  invariate. Pubblicato l'hosting il 22/11/2026 con tutte le
  verifiche passate (pagine, version.json, manifest, .well-known,
  32 funzioni attive). La prima build era fallita per una cache
  vecchia in .dart_tool/flutter_build (plugin tolti nell'audit):
  svuotata quella cartella, la build è riuscita. Codice invariato.

Prove da fare sul sito (Hotel e alloggi deve funzionare come prima):
1. Nuovo alloggio: cerca un hotel su Google e sceglilo; nome,
   indirizzo, telefono e sito si compilano.
2. Scegli un secondo hotel: telefono e sito cambiano.
3. Sulla card scorri le foto e vedi gli autori.
4. Premi Contatta e prova Chiama, Scrivi, Apri e Copia.
5. Vista Elenco: foto piccola; vista Dettagli: nessuna foto.
6. Un alloggio senza luogo Google mostra il segnaposto con l'icona.

## Tappa 1 - Hotel e alloggi, migliorie

Commit:
- 4a739f5 docs: tappa 0 pubblicata.
- 6c9e9dd dati e regole: costo previsto (importo e valuta),
  cancellazione gratuita fino al, servizi inclusi, come
  arrivare; 5 campi facoltativi nuovi in firestore.rules (stays)
  con test in rules-tests/stays-rules.test.mjs.
- bfe24cf editor: sezioni "Costo e cancellazione" e "Servizi e
  come arrivare"; valuta predefinita = valuta del viaggio.
- 49c02ae viste: costo, servizi, come arrivare, etichetta della
  cancellazione gratuita (verde, rossa negli ultimi 3 giorni,
  spenta se passata); "Crea spesa" parte dal costo previsto.
- d040678 avviso solo informativo delle notti senza alloggio.
- Fuori programma: showTripStayEditor spostato in
  trip_stay_editor_dialog.dart (editor sotto le 200 righe).

Prove da fare sul sito:
1. Modifica un alloggio: scrivi un costo previsto, scegli la
   valuta e salva; la card mostra "Costo previsto".
2. Premi "Crea spesa": importo e valuta partono dal costo previsto.
3. Metti la cancellazione gratuita fra 10 giorni: etichetta verde.
4. Mettila fra 2 giorni: etichetta rossa con i giorni che
   mancano, anche in Elenco; in Dettagli compare l'icona di avviso.
5. Spunta colazione e Wi-Fi e scrivi "come arrivare": compaiono
   nella card.
6. Lascia una notte del viaggio senza alloggio: in cima compare
   l'avviso con la data; annullando un alloggio le sue notti
   diventano scoperte.
7. Togli costo, data e servizi: spariscono dalla card.
8. Su telefono la card e l'editor si leggono senza tagli.

## Tappa 2 - Trasporti

Commit:
- 7fb886e docs: tappa 1 pubblicata.
- 5a72938 modulo comune delle sezioni (lib/features/trips/sections),
  dati e regole dei trasporti (funzioni section* e blocco
  transports in firestore.rules, test in rules-tests/sections);
  tutte le sezioni nuove escluse da duplicateTrip (con test).
- 1cbba49 pagina Trasporti: tre viste ricordate, filtri, avvisi
  di coincidenza, editor, spesa collegata, eliminazione.
- Fuori programma: duplicateTrip esclude già anche le raccolte
  delle tappe 3-8, così le functions si pubblicano una volta.

Prove da fare sul sito:
1. Trasporti è vuota e invita ad aggiungere; premi "+".
2. Crea un volo: cerca l'aeroporto di arrivo su Google, metti
   orari e fusi orari, compagnia, numero, passeggeri e costo.
3. La card mostra percorso, partenza → arrivo con UTC e durata.
4. Crea un treno che parte 30 minuti dopo l'arrivo del volo:
   in cima compare l'avviso di coincidenza stretta.
5. "Crea spesa": categoria Trasporti, data e costo già messi.
6. Cambia vista (Elenco, Dettagli), ricarica: la vista resta.
7. Filtra per tipo e stato; un altro membro non vede "Elimina"
   sui tuoi trasporti, il proprietario sì.
8. Duplica il viaggio: la copia non ha trasporti.

## Tappa 3 - Prenotazioni

Commit:
- 8fe4652 docs: tappa 2 pubblicata.
- b631ff9 dati e regole (blocco reservations, test in
  rules-tests/sections) e filtro comune delle sezioni.
- 61180ab pagina Prenotazioni: tre viste, filtri, editor,
  spesa collegata (categoria Attività), eliminazione.

Prove da fare sul sito:
1. Prenotazioni è vuota; premi "+" e salva senza nome: compare
   il messaggio "Compila il campo «Nome»".
2. Crea un ingresso a un museo cercando il luogo su Google:
   la card mostra le foto e il pulsante Mappa.
3. Aggiungi data, ora, partecipanti e regole di cancellazione.
4. "Crea spesa": categoria Attività e titolo già messi.
5. Filtra per categoria e per stato; prova Prossimi/Passati.
6. Cambia vista e ricarica: la vista resta.
7. Un altro membro modifica ma non elimina la tua prenotazione.
8. Su telefono card ed editor si leggono senza tagli.

## Tappa 4 - Ristoranti

Commit:
- a89aab4 docs: tappa 3 pubblicata.
- be890e3 dati, regole (blocco restaurants: ognuno cambia solo il
  proprio voto) e servizio dei voti.
- 20a35f8 pagina Ristoranti: voti nella card, filtri per stato e
  prezzo, ordine, editor con contatti da Google, spesa collegata.

Prove da fare sul sito:
1. Aggiungi un ristorante cercandolo su Google: nome, telefono
   e sito si compilano; la card mostra le foto.
2. Scegli cucina, prezzo €€ e una prenotazione per 4 persone.
3. Vota SS; toccando di nuovo SS il voto si toglie.
4. Con un altro membro vota S: i conteggi si aggiornano e il
   tuo voto resta.
5. Ordina per voti, nome e prenotazione; filtra per prezzo.
6. "Contatta" e "Mappa" funzionano anche in Elenco e Dettagli.
7. "Crea spesa": categoria Cibo.
8. Su telefono card, voti ed editor si leggono senza tagli.

## Tappa 5 - Luoghi salvati

Commit:
- 26a4fa7 docs: tappa 4 pubblicata.
- f355e7a dati, regole (blocco savedPlaces) e lettura dei link di
  Google Maps (nome da /place/…, coordinate da @lat,lng o ?q=).
- 90e758e pagina Luoghi salvati.

Prove da fare sul sito:
1. Incolla un link di Google Maps di un luogo (dal browser):
   nome e posizione si compilano; salva.
2. Incolla un link corto (maps.app.goo.gl): il nome va scritto a
   mano, il link resta e si apre da "Google Maps".
3. Cerca un luogo su Google: la card mostra le foto.
4. La card dice "Aggiunto da" con il tuo nome.
5. Filtra per categoria; cambia vista e ricarica.
6. Il proprietario elimina un luogo di un altro membro; un
   membro non vede "Elimina" sui luoghi altrui.
7. Su telefono card ed editor si leggono senza tagli.

## Tappa 6 - Note

Commit:
- e3b29de docs: tappa 5 pubblicata.
- a6760e2 dati e regole (blocco notes: le private solo per
  l'autore, con test) e lettura con più richieste nel modulo comune.
- c882990 pagina Note: private, fissate, checklist, Info utili.

Prove da fare sul sito:
1. Crea una nota con "Usa il modello Info utili": è fissata
   in alto e ha Wi-Fi e numero di emergenza.
2. Crea una nota privata con una checklist di 3 voci.
3. Con un altro membro: la nota privata non si vede; la nota
   condivisa sì.
4. L'altro membro modifica una nota condivisa ma non può
   renderla privata (l'interruttore è spento).
5. Spunta una voce dalla card: il conteggio "1 di 3 fatte" cambia.
6. Filtra Condivise / Private; cambia vista e ricarica.
7. Il proprietario del viaggio elimina una nota condivisa di un
   altro; nessuno vede le note private altrui.
8. Su telefono card ed editor si leggono senza tagli.

## Tappa 7 - Shopping e valigia

Commit:
- e222ae3 docs: tappa 6 pubblicata.
- c1c7b12 dati e regole (blocchi shoppingItems e packingItems).
- cf9d283 pagina Shopping con schede Acquisti e Valigia.

Prove da fare sul sito:
1. Acquisti: aggiungi un regalo per un altro viaggiatore con
   budget stimato e negozio.
2. Dopo l'acquisto scrivi il prezzo reale e spunta "Comprato"
   dalla card.
3. "Crea spesa": categoria Shopping e importo dal prezzo reale.
4. Filtra Da comprare / Comprati e per persona.
5. Valigia: aggiungi voci per te, per un altro e per tutti, con
   quantità; spuntale dalla card.
6. Filtra la valigia per persona; cambia vista e ricarica.
7. Su telefono le due schede e gli editor si leggono senza tagli.

## Tappa 8 - Ricordi

Commit:
- c4ff93e docs: tappa 7 pubblicata.
- 46df481 dati, regole (blocco memories) e pagina Ricordi con
  diario (valutazione e momento del giorno, già dal prompt v2) e
  album esterni.

Prove da fare sul sito:
1. Scrivi la pagina di diario di oggi con 4 stelle e il momento
   del giorno.
2. Aggiungi un album: senza link non si salva; con il link di
   Google Foto sì, e "Apri l'album" lo apre.
3. La card dice "Scritto da" con il tuo nome.
4. Filtra Diario / Album, Prossimi / Passati; cambia vista e
   ricarica.
5. Un altro membro modifica il tuo diario ma non lo elimina.
6. Su telefono card ed editor si leggono senza tagli.

## Tappa 9 - Esportazione spese

Commit:
- e882527 pulsante "Esporta spese" nella pagina spese (unica riga
  aggiunta alla pagina approvata): CSV per Excel (separatore ";",
  virgola decimale in italiano, UTF-8 con BOM) e pagina da stampare
  o salvare come PDF dal browser. Solo lettura, una volta sola.
- Scelta: nessun pacchetto PDF aggiunto (quello diffuso non stampa
  i caratteri non latini); il PDF lo crea il browser con "Salva come
  PDF". File web/amaterasu_files.js caricato da web/index.html.
- Contenuto: spese condivise visibili a te e tue personali (data,
  titolo, categoria, stato, totale, chi ha pagato, quote, note),
  rimborsi, totali per valuta (annullate escluse), quota e pagato
  per persona.

Prove da fare sul sito:
1. Spese > icona Condividi > "CSV per Excel": si scarica spese.csv;
   aprilo con Excel: colonne separate, importi con la virgola.
2. Le spese annullate compaiono come "Annullata" ma non nei totali.
3. "PDF": si apre una scheda con le tabelle e la finestra di stampa;
   scegli "Salva come PDF".
4. Se il browser blocca i pop-up compare il messaggio: consenti i
   pop-up e riprova.
5. In inglese le colonne e gli stati sono in inglese.

## Tappa 10 - Analisi (solo lettura, nessuna modifica)

### a) Archivio Google Drive del viaggio
- Di chi è: del viaggiatore che crea il viaggio. Alla creazione
  sceglie una cartella del SUO Drive e l'app crea dentro una
  sottocartella col nome del viaggio
  (GoogleDriveArchiveService.createTripArchive).
- Permessi: l'app chiede solo lo scope drive.file (vede solo i file
  e le cartelle che crea lei). Non condivide la cartella con gli
  altri membri: nel codice non c'è nessuna chiamata ai permessi di
  Drive. Gli altri membri oggi NON possono aprire né scriverci.
- Metadati: nel documento del viaggio, campo cloudArchive
  (provider, folderId, folderName, folderUrl, accountEmail), scritto
  alla creazione e permesso da firestore.rules; nessun file su
  Firebase Storage.
- Limiti per le ricevute: (1) solo il creatore ha il token Drive, gli
  altri dovrebbero passare dal suo account o la cartella andrebbe
  condivisa (scrittura a ogni membro: serve la sua email Google e lo
  scope drive.file non basta per vedere file creati da altri);
  (2) ogni accesso chiede l'autorizzazione Google nel browser;
  (3) le spese private non devono finire in una cartella condivisa.
- Proposta: ricevute come LINK (già possibile col campo link) e, per
  chi vuole, "Allega" che carica nella PROPRIA cartella Drive di chi
  allega (non quella del viaggio), salvando nella spesa solo il link;
  per le spese private la cartella resta personale. Da decidere con
  BUDGET-2 (punto K del prompt v2).

### b) Budget previsto per categoria
- Esiste solo un budget personale complessivo e privato
  (budgetPrivateOwners/{uid}/settings/personalBudget: amountMinor e
  currency), con il calcolo dello speso
  (personal_budget_spending_calculator.dart). Non esiste un budget
  per categoria né di gruppo.
- Manca: importi per categoria (mappa categoria -> importo) nello
  stesso documento privato o in uno di gruppo, regole Firestore per i
  nuovi campi, confronto previsto/speso per categoria nella
  dashboard e avviso al superamento. Tocca regole e schermate del
  budget (approvato): si fa solo dopo l'ok, nell'analisi BUDGET-2.

# Prompt v2 (verso la 2.0.0)

Ordine: Passo 0, Passo 1, U1, 1b, sezioni, Crea spesa dalle sezioni,
extra A-H, nuove tappe 1-4, analisi Budget (K), documento Mappa e
Itinerario (L); poi stop per l'ok (COERENZA, HOME-VIAGGIO, BUDGET-2,
Mappa/Itinerario).

| Tappa v2 | Stato | Branch | Versione |
|---|---|---|---|
| Passo 0 - regole fisse in CLAUDE.md | fatta | docs/v2-regole-analisi | - |
| Passo 1 - INVENTARIO-UI, COSTI, API-ESTERNE, DIRETTIVE-UI | fatta | docs/v2-regole-analisi | - |
| U1 - componenti condivisi delle direttive | fatta, pubblicata 1.24.0 il 24/11/2026 | feature/ui-componenti | 1.24.0+28 |
| 1b parte 1 - filtri, valuta, nomi, allergeni, luoghi, foto | fatta, pubblicata 1.25.0 il 24/11/2026 | feature/stile-1b | 1.25.0+29 |
| 1b parte 2 - sezione Checklist | fatta, pubblicata 1.26.0 il 25/11/2026 | feature/checklist | 1.26.0+30 |
| Sezioni v2 - Trasporti | fatta, pubblicata 1.27.0 il 25/11/2026 | feature/trasporti-v2 | 1.27.0+31 |
| Sezioni v2 - Prenotazioni | fatta, pubblicata 1.28.0 il 25/11/2026 | feature/prenotazioni-v2 | 1.28.0+32 |
| Sezioni v2 - Ristoranti | fatta, pubblicata 1.29.0 il 25/11/2026 | feature/ristoranti-v2 | 1.29.0+33 |
| Sezioni v2 - Luoghi salvati | fatta, pubblicata 1.30.0 il 25/11/2026 | feature/luoghi-v2 | 1.30.0+34 |
| Sezioni v2 - Alloggi (aggiunte facoltative) | fatta, pubblicata 1.31.0 il 25/11/2026 | feature/alloggi-v2 | 1.31.0+35 |
| Sezioni v2 - Note | fatta, pubblicata 1.32.0 il 25/11/2026 | feature/note-v2 | 1.32.0+36 |
| Sezioni v2 - Shopping | fatta, pubblicata 1.33.0 il 25/11/2026 | feature/shopping-v2 | 1.33.0+37 |
| Sezioni v2 - Link utili ovunque (senza Spese) | fatta, pubblicata 1.34.0 il 25/11/2026 | feature/link-utili | 1.34.0+38 |
| Crea spesa dalle sezioni (+ link delle spese) | fatta, pubblicata 1.35.0 il 25/11/2026 | feature/crea-spesa | 1.35.0+39 |
| Chiusure: link nel testo delle note, test valuta trasporti, test selezione multipla | fatta, pubblicata 1.35.1 il 25/11/2026 | fix/chiusure-v2 | 1.35.1+40 |
| Extra A - Novità e versioni | fatta, pubblicata 1.36.0 il 25/11/2026 | feature/novita | 1.36.0+41 |
| Extra B - Sito installabile (PWA) | fatta, pubblicata 1.37.0 il 25/11/2026 | feature/pwa | 1.37.0+42 |
| Extra C - Fuso orario per città (migrazione non necessaria) | fatta, pubblicata 1.38.0 il 25/11/2026 | feature/fuso-citta | 1.38.0+43 |
| Extra D - Categorie personalizzate | fatta, pubblicata 1.39.0 il 25/11/2026 | feature/categorie | 1.39.0+44 |
| Extra D - Filtro per categoria personalizzata | fatta, pubblicata 1.40.0 il 25/11/2026 | feature/filtro-categorie | 1.40.0+45 |
| Extra E - Aspetto: piano | approvato il 25/11/2026 | - | - |
| Extra E1 - Preferenze Aspetto (modello e salvataggio) | fatta, pubblicata 1.41.0 il 25/11/2026 | feature/aspetto-e1 | 1.41.0+46 |
| Extra E2 - Pagina Impostazioni > Aspetto | fatta, pubblicata 1.42.0 il 25/11/2026 | feature/aspetto-e2 | 1.42.0+47 |
| Extra E3 - Dimensione del testo in tutta l'app | fatta, pubblicata 1.43.0 il 25/11/2026 | feature/aspetto-e3 | 1.43.0+48 |
| Extra E4 - Formato di data e ora nelle sezioni nuove | fatta, pubblicata 1.44.0 il 25/11/2026 | feature/aspetto-e4 | 1.44.0+49 |
| Extra E5 - Unità km/miglia | nulla da pubblicare: la scelta è salvata (E1), la useranno Mappa, Itinerario e Converti | - | - |
| Extra E6 - Valuta per le nuove voci | fatta, pubblicata 1.45.0 il 25/11/2026 | feature/aspetto-e6 | 1.45.0+50 |
| Extra E7 - Valuta di visualizzazione | fatta, pubblicata 1.46.0 il 25/11/2026 | feature/aspetto-e7 | 1.46.0+51 |
| Extra E8 - TEMA-CHIARO.md | fatta (solo documento, nessun rilascio) | docs/tema-chiaro | - |
| Extra F - Assistenza e privacy | fatta, pubblicata 1.47.0 il 25/11/2026 | feature/assistenza | 1.47.0+52 |
| Extra G - Caricamento con il sole | fatta, pubblicata 1.48.0 il 25/11/2026 | feature/caricamento | 1.48.0+53 |
| Extra H - Verifica finale | fatta (vedi sotto) | docs/verifica-finale | - |
| Nuova tappa 1a - Converti | fatta (pubblicazione: vedi tappa seguente) | feature/converti | 1.49.0+54 |
| Nuova tappa 1b - Meteo | fatta | feature/meteo | 1.50.0+56 |
| Nuova tappa 1c - Info paese | fatta | feature/info-paese | 1.51.0+57 |
| Nuova tappa 2a - Cerca nelle sezioni | fatta | feature/cerca-globale | 1.52.0+58 |
| Nuova tappa 2b - Risalto del risultato | fatta | feature/cerca-evidenzia | 1.53.0+59 |
| Nuova tappa 2c - Cerca in spese e bucket list | fatta | feature/cerca-spese-bucket | 1.54.0+60 |
| Nuova tappa 3a - Calendario .ics | fatta | feature/calendario-ics | 1.55.0+61 |
| Nuova tappa 3b - Statistiche | fatta | feature/budget-totali-condivisi | 1.56.0+62 |
| Nuova tappa 3c - PDF del viaggio | fatta | feature/pdf-viaggio | 1.57.0+63 |
| Nuove tappe 1-4 | da fare | - | - |
| K - BUDGET-2 (solo analisi) | da fare | - | - |
| L - MAPPA-ITINERARIO (solo documento) | da fare | - | - |

## U1 - Componenti condivisi delle direttive
Valutazione (regola 1): (a) esistevano AmaterasuPrimaryButton (56, tutta
larghezza), AlertDialog sparsi, i blocchi aperti dell'editor sezioni;
(b) nuovi componenti in lib/core/widgets riusati in modo identico, il
pulsante da 56 resta per le schermate di accesso; (c) toccano solo il
modulo sections (non i moduli approvati); test nuovi e test delle
sezioni aggiornati (doppia conferma, matita in alto).

Commit:
- f1da8d5 AmaterasuButton (principale, secondario, terziario,
  distruttivo), AmaterasuEditButton (matita; "Modifica" su schermo
  largo), showAmaterasuSheet (pannello dal basso sul telefono,
  finestra al centro su schermo largo), confirmAmaterasuAction (doppia
  conferma per le azioni distruttive, nello stesso pannello),
  AmaterasuFoldSection (sezione a tendina con riepilogo). Le sezioni
  nuove li usano: blocchi a tendina, Salva/Annulla, matita in alto
  nella card, eliminazione con doppia conferma.
- Da completare nella tappa delle sezioni: riepiloghi delle sezioni
  chiuse e "solo la sezione essenziale aperta in creazione" editor per
  editor (oggi i blocchi partono aperti); su errore restano aperti.

Prove da fare sul sito:
1. In una sezione nuova (es. Trasporti) tocca il titolo di un blocco
   dell'editor: si chiude e si riapre.
2. Su schermo largo la card mostra "Modifica" con la matita in alto; su
   telefono solo la matita.
3. Elimina un elemento: pannello rosso, poi "Sei sicuro?" e "Sì,
   conferma"; su telefono il pannello sale dal basso.
4. Salva e Annulla dell'editor hanno lo stesso aspetto in tutte le
   sezioni nuove.

## 1b - Correzioni di stile (parte 1: punti 1, 2, 3, 4, 5, 7)
Valutazioni (regola 1):
- Nomi: (a) il budget usa già lo username (BudgetApi.travelers); (b)
  funzione condivisa tripMemberShownName; (c) cambia il provider dei nomi
  di alloggi e sezioni; test del nome. Le impostazioni del viaggio
  (approvate) mostrano ancora il nome completo: in COERENZA.
- Filtri: (a) componente degli alloggi; (b) estratto in
  lib/core/widgets/filters con chiavi e testi identici; (c) alloggi (77
  test invariati) e tutte le sezioni nuove; test aggiornati.
- Valuta: (a) pulsante e pannello del budget, copiati in 3 file; (b)
  budget_currency_choice.dart usato dal dialogo spese (272 test del
  budget invariati), da alloggi e sezioni; toolbar e budget personale
  hanno ancora la loro copia (TODO(audit) C7); (c) nessun calcolo
  toccato.
- Allergeni/diete: nuovi campi dei ristoranti; regole del blocco
  restaurants ampliate (solo campi nuovi), test regole e widget.
- Luoghi salvati: contatti (telefono, sito) da Google; regole del blocco
  savedPlaces ampliate, test.
- Foto: carosello condiviso: nella card solo la prima foto, conteggio e
  "Google Maps"; visore al tocco con fino a 5 foto e autori; test.

Commit: f33b7cd nomi, da3cbdb filtri, fb828ce valuta, 5cbb8ec allergeni
e diete, 0e59d21 contatti dei luoghi salvati, 00b524f foto.

Impatto su firestore.rules: solo campi facoltativi nuovi nei blocchi
restaurants (allergens, allergenNotes, diets) e savedPlaces (phone,
website); permessi invariati.

Prove da fare sul sito:
1. In Trasporti un solo pulsante "Filtri": apre il pannello, il numero
   dei filtri attivi compare sul pulsante, "Azzera filtri" li toglie.
2. Negli alloggi i filtri funzionano come prima.
3. Costo previsto (alloggi, trasporti, ristoranti, shopping): il
   pulsante "Valuta: EUR" apre lo stesso pannello di ricerca del budget.
4. Nelle sezioni nuove passeggeri, ospiti e autori mostrano lo username.
5. Ristorante: spunta Glutine e Arachidi e "Vegano": la card mostra
   "Da segnalare: …" e l'etichetta; filtro Allergeni sì/no.
6. Luogo salvato cercato su Google: telefono e sito compilati;
   "Contatta" funziona.
7. Card con foto: si vede una sola foto con "Google Maps" e il numero
   di foto; toccandola si apre il visore con frecce e autori.

## 1b parte 2 - Sezione Checklist
Valutazione (regola 1): (a) esistevano la lista valigia di Shopping e la
checklist dentro le Note; (b) nuova sezione Checklist con il modulo comune
delle sezioni e i componenti U1 (sezioni a tendina, pannello, doppia
conferma), la valigia di Shopping si importa e la scheda Valigia sparisce;
(c) nuovo blocco checklists nelle regole (liste personali solo per
l'autore, al massimo 300 voci), duplicateTrip la esclude (functions da
ripubblicare), test di regole e widget.

Commit: 1cfcdb0 dati, regole e modelli pronti; de974c7 pagine Checklist,
import della valigia, Shopping senza scheda Valigia.

Impatto su firestore.rules: nuovo blocco checklists (membri leggono le
liste condivise e le proprie personali; eliminano autore o proprietario,
mai le personali altrui). Nessun blocco esistente cambiato.

Prove da fare sul sito:
1. Altro > Checklist > "+": scegli Valigia e salva: 3 categorie, 17 voci.
2. Spunta voci dalla lista: barra della categoria e "x su y" cambiano;
   un altro membro vede le spunte.
3. Scrivi un numero nella casella della quantità e premi Invio.
4. Aggiungi una voce in fondo a una categoria e una nuova categoria.
5. Tocca una voce: cambia assegnatario (username) o eliminala (doppia
   conferma).
6. Filtri: Da fare / Fatte e per persona; tieni premuta una voce e
   trascinala per riordinare (senza filtri attivi).
7. Menu: Azzera le spunte, Duplica la lista, Stampa, Esporta CSV.
8. Lista personale: un altro membro non la vede. Se avevi voci nella
   vecchia Valigia di Shopping compare "Importa la lista valigia".

## Sezioni v2 - Trasporti
Valutazione (regola 1): (a) esistevano posti come testo libero, avvisi di
coincidenza e orari con fuso; (b) nuovi dettagli raccolti in un campo
"extras" del trasporto, scali calcolati dagli orari già salvati (nessuna
API), stato del volo come semplice link; (c) tocca solo il blocco
transports delle regole e le funzioni section*; test di regole e widget.

Commit: 1f2de63.

Nota tecnica sulle regole: Firestore conta al massimo 1000 operazioni per
ogni controllo. Il documento di un trasporto con tutti i campi lo
superava. Soluzione: funzioni section* più corte ("il campo non c'è,
oppure è valido"), controlli leggeri (autore, data del server) per primi,
testi del blocco transports scritti in linea, nuovi campi raggruppati in
"extras". Conseguenza: nei blocchi nuovi un campo presente ma vuoto (null)
viene rifiutato; l'app non li scrive mai.

Prove da fare sul sito:
1. Due voli con lo stesso codice di prenotazione (Roma→Doha, Doha→Tokyo):
   sulla seconda card compare "Scalo di … a Doha".
2. Nel blocco "Posti, check-in e noleggio" scrivi Lettera e Posto di un
   passeggero: la card mostra "Posti: username C · 23A".
3. Un volo fra più di 24 ore mostra "Check-in apre tra …"; con il link del
   check-in compare il pulsante.
4. "Arriva in aeroporto entro le …" è 2 ore prima della partenza (o i
   minuti che scegli).
5. "Stato del volo" apre FlightAware con il numero del volo.
6. Un noleggio auto mostra carburante e franchigia.

## Sezioni v2 - Prenotazioni
Valutazione (regola 1): (a) esistevano stato (da prenotare / prenotato /
annullato), codice e partecipanti; (b) nuovi campi aggiunti al modello
esistente, scadenza mostrata con l'etichetta comune TripSectionChip, QR
generato nel browser con il pacchetto qr_flutter (nessuna API, nessun
file); (c) tocca solo il blocco reservations delle regole; test di regole,
modello, card, biglietto ed editor.

Commit: 33688ef.

Prove da fare sul sito:
1. Prenotazione "da prenotare" con "Da prenotare entro il" fra 2 giorni:
   l'etichetta sulla card è rossa; fra un mese è dorata.
2. Passando a "prenotato" la scadenza non compare più.
3. Intestatario e numero di biglietti compaiono nella card.
4. Con il codice del biglietto compare "Mostra biglietto": si apre a
   schermo intero con il QR e il codice sotto; "Chiudi" torna all'elenco.
5. Il QR si legge con la fotocamera di un telefono.

## Sezioni v2 - Ristoranti
Valutazione (regola 1): (a) esistevano dieta e allergeni, fascia di
prezzo €-€€€€ scritta a mano, stato "provato" e contatti Google nel
modulo Luogo; (b) orari e prezzo aggiunti alla stessa richiesta Google
dei contatti nel modulo condiviso lib/core/places (nessun costo in più),
cambio con il servizio Frankfurter già usato dal budget (solo lettura),
stelle spostate in un modulo comune (tripSectionStars, usato anche dai
Ricordi); (c) tocca il blocco restaurants delle regole (triedRating,
triedNote); test di regole, orari, pannello ed editor.

Commit: a568221.

Dieta: già fatta nella 1.25.0. Gli orari non si salvano: si leggono solo
toccando "Orari e prezzi".

Prove da fare sul sito:
1. Ristorante con luogo Google: nella card compare "Orari e prezzi";
   toccandolo si vedono gli orari della settimana.
2. Con una prenotazione in un giorno di chiusura compare l'avviso rosso
   "risulta chiuso" (solo informativo).
3. Se Google ha la fascia di prezzo, compare "Prezzo indicativo…" e, se
   la valuta è diversa da quella del viaggio, "Circa … al cambio di oggi".
4. Stato "provato": nell'editor compaiono stelle e "Com'è stato"; la
   card mostra le stelle e la nota.
5. Nei Ricordi le stelle si vedono come prima.

## Sezioni v2 - Luoghi salvati
Valutazione (regola 1): (a) esistevano luogo Google, contatti, categoria
e il pannello "Orari e prezzi" dei ristoranti; (b) il pannello e il suo
pulsante sono stati spostati nel modulo comune delle sezioni
(TripSectionHoursButton, stesso comportamento nei ristoranti) e riusati
identici; il prezzo d'ingresso usa i campi e il selettore di valuta del
costo comune; l'elenco comune ha ora i titoli di gruppo (groupOf); (c)
tocca il blocco savedPlaces delle regole; test di regole, dati, ordine,
gruppi, filtro ed editor.

Commit: ead63cc, 885aa4e.

Categorie personalizzate: rinviate al componente D (tappe extra), così
si fanno una volta sola per tutte le sezioni.

Prove da fare sul sito:
1. Nell'editor, blocco "Visita": priorità SS/S/A/B, Visitato, giorno,
   zona, tempo, prezzo d'ingresso con valuta e link dei biglietti.
2. L'elenco parte ordinato per priorità (SS in alto).
3. Filtri > Ordina "Per zona" e "Per giorno": compaiono i titoli dei
   gruppi; i luoghi senza zona o giorno sono in fondo.
4. Filtro "Da visitare" nasconde i visitati; i visitati appaiono attenuati.
5. "Orari e prezzi" sui luoghi Google; con il giorno previsto in un
   giorno di chiusura compare l'avviso.

## Sezioni v2 - Alloggi (solo aggiunte facoltative)
Valutazione (regola 1): (a) esistevano servizi, "come arrivare", costo
previsto e il selettore di valuta comune; (b) le aggiunte sono raccolte
in un campo "extras" (come nei trasporti) con una sezione nuova
dell'editor e righe nuove nella card che compaiono solo se compilate; il
resto del modulo approvato non cambia; (c) tocca il blocco stays delle
regole (chiave extras e funzione validStayExtras); test di regole, dati,
card ed editor.

Commit: 0a094bb.

Impatto sulle regole: un alloggio può avere in più il campo "extras"
(codice porta, Wi-Fi, istruzioni, orario di arrivo tardivo, contatto
reception, tassa di soggiorno con valuta e persone); tutto il resto è
controllato come prima. Con tutti i campi insieme si superava il limite di
1000 operazioni di Firestore: ogni testo di "extras" ha un solo controllo
(che verifica anche che sia un testo).

Prove da fare sul sito:
1. Nell'editor di un alloggio c'è la sezione "Arrivo, accesso e tassa".
2. Codice porta e Wi-Fi compaiono nella card solo se compilati.
3. Arrivo tardivo e reception: "Arrivo alle 23:30 · Reception: …".
4. Tassa a persona per notte: la card mostra il totale (notti × persone;
   se "persone" è vuoto si usano gli ospiti).
5. Un alloggio già salvato senza queste aggiunte appare come prima.

## Sezioni v2 - Note
Valutazione (regola 1): (a) esistevano note private, checklist e il
modello "Info utili"; (b) la formattazione di base è un modulo comune
delle sezioni (tripSectionRichText, attivato con TripSectionLine
formatted) così altre sezioni potranno riusarla; gli elementi da
collegare si leggono una volta sola con i negozi esistenti, solo
aprendo "Collega"; (c) tocca il blocco notes delle regole (linkSection,
linkId, linkName); test di regole, testo formattato, card ed editor.

Commit: dcfdcb9.

"Link utili" nelle note: arriva con la tappa "Link ovunque" (campo comune
per tutte le sezioni).

Prove da fare sul sito:
1. Nota nuova: tre modelli (Info utili, Frasi utili, Contatti).
2. Barra sopra il testo: Titolo, Elenco, Grassetto; nella card il titolo è
   in grassetto, le righe "- " diventano punti elenco.
3. "Collegata a" > Collega: compaiono alloggi, trasporti, prenotazioni,
   ristoranti e luoghi del viaggio; la card mostra "Collegata a …".
4. Il collegamento si toglie con l'icona accanto.

## Sezioni v2 - Shopping
Valutazione (regola 1): (a) esistevano "per chi" (un viaggiatore),
comprato e la spunta dalla card; le priorità SS/S/A/B esistevano nei
luoghi salvati; (b) la priorità è ora un modulo comune
(TripSectionPriority, usato da luoghi salvati e shopping); l'editor usa
uno stato a parte (trip_shopping_draft.dart) come le prenotazioni; (c)
tocca il blocco shoppingItems delle regole (forText, priority,
boughtByUid); test di regole, card ed editor.

Commit: df35f7f.

Prove da fare sul sito:
1. Editor: "Per chi (scritto da te)" accetta anche chi non viaggia
   (es. Nonna), insieme al viaggiatore scelto.
2. Priorità SS/S/A/B: la lista mette in alto le SS.
3. Spuntando "comprato" dalla card compare "Comprato da <username>".
4. Togliendo la spunta "Comprato da" sparisce.

## Sezioni v2 - Link utili ovunque
Valutazione (regola 1): (a) la bucket list ha il suo campo "Link utili"
(elenco di indirizzi) e le card delle sezioni mostravano già i link come
chip; (b) creato il campo comune AmaterasuLinksField in lib/core/links con
lo stesso aspetto e comportamento di quello della bucket list (che resta
com'è, approvata), il blocco TripSectionLinksBlock e TripSectionLinks
(campo usefulLinks, al massimo 10); (c) tocca le regole delle sezioni
nuove (funzione sectionLinks e chiave usefulLinks); test di regole, dati,
editor e card.

Commit: 4715b67.

Dove: Trasporti, Prenotazioni, Ristoranti, Luoghi salvati, Note,
Shopping, Ricordi (blocco "Link utili" in fondo all'editor, chip con il
nome del sito nella card) e voci della Checklist (fino a 3 link nella
scheda della voce, chip sotto la voce).

Spese: NON fatto. La funzione del server che crea e modifica le spese
(Cloud Function del modulo soldi, approvato) non ha un campo link:
servirebbe cambiarla. Come chiesto dal prompt mi fermo qui e aspetto
l'ok.

Impatto sulle regole: (1) nelle sezioni nuove è ammesso il campo
usefulLinks (fino a 10 indirizzi http/https senza spazi, controllati
insieme con un solo confronto; il limite di 2048 caratteri per link resta
nell'app). (2) Le funzioni comuni section* (luogo, giorno, ora, fuso) e i
testi brevi dei trasporti ora usano un solo controllo per campo, con lo
stesso significato: senza questo, un trasporto con tutti i campi più
costo e spesa collegata superava già il limite di 1000 operazioni di
Firestore (problema presente dalla 1.27.0, ora risolto e coperto da un
test). Le regole degli alloggi, del budget e della bucket list non
cambiano.

Prove da fare sul sito:
1. In ogni editor delle sezioni elencate c'è "Link utili" in fondo:
   aggiungi due link, salva; nella card compaiono come chip col sito.
2. Un link senza http:// o https:// non si salva e compare l'errore.
3. Nella Checklist apri una voce, aggiungi un link: compare sotto la voce.
4. Un trasporto con molti campi compilati, costo e spesa collegata si
   salva senza errori.

## Crea spesa dalle sezioni
Valutazione (regola 1): (a) le sezioni aprivano già il dialogo spese del
budget con valori iniziali; nessun secondo dialogo; (b) le correzioni sono
fatte nel dialogo del budget (nuovo file part budget_create_dialog_kind.dart)
e valgono ovunque; i nomi erano già gli username (listTripMembers); (c)
tocca la Cloud Function createBudgetExpense solo per due campi facoltativi
validati (source e link, modulo budget-expense-source.ts con test), nessun
cambiamento ai calcoli; test di regressione del budget prima e dopo (270
test Flutter + 3 suite con emulatori, tutti verdi).

Commit: b3e28a2.

Cosa cambia nel dialogo spese:
1. Tipo: "Con tutti", "Con alcune persone", "Anticipata per altri" (chi
   crea non partecipa) e "Personale" (non dalle sezioni, come prima).
2. "Totale da dividere / Per persona": per persona il totale è prezzo ×
   partecipanti, calcolato prima dell'invio e mostrato nel riepilogo.
3. Pulsante "Tutti" sopra i viaggiatori.
4. Link facoltativo (validato http/https).
5. Dalle sezioni e dagli alloggi la spesa ricorda la sezione di origine;
   nel dettaglio della spesa il riquadro "Origine e link" ha "Vai al
   trasporto / all'alloggio / …" e il link.

Selezione di più persone: con i test automatici il dialogo seleziona
correttamente più viaggiatori (anche a larghezza telefono e dalle
sezioni). Non ho trovato la causa del problema segnalato: servono i passi
esatti (da quale schermata, con quanti viaggiatori, telefono o computer).

Prove da fare sul sito:
1. Da un trasporto: "Crea spesa" > "Con tutti" > tutti selezionati.
2. "Per persona" 12 € con 3 persone: il riepilogo mostra 36 €.
3. "Anticipata per altri": tu non sei tra i partecipanti.
4. Nel dettaglio della spesa creata: "Origine e link" > "Vai al trasporto".
5. Una spesa creata dalla pagina spese senza link: nessun riquadro nuovo.
6. Prova a selezionare due persone e dimmi se il problema c'è ancora.

## Chiusure dopo la 1.35.0
1. Note: gli indirizzi web scritti nel testo (http/https) diventano link
   da toccare e si aprono con AmaterasuLinkOpener (lib/core/links), come
   i Link utili. Il punto o la virgola finale restano fuori dal link.
   Modulo comune tripSectionRichText (parametro onLink).
2. Test della valuta dei trasporti rimesso: budgetCurrencyChoices ha ora
   un punto di sostituzione solo per i test (budgetCurrencyFetch); l'app
   usa sempre Google come prima. Il test sceglie JPY da una lista finta.
3. Selezione di più persone nel dialogo spese, percorsi provati con test:
   - dialogo aperto da solo, finestra larga, tocco sul nome (3 persone);
   - dialogo "solo condivisa" a larghezza telefono (390), tocco sulla
     casella (3 persone);
   - "Con tutti", togli una persona, pulsante "Tutti";
   - dalla card di un trasporto ("Crea spesa"), tocco sul secondo
     viaggiatore: selezionati in due.
   Non provati (servono il sito vero o i tuoi passi): l'elenco dei membri
   letto dal server (listTripMembers) con viaggiatori reali, il pannello
   delle revisioni di una spesa già creata, il telefono vero (tocco).

Prove da fare sul sito:
1. Nota con "Sito: https://…" nel testo: il link si apre in una scheda.
2. "Crea spesa" da un trasporto con due persone: selezionale entrambe.

## Extra A - Novità e versioni
Valutazione (regola 1): (a) esisteva solo la riga "Versione" nelle
Impostazioni > Informazioni app (senza azione) e nessun file delle
novità; (b) nuovo modulo comune lib/core/changelog (lettura del file,
pannello "Cosa c'è di nuovo", elenco versioni) con il pannello comune
AmaterasuSheet; nelle Impostazioni (approvate) cambia solo il tocco sulla
versione, come chiesto dal prompt; (c) tocca router (avvolge la shell
globale), firebase.json (cache), pubspec (asset); test del file, "una
volta sola", pannello ed elenco.

1. All'apertura, se la versione installata è diversa dall'ultima vista,
   compare UNA volta "Novità della versione X" (solo quella versione, in
   italiano o inglese). Alla prima installazione non compare nulla.
2. Impostazioni > Informazioni app > Versione: tutte le versioni a
   tendina, la più recente aperta in alto, con data e novità.
3. File unico assets/changelog/changelog.json (it/en), ricostruito dai
   tag dalla 1.10.0. Regola di rilascio: bash tool/check_changelog.sh
   X.Y.Z è il primo passo del rilascio (si ferma se manca la voce) e un
   test controlla la versione di pubspec. Scritto nel README.
4. Aggiornamento automatico: il sito non aveva regole di cache, quindi il
   browser poteva tenere la versione vecchia fino a un'ora. Ora tutte le
   pagine e i file hanno "Cache-Control: no-cache" (firebase.json): alla
   riapertura si carica la nuova versione, senza avvisi. La verifica
   dopo la pubblicazione controlla l'intestazione sul sito vero.

Prove da fare sul sito:
1. Apri il sito dopo questa pubblicazione: compare "Novità della versione
   1.36.0" una sola volta (riaprendo non ricompare).
2. Impostazioni > Informazioni app > tocca "Versione": elenco a tendina.
3. Lascia una scheda aperta, alla prossima pubblicazione ricaricala: vedi
   la versione nuova senza svuotare la cache.

## Extra B - Sito installabile come app (PWA)
Valutazione (regola 1): (a) il manifest era già quasi pronto (nome,
standalone, icone 192/512 anche maskable, tutte esistenti) ma nessun
service worker veniva registrato: il caricatore di Flutter lo registra solo
se richiesto (ed è deprecato); (b) aggiunto un service worker minimo
(web/amaterasu_sw.js) senza cache né offline, registrato da index.html;
manifest con id, start_url e scope "/"; meta per iPhone; (c) tocca solo
web/; test sui file e verifica dopo la pubblicazione (service worker e
manifest standalone sul sito vero).

Perché l'icona apriva Chrome: senza un service worker registrato Android
creava un semplice collegamento al sito invece di installare l'app.

Prove da fare sul sito:
1. Android, Chrome: menu ⋮ > "Installa app" (o il banner); l'icona apre
   l'app a tutto schermo, senza barra degli indirizzi. Se c'era il vecchio
   collegamento, toglilo e installa di nuovo.
2. iPhone, Safari: Condividi > "Aggiungi alla schermata Home"; si apre a
   tutto schermo.
3. Computer, Chrome: icona "Installa" nella barra degli indirizzi.

## Extra C - Fuso orario per città
Valutazione (regola 1): (a) solo i trasporti avevano un fuso, scelto da
un elenco di scarti "UTC+1/+9"; prenotazioni e ristoranti solo l'ora
locale; (b) nuovo modulo comune lib/core/time_zones (ricerca della città
con Open-Meteo, ora e scarto con Intl del browser, pulsante con lo stesso
aspetto del selettore valuta) usato identico in trasporti, prenotazioni
e ristoranti; (c) tocca le regole dei tre blocchi (extras dei trasporti;
zone e zoneCity di prenotazioni e ristoranti), con test.

Come funziona: scegli la città, l'app salva il fuso (es. Europe/Rome) e la
città, e per i trasporti ricalcola l'offset del giorno del viaggio (ora
legale compresa). L'ora scritta non cambia mai. Senza città tutto resta
come prima: i trasporti vecchi mostrano ancora "(UTC+01:00)".

Migrazione dei dati: NON NECESSARIA (decisione del 25/11/2026). C'era un
solo trasporto di prova, che correggi a mano scegliendo la città. Lo
script che scrive non è stato scritto; resta solo il rapporto in sola
lettura qui sotto, come documentazione.
- Script di sola lettura functions/scripts/migrate-transport-zones-dry-run.cjs
  (piano in transport-zone-plan.cjs, con test). Aggiunge solo il nome del
  fuso equivalente all'offset salvato (es. +01:00 -> Etc/GMT-1), verificato
  data per data; non cambia offset, date né orari.
- Risultato sul progetto vero (25/11/2026): trasporti 1 letto, 1 da
  aggiornare, 0 saltati; prenotazioni 0; ristoranti 0 (non hanno fusi
  salvati: nulla da migrare).
- Esempio trasporto: prima departureOffset "+01:00" (13/08/2027 15:35),
  arrivalOffset "+09:00" (14/08/2027 17:35), extras senza fusi; dopo
  uguale + extras.departureZone "Etc/GMT-1", extras.arrivalZone "Etc/GMT-9".
  Visibile: identico ("15:35 (UTC+01:00)").
- Nota: il 13 agosto in Italia c'è l'ora legale (+02:00). Se il trasporto
  parte dall'Italia, l'offset salvato +01:00 era probabilmente da
  correggere: dopo il tuo ok basta riaprirlo e scegliere la città.

Prove da fare sul sito:
1. Trasporto: tocca "Fuso orario", scrivi "venezia", Cerca, scegli: il
   pulsante mostra "Venezia, ora locale …"; salvato, la card mostra
   "(Venezia, UTC+01:00)" o "+02:00" d'estate.
2. Prenotazione e ristorante: stesso selettore vicino all'ora; la card
   mostra la città tra parentesi.
3. Il trasporto già salvato appare come prima.

## Extra D - Categorie personalizzate
Valutazione (regola 1): (a) la bucket list ha la categoria "Altro": un
testo scritto a mano più i suggerimenti presi dalle categorie già usate
nel viaggio (raccolta bucketCategories, solo creazione); il codice sta
dentro il suo editor approvato; (b) stesso meccanismo come modulo comune
delle sezioni (TripSectionCategories, TripSectionCategoriesBlock, archivio
trips/{tripId}/sectionCategories con le stesse regole di bucketCategories),
con selezione multipla fino a 5; la bucket list NON è cambiata (79 test
uguali prima e dopo); (c) tocca le regole: nuova raccolta
sectionCategories e campo customCategories in 5 blocchi; test di regole
(anche un ristorante con tutti i campi, 10 link, fuso e 5 categorie
sotto il limite delle 1000 operazioni), modello, editor e card.

Dove: luoghi salvati, prenotazioni, ristoranti, note, shopping (blocco
"Categorie personalizzate" nell'editor, chip grigie nella card). Spese:
solo analisi nel documento K. Le categorie del viaggio si leggono una
volta all'apertura dell'editor. Il filtro per categoria personalizzata
nelle barre dei filtri non c'è ancora (si può aggiungere dopo l'ok).
duplicateTrip copia la raccolta sectionCategories come già fa con
bucketCategories (sono solo etichette, senza dati personali).

Prove da fare sul sito:
1. Luogo salvato: "Categorie personalizzate", scrivi "Romantico", +; salva.
2. In un'altra sezione, stesso viaggio: "Romantico" compare tra "Già
   usate nel viaggio".
3. Dopo 5 categorie il campo dice "Al massimo 5 categorie".
4. La card mostra le categorie come etichette grigie.

## Extra D - Filtro per categoria personalizzata
Valutazione (regola 1): (a) le barre dei filtri delle sezioni usano già il
componente comune (TripSectionFilter + tripSectionFilterGroups +
TripSectionToolbar); (b) la categoria personalizzata è un campo in più del
filtro comune (custom) e un gruppo in più dei gruppi comuni, così "Azzera"
e il conteggio dei filtri attivi funzionano da soli; il gruppo compare solo
se almeno un elemento ha una categoria; (c) tocca le 5 pagine (luoghi,
prenotazioni, ristoranti, note, shopping) solo per passare le categorie;
test del filtro e di due pagine.

Prove da fare sul sito:
1. Con almeno un luogo con la categoria "Romantico": Filtri > "Categoria
   personalizzata" > Romantico: restano solo quei luoghi.
2. "Azzera" toglie anche questo filtro.
3. In una sezione senza categorie il gruppo non compare.

## Extra E - Aspetto: valutazione e piano (IN ATTESA DI OK)
Nessun codice scritto. Tocca due moduli approvati (impostazioni e budget):
si parte solo dopo l'ok su questo piano. Nessun cambio ai calcoli.

Valutazione (regola 1):
(a) Esiste già: impostazioni globali a card (AmaterasuSettingsCard) con
    Lingua salvata nel dispositivo (languageProvider); profilo utente in
    viaggiatori/{uid} con campi fissi (username, nome, bio, foto...).
    Valuta di visualizzazione solo nella pagina spese: selettore
    temporaneo salvato nel dispositivo per viaggio; BudgetDisplayAmount
    converte con BudgetFxService (Frankfurter) ma ci sono più istanze del
    servizio (cache non condivisa) e mostra "Originale: X" anche quando la
    valuta è la stessa. Importi fuori dal budget: 5 punti (alloggi,
    shopping, TripSectionLabels per le sezioni), solo valuta originale.
    Date: 26 punti con i formati di Material (lingua dell'app). Distanze:
    nessuna oggi (arriveranno con Mappa/Itinerario e Converti).
(b) Conviene: un solo modello "Aspetto" con un solo provider; un modulo
    comune di conversione per la visualizzazione (stessa istanza e cache
    di BudgetFxService, un tasso per coppia di valute per sessione, mai
    per card) usato identico da budget, alloggi e sezioni; il selettore
    valuta resta BudgetCurrencyButton.
(c) Tocca: impostazioni (nuova card "Aspetto", il resto invariato),
    regole di viaggiatori/{uid} (un campo facoltativo "appearance"),
    MaterialApp (dimensione del testo), budget solo nella visualizzazione
    (valore iniziale del selettore e riga "Originale"), alloggi e sezioni
    nella visualizzazione degli importi. Test: regole del profilo, modello,
    impostazioni, layout con testo grande, e tutti i test del budget prima
    e dopo (oggi 270 test Flutter + 3 suite con emulatori).

Piano a passi (un commit e un rilascio per passo, controlli verdi):
E1 Modello e salvataggio. AmaterasuAppearance: dimensione del testo
   (4 livelli: 100%, 110%, 120%, 130%), unità (km/miglia), formato data
   (come la lingua / gg/mm/aaaa / aaaa-mm-gg), formato ora (24 h / 12 h),
   valuta predefinita, valuta di visualizzazione. Salvato in
   viaggiatori/{uid}.appearance (regole: campo facoltativo con valori
   ammessi, test) e copiato nel dispositivo per partire subito.
   Impatto regole: il profilo accetta una mappa in più; nient'altro cambia.
E2 Card "Aspetto" nelle Impostazioni globali, dopo quelle esistenti, con
   il selettore valuta comune e la frase "Gli importi originali rimangono
   invariati". Le card esistenti non cambiano.
E3 Dimensione del testo per tutta l'app (MaterialApp, limite 130%) e
   controllo del layout: test che aprono le pagine principali (sezioni,
   spese, impostazioni, workspace) al 130% su telefono senza
   sovrapposizioni né errori di spazio. Dove qualcosa si sovrappone lo
   correggo solo nelle sezioni nuove; nei moduli approvati lo segno in
   COERENZA.md.
E4 Formato data e ora in un modulo comune usato dalle sezioni nuove
   (tripSectionWhen e simili). Nei moduli approvati (budget, alloggi,
   bucket list) lo applico solo dopo l'ok su COERENZA.md.
E5 Unità km/miglia: salvata ora, usata quando arrivano Mappa, Itinerario
   (distanza in linea d'aria) e Converti. Nessuna schermata la mostra oggi.
E6 Valuta predefinita per le nuove voci: valore iniziale del costo in
   sezioni e alloggi e della valuta nel dialogo "Crea spesa" del budget
   (solo il valore di partenza del pulsante; importi e calcoli uguali).
   Senza scelta resta la valuta del viaggio, come oggi.
E7 Valuta di visualizzazione ovunque: modulo comune "importo mostrato"
   (convertito + "Originale: X" solo se la valuta è diversa).
   - Budget: il selettore della pagina spese parte dal valore di Aspetto;
     cambiarlo lì vale solo per quella pagina e non modifica Aspetto.
     DOMANDA: oggi la scelta del selettore resta salvata nel dispositivo
     per ogni viaggio. Proposta: tenerla così (se l'hai cambiata in quel
     viaggio resta la tua scelta, altrimenti parte da Aspetto). In
     alternativa: ripartire sempre da Aspetto.
   - Budget: "Originale: X" sparisce quando la valuta è la stessa (unico
     cambio di aspetto del budget in questa tappa: è nell'elenco del
     prompt per COERENZA).
   - Alloggi (costo previsto, tassa) e sezioni (costo, prezzo
     d'ingresso, shopping): importo convertito con l'originale sotto.
   - Home e Statistiche non esistono ancora: useranno lo stesso modulo.
     PDF/CSV delle spese: restano nella valuta originale (sono un
     documento dei dati); proposta: aggiungere solo una colonna
     "convertito" se lo vuoi.
   - Stessi tassi Frankfurter e una sola cache: un tasso per coppia di
     valute per sessione (30 minuti come oggi), nessuna chiamata per card.
E8 docs/audit/TEMA-CHIARO.md: impatti di un tema chiaro futuro (token da
   raddoppiare, colori scritti a mano, foto, grafici), senza implementarlo.

Proposta su valuta predefinita e di visualizzazione: tenerle separate
(una serve per scrivere, l'altra per leggere), ma con la valuta di
visualizzazione che, se non scelta, segue quella predefinita: così chi ne
imposta una sola ha già il comportamento atteso.

Decisioni sul piano (25/11/2026): (1) il selettore della pagina spese è
temporaneo: riparte sempre da Aspetto e non modifica Aspetto; (2) in E7 si
toglie "Originale: X" a parità di valuta, con tutti i test del budget
prima e dopo; (3) CSV e PDF restano nella valuta originale, senza colonna
convertita. Condizione per E6 ed E7: riusare gli importi già convertiti
dal budget (stessi tassi, stessa logica), non ricalcolare i totali con
altri tassi, nessun cambio ai calcoli.

## Extra E1 - Preferenze Aspetto (modello e salvataggio)
Modulo comune lib/core/appearance: AmaterasuAppearance (dimensione del
testo 100/110/120/130 %, km/miglia, formato data, formato ora, valuta
predefinita, valuta di visualizzazione che segue la predefinita se non
scelta) e amaterasuAppearanceProvider (parte dalla copia nel dispositivo,
legge il profilo una volta sola, salva nel dispositivo e nel profilo).
Nessuna schermata ancora (arriva in E2).

Impatto sulle regole: il profilo viaggiatori/{uid} accetta un campo in
più, "appearance", modificabile solo dal proprietario e solo con i valori
ammessi (test). Nient'altro del profilo cambia; la cancellazione
dell'account lo elimina con il profilo.

Prove da fare sul sito: nessuna (nessun cambiamento visibile).

## Extra E2 - Pagina Impostazioni > Aspetto
Nuova card "Aspetto" dopo "Lingua" (le card esistenti non cambiano) che
apre una pagina con lo stesso stile della pagina Lingua. Scelte a
pulsanti (lo stesso componente delle sezioni), valute con il pulsante e
il pannello comuni del budget, × per tornare al valore automatico, frase
"Gli importi originali rimangono invariati". Ogni scelta si salva subito;
se il profilo non risponde resta sul dispositivo e compare un avviso.
Gli effetti arrivano nei passi E3 (testo), E4 (date), E6 e E7 (valute).

Prove da fare sul sito:
1. Impostazioni > Aspetto: cambia le scelte, esci e rientra: restano.
2. Da un altro dispositivo con lo stesso account le scelte si ritrovano.

## Extra E3 - Dimensione del testo
L'app applica la dimensione scelta (100-130 %) a tutto il testo (builder
di MaterialApp in lib/app/app.dart). Le altre impostazioni del sistema
restano.

Controllo del layout al 130 % su telefono (390 punti):
- Sezioni nuove (trasporti, prenotazioni, ristoranti, luoghi, note,
  shopping, checklist, ricordi), elenco con un elemento dal nome lungo ed
  editor aperto: nessun errore di spazio (test automatico
  trip_sections_text_scale_test.dart, fa parte dei controlli).
- Pagina spese (budget): nessun errore di spazio.
- Editor degli alloggi (modulo approvato, NON corretto): escono dallo
  spazio le intestazioni delle sezioni a tendina
  (trip_stay_editor_section.dart:34) e la tendina "Prenotato su"
  (trip_stay_booking_section.dart:39). Da mettere in COERENZA.md.
- Bucket list e impostazioni: non provate con il test automatico (servono
  i loro dati di prova); da controllare a mano o in COERENZA.md.

Prove da fare sul sito:
1. Impostazioni > Aspetto > 130 %: tutto il testo dell'app diventa più
   grande, anche dopo aver chiuso e riaperto.
2. Al 130 % sul telefono le sezioni nuove si leggono senza tagli.
3. Editor degli alloggi al 130 %: vedrai i titoli delle sezioni tagliati
   (segnalato, si corregge dopo l'ok su COERENZA.md).

## Extra E4 - Formato di data e ora
Modulo comune AmaterasuDates (lib/core/appearance/amaterasu_dates.dart):
"come la lingua" è esattamente il formato di prima (Material), poi
gg/mm/aaaa, aaaa-mm-gg, ore a 24 o 12 ore (AM/PM). Usato da
tripSectionWhen, dai pulsanti giorno/ora degli editor, dal pannello
"Orari e prezzi" e dalle date delle card di prenotazioni, luoghi e
ricordi. La struttura comune delle pagine delle sezioni si ridisegna
quando cambiano le scelte. Gli orari salvati non cambiano (restano
"HH:mm"): cambia solo come si vedono.

Non ancora applicato (moduli approvati, dopo l'ok su COERENZA.md):
budget, alloggi, bucket list, impostazioni. Restano anche alcune ore
scritte nelle frasi dei trasporti (es. "Arriva in aeroporto entro le
08:00"): sono sezioni nuove, le porto al nuovo formato insieme alla
prossima revisione dei trasporti.

Prove da fare sul sito:
1. Aspetto > aaaa-mm-gg e 12 ore: una prenotazione mostra
   "2027-04-14 · 2:05 PM".
2. "Come la lingua" e 24 ore: tutto come prima.

## Extra E5 - Unità km/miglia
Nessuna schermata mostra oggi distanze: la scelta è già salvata con le
altre preferenze (E1) e verrà usata da Mappa, Itinerario (distanza in
linea d'aria) e Converti. Nessun rilascio per questo passo.

## Extra E6 - Valuta per le nuove voci
Aiuto comune amaterasuDefaultEntryCurrency (lib/core/appearance): la
valuta di partenza è quella di Aspetto se scelta, altrimenti quella di
oggi (del viaggio). Usata da: editor di trasporti, prenotazioni,
ristoranti, luoghi, shopping e alloggi; "Crea spesa" dalle sezioni e
dagli alloggi; nuova spesa dalla pagina spese. Se la voce ha già un
costo, "Crea spesa" parte dalla valuta e dall'importo di quel costo, come
prima. Nel budget cambia solo il valore iniziale del pulsante valuta:
importi, cambi e calcoli invariati. Test del budget prima e dopo: 277 su
277 verdi in entrambi i casi.

Prove da fare sul sito:
1. Aspetto > Valuta per le nuove voci = USD; nuovo trasporto: il costo
   parte in USD.
2. "Crea spesa" su un ristorante senza costo: il dialogo parte in USD;
   su un trasporto con costo in JPY parte in JPY con quell'importo.
3. Senza scelta in Aspetto tutto come prima (valuta del viaggio).

## Extra E7 - Valuta di visualizzazione
Stessi tassi, stessa logica del budget: la scelta del tasso di
BudgetDisplayAmount (tasso bloccato della spesa, poi storico del suo
giorno, poi ultimo) è stata spostata, identica, nella funzione pubblica
budgetDisplayQuote con un solo servizio dei cambi (una cache). Il nuovo
testo comune BudgetShownAmountText la usa per mostrare un importo nella
valuta di Aspetto con "Originale: X" accanto. Nessun totale viene
ricalcolato: si convertono solo gli importi mostrati, uno per uno, come
fa già il budget; calcoli, importi salvati, CSV e PDF invariati.

Dove:
- Budget: la pagina spese parte dalla valuta di visualizzazione di Aspetto
  (se non scelta: quella del viaggio, come prima); il selettore vale solo
  finché resti nella pagina e non modifica Aspetto (prima la scelta
  restava salvata nel dispositivo per viaggio). "Originale: X" non
  compare più a parità di valuta (BudgetDisplayAmount).
- Sezioni: costo previsto di trasporti, prenotazioni e ristoranti, prezzo
  d'ingresso dei luoghi, budget e prezzo reale dello shopping, spesa
  collegata (con il tasso della spesa, come nel budget).
- Alloggi: costo previsto nella card e spesa collegata (solo
  visualizzazione).
- Non convertiti: la riga della tassa di soggiorno (tre importi nella
  stessa frase) e il prezzo di Google del pannello "Orari e prezzi" (già
  convertito nella valuta del viaggio dalla 1.29.0).
- Home e Statistiche non esistono ancora: useranno lo stesso testo.

Test del budget prima e dopo: 277 su 277 in entrambi; i due test che
verificavano "Originale" a parità di valuta sono stati aggiornati alla
decisione del 25/11/2026 (ora verificano che non compaia). Più 4 test
nuovi dell'importo mostrato.

Prove da fare sul sito:
1. Aspetto > Valuta di visualizzazione = USD: un trasporto con costo in
   EUR mostra "Costo previsto: $ … · Originale: € …".
2. Pagina spese: parte in USD; se la cambi in JPY e torni alla pagina,
   riparte da USD. Aspetto resta USD.
3. Una spesa in EUR vista in EUR: nessuna riga "Originale".
4. Totali e quote del budget uguali a prima.

## Extra E8 - Tema chiaro (solo analisi)
Scritto docs/audit/TEMA-CHIARO.md: oggi 51 token fissi pensati per il
tema scuro, 150 colori scritti a mano fuori dal tema e 40 usi di bianco/nero;
servirebbero token a due valori, la pulizia dei colori a mano (nei
moduli approvati dopo COERENZA.md), controlli di contrasto e una scelta
in Aspetto. Nessun codice scritto. Con E8 la Extra E è chiusa.

## Extra F - Assistenza e privacy
Valutazione (regola 1): (a) c'erano Informazioni > Legale (link
all'informativa) e nessun modo per scriverci; (b) nuova card "Assistenza e
privacy" nelle Impostazioni (le card esistenti non cambiano), pagine nuove
in lib/features/support con i componenti comuni (card delle impostazioni,
pannello, pulsanti, modulo link); tabella della conformità in un file
it/en come le novità; (c) regole: nuova raccolta feedback (solo
creazione, al massimo 5 al giorno per utente, nessuna lettura dall'app),
con test.

- Segnala un problema / Suggerisci un'idea: solo il testo scritto, tipo,
  versione e lingua. Nessun registro automatico degli errori, nessuna
  statistica. Si leggono dalla console di Firebase (raccolta feedback).
- Stato dell'app: versione e data dell'ultimo aggiornamento (dal file
  delle novità).
- Informativa privacy: la pagina già online. Termini: non esistono ancora
  (lacuna 1).
- Conformità e normative: tabella con norma, riferimento ufficiale, "Ci
  riguarda?" e come la rispettiamo; solo fatti verificati, il resto "da
  verificare"; frase "Principi che applichiamo, non una certificazione né
  consulenza legale" con la data della verifica.
- Corretta una lacuna trovata: il pannello di ricerca della città ora cita
  la fonte dei dati (Open-Meteo, licenza CC BY 4.0).
- Lacune per il professionista: docs/audit/CONFORMITA-LACUNE.md (10 punti).

Impatto sulle regole: nuova raccolta feedback/{uid_giorno_n}; nessun'altra
regola cambia.

Prove da fare sul sito:
1. Impostazioni > Assistenza e privacy > Segnala un problema: invia; nella
   console di Firebase compare in feedback.
2. Il sesto invio dello stesso giorno dice "Hai già inviato 5 messaggi".
3. Conformità e normative: la tabella si legge in italiano e in inglese.

## Extra G - Caricamento con il sole
Schermata in web/index.html (CSS in linea, nessuna immagine da scaricare):
sole con alone e raggi che girano piano, nome dell'app, colori del tema;
con "riduci animazioni" del sistema resta fermo. Sparisce con una breve
dissolvenza solo quando l'app chiama amaterasuAppReady
(lib/core/web/amaterasu_app_ready.dart): alla pagina di accesso, alla
shell globale (home) o all'apertura di un viaggio; così le rotelline
intermedie dell'avvio restano coperte. Uscita di sicurezza dopo 15 secondi.

Prove da fare sul sito:
1. Apri il sito: vedi il sole, poi direttamente la home (o l'accesso),
   senza rotelline in mezzo.
2. Apri un link di un viaggio: il sole resta fino al viaggio.

## Extra H - Verifica finale (25/11/2026)
Ogni voce del prompt unico v2 confrontata con questo file. Fatto = con
tappa, versione e prove; il resto ha una tappa qui sotto.

| Voce del prompt | Stato | Dove |
|---|---|---|
| Passo 0 (regole fisse) e Passo 1 (INVENTARIO-UI, COSTI, API-ESTERNE, DIRETTIVE-UI) | fatto | docs/ |
| U1 componenti condivisi | fatto | 1.24.0 |
| 1b (filtri, valuta, nomi, allergeni, luoghi, foto, checklist) | fatto | 1.25.0-1.26.0 |
| Trasporti, Prenotazioni, Ristoranti, Luoghi, Alloggi, Note, Shopping | fatto | 1.27.0-1.33.0 |
| Ricordi, esportazione CSV/PDF spese | fatto (piano precedente) | 1.22.0, 1.23.0 |
| Link ovunque (sezioni, voci checklist, spese) | fatto | 1.34.0, 1.35.0 |
| URL nel testo delle note cliccabili | fatto | 1.35.1 |
| Crea spesa dalle sezioni (tipo, per persona, Tutti, origine) | fatto; selezione multipla non riprodotta, in attesa dei tuoi passi | 1.35.0 |
| Extra A novità e versioni | fatto | 1.36.0 |
| Extra B PWA | fatto | 1.37.0 |
| Extra C fuso orario per città | fatto; migrazione non necessaria | 1.38.0 |
| Extra D categorie personalizzate e filtro | fatto (spese: solo in K) | 1.39.0, 1.40.0 |
| Extra E Aspetto (E1-E8) | fatto | 1.41.0-1.46.0, TEMA-CHIARO.md |
| Extra F assistenza e privacy | fatto; lacune in CONFORMITA-LACUNE.md | 1.47.0 |
| Extra G caricamento | fatto | 1.48.0 |
| Nuova tappa 1 Converti, Meteo, Info paese | fatto | 1.49.0, 1.50.0, 1.51.0 |
| Nuova tappa 2 Cerca globale | fatto (2a, 2b, 2c) | 1.52.0, 1.53.0, 1.54.0 |
| Nuova tappa 3 Calendario .ics, Statistiche, PDF del viaggio | fatto (3a, 3b, 3c) | 1.55.0, 1.56.0, 1.57.0 |
| Nuova tappa 4 Audit Trail (analisi, poi costruzione se non tocca moduli approvati) | da fare | - |
| K BUDGET-2 (solo analisi) | da fare | - |
| L MAPPA-ITINERARIO (solo documento) | da fare | - |
| Tabella COERENZA.md, HOME-VIAGGIO.md | da fare, poi stop per il tuo ok | - |

Voci rimaste aperte dentro tappe fatte (da riprendere):
- Ore nelle frasi dei trasporti ("Arriva in aeroporto entro le 08:00")
  ancora a 24 ore: prossima revisione dei trasporti.
- Riga della tassa di soggiorno non convertita nella valuta di
  visualizzazione (tre importi nella stessa frase).
- Formato data/ora e controllo al 130 % nei moduli approvati (budget,
  alloggi, bucket list, impostazioni): in COERENZA.md.
- Editor degli alloggi al 130 %: titoli e tendina escono dallo spazio
  (COERENZA.md).
- Termini d'uso da scrivere (CONFORMITA-LACUNE.md). Le segnalazioni si
  cancellano con l'account dalla 1.49.1.
- Spese con categorie personalizzate multiple: analisi in K.

## Nuova tappa 1a - Converti
Valutazione (regola 1): (a) esistevano il selettore valuta e la logica dei
tassi del budget (budgetDisplayQuote, una cache); (b) Converti li riusa
identici; l'intestazione delle pagine di Altro è stata estratta senza
cambiamenti da TripSectionScaffold (TripSectionHeader) e i blocchi a
tendina sono quelli delle sezioni; (c) nessuna regola, nessuna API nuova,
nessun dato salvato.

- Valute: dalla valuta del viaggio a quella di visualizzazione di Aspetto
  (o EUR/USD), inversione, risultato con fonte e data del cambio.
- Unità: °C/°F, km/miglia, kg/libbre in entrambi i versi.
- Taglie delle scarpe EU/UK/US uomo/donna, tabella indicativa.
- Mancia: conto, 0-20 %, persone: mancia, totale e quota a testa.
- Provata al 130 % su telefono senza errori di spazio.

Prove da fare sul sito:
1. Altro > Converti: 100 nella valuta del viaggio mostra il cambio e
   "Cambio Frankfurter del …".
2. Unità: 10 km = 6.21 mi. Mancia: 60 al 10 % in 3 = 22 a testa.

## Passo 1.49.1 - Segnalazioni cancellate con l'account
Valutazione (regola 1): (a) ogni segnalazione ha già il campo createdByUid
(controllato dalle regole) e l'id inizia con l'uid: nessun cambio di
formato; (b) si aggiunge la cancellazione nella stessa operazione unica
(batch) che toglie il profilo, con ok esplicito sul modulo approvato;
(c) tocca account_deletion_service.dart (12 righe) e la regola di
feedback; test: impostazioni, regole, budget prima e dopo.

- Regole: l'autore può elencare (solo con il filtro sul proprio uid) e
  cancellare i propri messaggi; nessun altro li legge o li cancella;
  la lettura singola e la modifica restano vietate.
- Informativa privacy: nuova sezione 7.1 "Segnalazioni e idee" (it/en),
  data aggiornata. Conformità: riga "Segnalazioni" aggiornata, lacuna 3
  risolta.

Prove da fare sul sito:
1. Con un account di prova invia una segnalazione, poi cancella
   l'account: in console Firebase la raccolta feedback non ha più i
   suoi messaggi.

## Nuova tappa 1b - Meteo
Valutazione (regola 1): (a) non esisteva nulla di meteo; esistevano la
funzione dei cambi con chiamata esterna dal server, i blocchi a tendina
delle sezioni, TripSectionHeader e AmaterasuLinkChip; (b) si riusano
identici; la nuova funzione getTripWeather segue lo schema delle altre
(verifica dell'email, solo membri, europe-west1); (c) nessuna modifica a
firestore.rules (la cache weatherCache è già negata ai client dalla regola
finale "nega tutto"), una riga in trip-duplication-policy (cache non
copiata, come le sezioni); deleteTrip la cancella già con le altre
sottoraccolte. Test: funzioni (sintesi, periodi del clima, giorno del
viaggio, duplicazione), app (regole, link, dati, pagina, errori, 130 %).

- Pagina Altro > Meteo: aggiornamento, "Apri su 3B Meteo", previsioni per
  16 giorni con la scritta "Viaggio" sui giorni del viaggio (si sceglie un
  giorno), ora per ora con alba, tramonto, vento e UV, "Cosa mettere"
  (regole fisse), "Aria e pollini", "Clima tipico del periodo", fonte.
- Viaggio oltre i 16 giorni: avviso, meteo di questi giorni e clima.
- Errori: senza destinazione sulla mappa un messaggio; servizio fermo
  "Riprova" oppure i dati dell'ultimo aggiornamento con avviso.
- Funzioni sul server: 33 (controllo della pubblicazione aggiornato).

Prove da fare sul sito:
1. Altro > Meteo in un viaggio a Roma: giorni con temperature, "Apri su
   3B Meteo" apre la pagina di Roma.
2. Riaprire la pagina nella stessa sessione non ricarica (nessuna rotella).
3. Viaggio all'estero: "Apri su 3B Meteo" apre la home con la ricerca.

## Nuova tappa 1c - Info paese
Valutazione (regola 1): (a) non esisteva nulla sui paesi; esistevano il
caricamento di file JSON dell'app (Conformità, novità), i blocchi a
tendina, TripSectionHeader e AmaterasuLinkChip; (b) si riusano identici;
(c) nessuna regola, nessuna funzione, nessuna API dall'app; un file nuovo
in assets/country_info/ e lo script tool/build_country_info.mjs. Test:
file generato (fonte, licenza, data, Italia), pagina, 130 %.

- Dati da Wikidata (CC0 1.0), rigenerati con
  `node tool/build_country_info.mjs` (serve la rete; lo script non
  scrive il file se i dati dell'Italia non tornano). 255 paesi.
- Pagina Altro > Info paese: avviso "verifica sempre su fonti
  ufficiali", scelta del paese (parte da quello della destinazione),
  prefisso, emergenze, prese, tensione, lato di guida, fusi, ognuna con
  "Fonte: Wikidata (CC0 1.0) · dati del ..."; le voci senza dati non
  compaiono. Schede ufficiali: Viaggiare Sicuri (codice ISO a 3 lettere),
  consolati Farnesina, scheda Wikidata.
- Acqua potabile, salute, documenti, visti e requisiti d'ingresso: nessuna
  fonte aperta affidabile, solo il link ufficiale (come chiede il prompt).
- REST Countries non usata: la versione libera ora risponde "deprecated".

Prove da fare sul sito:
1. Altro > Info paese in un viaggio in Giappone: +81, prese tipo A e B,
   100 V, guida a sinistra; "Viaggiare Sicuri" apre la scheda del paese.
2. Cambiare paese dalla tendina: le voci cambiano.

## Nuova tappa 2 - Cerca globale
Valutazione (regola 1):
(a) Esiste già: "Collega a un elemento" delle Note
(tripNoteLinkTargetsProvider) legge una volta sola, su richiesta, gli
elementi di alloggi, trasporti, prenotazioni, ristoranti e luoghi con gli
stessi store delle sezioni; gli store di note e checklist leggono solo le
condivise più le proprie private (due richieste, regole e test). Esistono
anche TripSectionHeader, i chip di scelta delle sezioni, le preferenze
locali (SharedPreferences) e i percorsi di ogni sezione.
(b) Si riusano gli stessi store identici (stessa lettura che l'utente fa
aprendo la sezione: nessuna copia dei dati altrove, nessun indice salvato,
nessuna API); un nuovo modulo lib/features/trips/tools/search con l'elenco
fisso dei campi di testo in cui cercare (nomi, titoli, testi, note,
indirizzi, città, compagnia, codici di prenotazione, voci delle
checklist); esclusi codice porta, Wi-Fi, telefono, email, link e
identificativi.
(c) Tocca solo file nuovi più la voce di Altro e il percorso; nessuna
regola, nessuna funzione. Test: estrazione del testo, ricerca senza
accenti, filtro per sezione, ricerche recenti, privacy (note private di
altri mai presenti perché lo store non le legge), tocco che porta alla
sezione, 130 %.

Piano a passi (un rilascio ciascuno):
- 2a: Altro > Cerca: alloggi (solo lettura, modulo approvato non
  toccato), trasporti, prenotazioni, ristoranti, luoghi, note, shopping,
  checklist, ricordi; dati letti alla prima ricerca e tenuti per la
  sessione (pulsante "Aggiorna"), risultati a pagine da 20, filtro per
  sezione, ricerche recenti sul dispositivo; il tocco apre la sezione (la
  checklist apre la lista).
- 2b: evidenziare l'elemento toccato nelle sezioni nuove (elenco comune
  TripSectionList); negli alloggi solo dopo il tuo ok (modulo approvato).
- 2c: spese e bucket list in sola lettura con le letture già esistenti,
  senza cambiare quei moduli (le spese private solo le proprie).

### Passo 2a - fatto (1.52.0)
- lib/features/trips/tools/search: testo cercabile (elenco fisso dei
  campi; anche le voci delle checklist, salvate per identificativo),
  confronto senza maiuscole né accenti e con tutte le parole, sorgenti
  (stessi store delle sezioni, alloggi con il loro repository in sola
  lettura), ricerche recenti (8, per utente e viaggio, sul dispositivo),
  pagina con filtro per sezione, pagine da 20, "Aggiorna".
- Costi: nessuna lettura finché non si scrive; poi una lettura di ogni
  sezione per sessione (la stessa che farebbe aprire la sezione), nessun
  ascolto attivo, nessuna API. Firestore non permette di cercare nel
  testo: le letture a pagine riguardano la vista dei risultati.
- Test: testo e privacy dei campi (codice porta, Wi-Fi, telefono, link,
  identificativi), confronto, recenti, lettura con gli store (solo ciò che
  restituiscono), pagina, apertura della sezione e della checklist, 130 %.

Prove da fare sul sito:
1. Altro > Cerca, scrivi il nome di un hotel o un codice di prenotazione:
   il risultato apre la sezione giusta.
2. Una nota privata di un altro viaggiatore non compare mai.
3. Le ricerche recenti restano dopo aver riaperto la pagina.

### Passo 2b - fatto (1.53.0)
Valutazione (regola 1): (a) l'elenco comune TripSectionList è usato da
tutte le sezioni nuove (trasporti, prenotazioni, ristoranti, luoghi,
note, shopping, checklist, ricordi); (b) il risalto si aggiunge lì una
volta sola (nessuna pagina cambia): un segno in memoria
(tripSectionFocusProvider) messo da Cerca, letto e cancellato dall'elenco;
(c) tocca trip_section_list.dart (diviso con il file part
trip_section_list_item.dart, la voce spostata senza cambiamenti) e
trip_section_focus.dart nuovo; test: tutti quelli delle sezioni prima e
dopo (600 passati) più quelli nuovi.

- L'elenco scorre fino all'elemento (anche se è in fondo: le card si
  costruiscono man mano), bordo arancio per 3 secondi, poi normale.
- Se i filtri lo nascondono: avviso "nascosto dai filtri attivi".
- Alloggi: si apre la pagina senza risalto (modulo approvato: serve il tuo
  ok per aggiungerlo). Checklist: si apre già la lista.

Prove da fare sul sito:
1. Cerca un luogo salvato in fondo all'elenco: la pagina scorre fino a lui
   e lo mostra con il bordo.
2. Con un filtro attivo che lo nasconde compare l'avviso.

### Passo 2c - fatto (1.54.0)
Valutazione (regola 1): (a) spese e bucket list (moduli approvati) hanno
già le loro letture: BudgetApi.sharedExpenses (solo le spese condivise in
cui partecipo) e privateExpenses (solo le mie), BucketActivityRepository
.fetchPage (a pagine, al massimo 50); (b) Cerca le chiama così come sono,
in sola lettura, nel nuovo file trip_search_approved.dart; nessun file di
quei moduli cambia; (c) test della lettura con il budget finto e della
navigazione.

- Spese: titolo e note (stesso elenco fisso dei campi). Il tocco apre la
  pagina spese, senza risalto (modulo approvato).
- Bucket list: nome, città, paese, note, categoria personalizzata,
  indirizzo; letta a pagine da 50 (al massimo 40 pagine). Il tocco apre la
  bucket list, senza risalto.
- Costi: come per 2a, una lettura per sessione solo dopo la prima ricerca.

Prove da fare sul sito:
1. Cerca il titolo di una spesa: apre la pagina spese.
2. Una spesa privata di un altro non compare mai.
3. Cerca un'attività della bucket list: apre la bucket list.

## Nuova tappa 3 - Calendario, Statistiche, PDF
Valutazione (regola 1):
(a) Esistono: il modulo comune lib/core/files (scarica un testo, apre una
pagina da stampare o salvare come PDF; usato da spese e checklist), gli
store delle sezioni e la lettura su richiesta di Cerca, AmaterasuZoneClock
(scarto UTC di un fuso IANA in un giorno, ora legale compresa), le
etichette dei trasporti (TripTransportLabels.title), i chip comuni e i
calcoli del budget (per le statistiche delle spese, 3b).
(b) Si riusano identici: download e stampa da lib/core/files, store delle
sezioni in sola lettura, scarto dei fusi da AmaterasuZoneClock e dagli
scarti già salvati nei trasporti. Nuovo modulo
lib/features/trips/tools/export. Nessun modulo approvato cambia (alloggi
e budget solo letti).
(c) Nessuna regola, nessuna funzione, nessuna API. Test: scrittura del
.ics (righe CRLF, testi protetti, righe lunghe spezzate), orari con
scarto (UTC), con fuso (UTC) e senza (ora locale), giornate intere,
annullati esclusi, scelta delle categorie, pagina, 130 %.

Piano a passi (un rilascio ciascuno):
- 3a: Altro > Esporta: calendario .ics con scelta di alloggi, trasporti,
  prenotazioni, ristoranti; alloggi come giornate intere dal check-in al
  check-out; trasporti con lo scarto salvato; prenotazioni e ristoranti
  con il fuso della città, altrimenti ora locale; senza ora: giornata
  intera; annullati esclusi.
- 3b: Altro > Statistiche (notti, paesi e città, spese per categoria e per
  persona leggendo il budget, trasporti per tipo, ristoranti provati,
  luoghi; tre numeri e una ciambella).
- 3c: PDF del viaggio in Esporta (riepilogo e link alla cartella dei
  ricordi) con la stampa del browser.

### Passo 3a - fatto (1.55.0)
- lib/features/trips/tools/export: scrittura del .ics (RFC 5545: CRLF,
  testi protetti, righe spezzate a 75 byte, UID stabile per elemento così
  un nuovo import aggiorna invece di duplicare in molti calendari),
  eventi dalle sezioni, dati letti solo premendo "Scarica", pagina
  Altro > Esporta con la scelta delle 4 categorie.
- Orari: trasporti con lo scarto salvato, prenotazioni e ristoranti con il
  fuso della città (AmaterasuZoneClock, ora legale compresa), tutti in
  UTC; senza fuso ora locale; senza ora giornata intera; alloggi come
  giornate dal check-in al check-out; fine mancante: un'ora dopo.
- Bottone comune AmaterasuPrimaryButton: il testo ora è Flexible (va a
  capo, al massimo 2 righe) perché al 130 % su telefono usciva dal
  bottone; quando il testo ci sta l'aspetto è identico. Tutti i test
  passano.

Prove da fare sul sito:
1. Altro > Esporta > Scarica calendario: il file si apre in Google
   Calendar con il volo all'ora giusta nel fuso di partenza e d'arrivo.
2. Togli "Hotel e alloggi": gli alloggi non ci sono.

### Passo 3b - fermo in attesa di una scelta (25/11/2026)
Valutazione (regola 1) per le spese delle Statistiche: (a) i totali per
categoria nella valuta del viaggio esistono solo dentro il cruscotto del
budget (budget_category_dashboard_summary.dart, metodo _summary di circa
320 righe con TODO(audit), più i cambi in
budget_category_dashboard_rates.dart), privati della schermata; (b) per
riusarli identici vanno estratti in un modulo condiviso del budget senza
cambiare il comportamento, con i test del budget prima e dopo; (c) tocca
un modulo approvato: serve il tuo ok.
Scelte proposte:
- A: estrarre il calcolo dei totali (categoria e persona, stessi tassi e
  stessa logica) in un modulo condiviso del budget e usarlo nelle
  Statistiche e nel cruscotto, che resta identico.
- B: le Statistiche mostrano notti, paesi e città, trasporti per tipo,
  ristoranti provati, luoghi; per le spese solo il totale già mostrato
  dal budget e il pulsante "Apri il cruscotto spese".
Resto della tappa 3 (3c PDF del viaggio) indipendente: si può fare prima.

### Passo 3b - fatto (1.56.0), scelta A
- Estrazione (modulo approvato, con il tuo ok): il calcolo dei totali del
  cruscotto delle categorie (ciclo sulle spese, conversione, esclusioni,
  quota mia, anticipi, giorni) e la scelta del tasso di ogni spesa
  (bloccato sulla spesa, altrimenti storico del giorno) sono ora in
  lib/features/trips/budget/presentation/budget_category_totals.dart; il
  cruscotto li chiama. Codice spostato senza cambiamenti; in più il totale
  per persona, calcolato con la stessa regola della quota mia (un test
  controlla che per me coincidano).
- Test del budget prima e dopo: 281 test Flutter del budget, 693 in
  tutto e tutte le suite con emulatori (regole, privacy, integrazione
  budget e le altre) con righe di risultato identiche al confronto.
- Statistiche (Altro > Statistiche): tre numeri (notti, città, spese
  condivise), ciambella per categoria con BudgetCategoryChart e i colori
  del budget, spese per persona con lo username del budget, paesi e città
  degli alloggi, trasporti per tipo, ristoranti provati con voto medio,
  luoghi visitati. Spese: condivise in cui partecipo, filtri predefiniti
  del cruscotto (annullate escluse), valuta del viaggio, stessi tassi;
  senza budget leggibile le altre statistiche restano.
- Risalto negli alloggi: non fatto, voce 1 di docs/audit/COERENZA.md
  (creato con le voci già rimandate al giro finale).

Prove da fare sul sito:
1. Altro > Statistiche: il totale delle spese condivise è uguale a quello
   del cruscotto spese (vista "Gruppo", senza filtri) nella valuta del
   viaggio.
2. Le spese per persona sommano le quote di ciascuno.

### Passo 3c - fatto (1.57.0)
- Esporta > PDF del viaggio: pagina HTML aperta in una nuova scheda con
  la stampa del browser ("Salva come PDF"), come i PDF del budget e delle
  checklist (lib/core/files). Titolo, destinazione e date, tabelle di
  alloggi, trasporti, prenotazioni e ristoranti prenotati in ordine di
  data (annullati esclusi), date e ore nel formato di Aspetto; Ricordi:
  link della cartella Google Drive del viaggio e degli album (solo
  indirizzi http/https diventano link). Dati letti solo premendo.
- Avviso se il browser blocca la nuova scheda.
- TODO(audit) nel file: lo stile di stampa è lo stesso del budget e delle
  checklist, da unificare in un modulo comune nel giro finale.

Prove da fare sul sito:
1. Altro > Esporta > Apri il PDF: si apre la stampa con il riepilogo;
   "Salva come PDF" crea il file con i link cliccabili.

## Tappa 4, K, L, COERENZA, HOME-VIAGGIO - documenti (25/11/2026)
Solo documenti, nessun codice, nessun rilascio:
- docs/audit/AUDIT-TRAIL.md: cosa esiste (createdByUid sì, updatedByUid
  no; budget con registri dal server e listBudgetHistory), tre opzioni
  A/B/C con regole, costi, privacy; proposta B + budget in sola lettura.
- docs/audit/BUDGET-2.md: 9 punti con cosa tocca, rischi sui soldi,
  lavoro e ordine; scontrini nel Drive di chi allega, solo il link nella
  spesa.
- docs/design/MAPPA-ITINERARIO.md: dati, tre viste, zone senza chiamate
  in più, mappa, ordine di costruzione.
- docs/audit/COERENZA.md: tabella dei moduli approvati a gruppi (A spese,
  B home globale, C home del viaggio, D alloggi, E bucket list, F
  impostazioni, G componenti).
- docs/design/HOME-VIAGGIO.md: piano tecnico per fase.
FERMO: attendo il tuo ok su ciascun documento prima di costruire.

## Decisioni del proprietario (25/11/2026) e ordine
- Audit Trail: opzione B (registro dal server per le sezioni nuove; spese
  con lo Storico del budget esistente; note e checklist private mai nel
  registro; "Utente eliminato"; informativa nello stesso rilascio).
- COERENZA: tutti i gruppi approvati; ordine G, F, E, D, B, C (con la
  home), A per ultimo con test del budget prima e dopo ogni passo; A4:
  verificare il significato dei totali prima di rinominare; E1: "+" in
  alto a destra. Aggiunte: F - pagina Aspetto rifatta sul modello della
  pagina Privacy (frase introduttiva, card con icona, titolo e
  descrizione); G - cestino al posto del menu "⋮" quando contiene solo
  "Elimina" (doppia conferma invariata); Impostazioni - card a tutta
  larghezza su schermo largo.
- HOME-VIAGGIO: approvata com'è.
- BUDGET-2: approvati 1-3, 2, 4, 5, 7, 8; rimandati alla 2.x i punti 6 e
  9; budget di gruppo impostato solo dal proprietario.
- MAPPA-ITINERARIO: approvata; zone da Google solo se non cambia la
  categoria di prezzo (verificare prima, altrimenti solo la città);
  itinerario NON copiato quando si duplica il viaggio.
- Ordine generale: Audit Trail (B) → Coerenza → Home → Budget 2 →
  Itinerario → Mappa. Un rilascio per passo, controlli completi prima.

## Audit Trail (B) - valutazione (regola 1)
(a) Esistono: createdByUid e updatedAt (ora del server) obbligati dalle
regole nel modulo comune delle sezioni (sectionBase); tutte le scritture
dall'app passano da FirestoreTripSectionStore tranne due (voci delle
checklist: trip_checklist_entries.dart; voti dei ristoranti:
trip_restaurant_vote_service.dart); nessun file degli indici (online: 0
indici composti); firebase-functions 7 con trigger Firestore v2. I trigger
non danno in modo affidabile l'utente dell'app (tipi: service_account,
api_key, system, unauthenticated, unknown): l'autore viene da
updatedByUid obbligato dalle regole.
(b) Si aggiunge updatedByUid nel modulo comune (store, regola
sectionBase) e nelle due scritture dirette; un trigger unico
recordTripAudit (europe-west1) per le raccolte delle sezioni nuove; regola
auditTrail di sola lettura per i membri; 3 indici composti; pagina in
Altro. Eliminazione: lo store scrive prima updatedByUid e poi cancella,
così il registro sa chi ha eliminato. Scritture del server (deleteTrip,
duplicazione) ignorate dal trigger. Nomi: membro senza profilo = "Utente
eliminato", non più membro = "Ex viaggiatore".
(c) Tocca: modulo comune delle sezioni, regole delle sezioni (test in
rules-tests/sections da aggiornare con updatedByUid), funzioni (34),
indici, duplicazione (auditTrail escluso), informativa privacy. Alloggi,
bucket list e budget non cambiano.

### Audit Trail (B) - fatto (1.58.0)
- Regole: sectionBase chiede updatedByUid uguale a chi scrive (creazione
  e modifica); auditTrail in sola lettura per i membri, nessuna scrittura
  per nessuno. Test: 75 delle sezioni (aggiornati con la firma) + 2 nuovi
  del registro.
- App: lo store comune, le voci delle checklist e i voti dei ristoranti
  firmano ogni scrittura; l'eliminazione firma e poi cancella.
- Server: recordTripAudit (trigger, europe-west1) per le 8 raccolte delle
  sezioni nuove; ignora privati, scritture del server, modifiche senza
  cambiamenti, viaggi eliminati; campi sensibili solo "•", testi a 200
  caratteri. 34 funzioni. Indici: 3 (sezione, persona, azione + data) in
  firestore.indexes.json. Registro escluso dalla copia del viaggio,
  cancellato con il viaggio.
- Pagina Altro > Audit Trail: filtri con il pannello condiviso, pagine da
  30, nomi con lo username, "Utente eliminato" (membro senza profilo) ed
  "Ex viaggiatore"; spese: rimando allo Storico del budget (invariato).
- Informativa privacy: sezione 7.2.
- Limite noto: l'autore di un'eliminazione è chi ha firmato per ultimo
  (l'app firma subito prima di eliminare).

Prove da fare sul sito:
1. Modifica un trasporto: in Altro > Audit Trail compare "<tu> ha
   modificato" con il campo prima → dopo.
2. Una nota privata modificata non compare.
3. Filtro per persona e sezione.

## Punto di ripresa (25/11/2026, dopo la 1.58.0)
Fatto: Audit Trail (B), pubblicato 1.58.0+64 (34 funzioni, 3 indici).
Prossimo passo: COERENZA gruppo G (componenti comuni: pulsanti
principale/secondario/terziario, pannello dal basso o finestra unica,
selettore valuta, stampa comune, testi it/en, cestino al posto di "⋮"
quando contiene solo "Elimina"), poi F (con la pagina Aspetto sul modello
della Privacy e le card a tutta larghezza su schermo largo), E, D, B, C
con la home, A per ultimo. Poi Budget 2, Itinerario, Mappa.

## COERENZA gruppo G - passo G1 (1.59.0)
Valutazione (regola 1): (a) i componenti esistono già nel core
(AmaterasuButton con i quattro tipi, showAmaterasuSheet, confirmAmaterasuAction
con doppia conferma) ma erano poco usati; (b) si usano identici al posto
dei pulsanti scritti a mano nelle parti non approvate (sezioni nuove,
strumenti, checklist, Link utili); il menu "⋮" delle sezioni con la sola
voce Elimina diventa un cestino (stessa chiave, stessa doppia conferma);
G5: testi scritti nel codice spostati in lib/l10n (accesso, logout,
cartella Drive; "Il mio Drive" resta perché è salvato con l'archivio);
(c) nessun calcolo, dato o regola; test delle sezioni aggiornati (il
cestino apre subito la conferma).
- Resta per i passi seguenti di G: G3 selettore valuta comune, G4 stampa
  comune; G2 (pannello unico) si applica modulo per modulo nei gruppi F-A.

## COERENZA gruppo G - passo G3 (1.59.1)
Valutazione (regola 1): (a) il pannello comune pickBudgetCurrency esisteva (dialogo spese); barra delle spese e budget personale avevano copie con lo stesso elenco di valute, lo stesso codice lingua e lo stesso risultato (normalize = maiuscolo per i codici supportati); unica differenza useRootNavigator; (b) opzione facoltativa useRootNavigator nel modulo comune, le due copie lo chiamano; (c) budget (modulo approvato, gruppo G approvato): 281 test Flutter del budget prima e dopo, suite con emulatori identiche al confronto riga per riga. TODO(audit) C7 risolta.

## Bozza funzionante di Itinerario e Mappa (1.60.0, prima del gruppo G)
Valutazione (regola 1), riuso in una riga: interfaccia
TripItineraryRepository con implementazione demo in memoria;
TripSearchSection (icona, nome, percorso), TripSectionChip +
TripSectionLabels.status, AmaterasuFilterBar/showAmaterasuFilterSheet,
AmaterasuFoldSection/TripSectionBlock, showAmaterasuSheet, AmaterasuButton,
AmaterasuEditButton, confirmAmaterasuAction (doppia conferma),
AmaterasuLinkOpener.openMaps + AmaterasuWebLink.googleMaps, km/miglia di
Aspetto, AmaterasuDates, share_plus, google_maps_flutter con lo stile
scuro (spostato identico in lib/core/maps), TripSectionHeader (+ indirizzo
di ritorno facoltativo), schema della memoria della vista.

Reale: schermate, filtri, gruppi per zona, avvisi, distanze, link a
Google Maps, condivisione, editor, mappa Google con pin raggruppati e
linee tratteggiate, preferenza della vista. Solo demo: i dati (Kyoto, 4
giorni da oggi, 14 voci, 3 elementi fuori programma, Yato e Leo), il
salvataggio (in memoria, si perde ricaricando), le miniature (solo
icone), "Apri la sezione" (apre la sezione vera, dove gli elementi di
esempio non esistono). Nessuna scrittura su Firestore, nessuna raccolta,
regola, funzione o API nuova.

Decisioni aperte (da decidere tu):
1. Riordino e orari: nella bozza una voce trascinata perde l'ora; in
   alternativa si riordinano solo le voci senza ora.
2. Durata delle voci: senza ora di fine la sovrapposizione è "meno di
   un'ora tra due inizi"; serve un'ora di fine (facoltativa)?
3. Chi modifica ed elimina le voci: tutti i membri o autore e OWNER?
4. Il filtro "persona": chi ha aggiunto la voce o chi se ne occupa?
5. "Fatto invece": testo libero (bozza) o anche un elemento di una
   sezione?
6. Vista predefinita: ricordata (bozza) o automatica (linea del tempo
   prima del viaggio, giorno per giorno durante) come nel documento?
7. Trasporti sulla mappa: solo partenza (bozza) o partenza e arrivo?
8. Mappa: gli elementi non in programma spariscono con il filtro giorno
   (bozza); va bene?
9. Miniature con le foto di Google: quando chiederle (costo per foto)?
10. Zone da Google: verificare che il campo quartiere non cambi la
    categoria di prezzo della richiesta; altrimenti solo la città.
11. "Aggiungi nuovo dall'itinerario" che crea l'elemento nella sezione:
    solo ristoranti e luoghi come nel documento?

Prove da fare sul sito:
1. Itinerario: le tre viste, i gruppi per zona apribili, l'avviso del
   giorno 2, "Fatto invece" barrato, "Apri a piedi su Google Maps".
2. Giorno per giorno: Riordina, Condividi il giorno, elimina (due
   conferme), aggiungi una voce libera; ricaricando torna l'esempio.
3. Altro > Mappa: 16 luoghi, gruppi che si aprono avvicinandosi, riquadro
   con "Apri su Maps".

## COERENZA gruppo G - passo G4 (1.60.1)
Valutazione (regola 1): (a) tre stampe con tre copie di pagina, stile e protezione dei testi (budget_export_writer, trip_checklist_tools, trip_pdf_summary); (b) modulo comune lib/core/files/amaterasu_print_page.dart (pagina, stile unico, protezione & < > ", tabella) usato da tutte e tre; nella stampa delle spese cambiano solo titolo 16 -> 18 e spazio sotto le tabelle 18 -> 14; (c) budget (approvato, gruppo G approvato): 281 test prima e dopo, suite con emulatori identiche. TODO(audit) del PDF risolto. Registrate anche le 11 decisioni sulla bozza in docs/design/MAPPA-ITINERARIO.md (sezione 8).

## Correzioni alla bozza e sole di caricamento (1.60.2)
Valutazione (regola 1): la Bucket List ha l'intestazione scritta nella pagina (modulo approvato), non un componente; il componente comune delle pagine nuove è TripSectionHeader: esteso con più azioni e una riga piccola sotto il titolo (default invariati). Viste: controllo segmentato comune TripSectionSegments (usato anche dal selettore delle sezioni, aspetto uguale; solo icone in Itinerario quando le etichette non ci stanno). Filtri: AmaterasuFilterIconButton (icona con il numero). Mappa: gesto a due dita della mappa della destinazione spostato identico in lib/core/maps e usato anche qui (rotazione, inclinazione), pulsante Nord, inquadratura di tutti i pin all'apertura e a ogni cambio di filtro o giorno. Caricamento: nuovo componente AmaterasuLoader (il sole di index.html con i colori del tema) al posto di 73 indicatori di attesa; restano le 4 barre che mostrano un avanzamento reale (budget per categoria, budget personale, checklist, card del viaggio). Test del budget prima e dopo: 281, suite con emulatori identiche. Documento MAPPA-ITINERARIO: principio fisso (l'itinerario lo costruisce l'utente) e funzione "Aggiungi all'itinerario" dalle card (solo documento).
Punti sistemati (file, numero di indicatori):
  - core/places/widgets/amaterasu_place_search_field.dart (1)
  - core/time_zones/amaterasu_zone_field.dart (1)
  - core/widgets/buttons/amaterasu_primary_button.dart (1)
  - features/auth/presentation/pages/auth_gate.dart (3)
  - features/auth/presentation/pages/google_auth.dart (1)
  - features/settings/presentation/pages/account/account_delete_dialog.dart (1)
  - features/settings/presentation/pages/account/account_email_page.dart (1)
  - features/settings/presentation/pages/account/account_password_page.dart (1)
  - features/settings/presentation/pages/data/data_connection_page.dart (1)
  - features/settings/presentation/pages/data/data_sync_settings_page.dart (1)
  - features/settings/presentation/pages/information/information_licenses_page.dart (1)
  - features/settings/presentation/pages/profile/profile_page.dart (2)
  - features/settings/presentation/pages/profile/profile_username_dialog.dart (1)
  - features/support/presentation/compliance_page.dart (1)
  - features/trips/budget/presentation/budget_category_dashboard.dart (3)
  - features/trips/budget/presentation/budget_create_dialog.dart (1)
  - features/trips/budget/presentation/budget_expense_controls.dart (1)
  - features/trips/budget/presentation/budget_expense_history.dart (1)
  - features/trips/budget/presentation/budget_expense_list.dart (1)
  - features/trips/budget/presentation/budget_history_view.dart (1)
  - features/trips/budget/presentation/budget_reimbursements_panel.dart (3)
  - features/trips/budget/presentation/budget_revision_panel.dart (4)
  - features/trips/budget/presentation/budget_user_settlement_summary.dart (2)
  - features/trips/budget/presentation/personal_trip_budget_card.dart (3)
  - features/trips/presentation/pages/create_trip/cloud_archive/google_drive_folder_browser_page.dart (3)
  - features/trips/presentation/pages/create_trip/cloud_archive/trip_cloud_archive_page.dart (1)
  - features/trips/presentation/pages/create_trip/destination/trip_destination_page.dart (1)
  - features/trips/presentation/pages/create_trip/destination/widgets/destination_world_map.dart (1)
  - features/trips/presentation/pages/invite/trip_invite_page.dart (1)
  - features/trips/presentation/pages/trips_page.dart (1)
  - features/trips/presentation/pages/workspace/bucket_list/bucket_activity_editor_part.dart (2)
  - features/trips/presentation/pages/workspace/bucket_list/bucket_method_page_view.dart (1)
  - features/trips/presentation/pages/workspace/expenses/trip_expenses_page.dart (1)
  - features/trips/presentation/pages/workspace/more/checklists/trip_checklist_detail_page.dart (1)
  - features/trips/presentation/pages/workspace/more/hotels/editor/trip_stay_editor.dart (1)
  - features/trips/presentation/pages/workspace/more/hotels/trip_hotels_page.dart (1)
  - features/trips/presentation/pages/workspace/more/hotels/widgets/trip_stay_expense_actions.dart (1)
  - features/trips/presentation/pages/workspace/more/notes/editor/trip_note_link_field.dart (1)
  - features/trips/presentation/pages/workspace/overview/trip_overview_page.dart (1)
  - features/trips/presentation/pages/workspace/settings/information/trip_information_settings_page.dart (2)
  - features/trips/presentation/pages/workspace/settings/management/trip_management_settings_page.dart (1)
  - features/trips/presentation/pages/workspace/settings/privacy/trip_privacy_settings_page.dart (1)
  - features/trips/presentation/pages/workspace/settings/travellers/trip_traveller_profile_edit_page.dart (2)
  - features/trips/presentation/pages/workspace/settings/travellers/trip_travellers_settings_page.dart (3)
  - features/trips/sections/editor/trip_section_editor_frame.dart (1)
  - features/trips/sections/widgets/trip_section_expense_actions.dart (1)
  - features/trips/sections/widgets/trip_section_hours_sheet.dart (1)
  - features/trips/sections/widgets/trip_section_scaffold.dart (1)
  - features/trips/tools/audit/trip_audit_page.dart (1)
  - features/trips/tools/country_info/trip_country_info_page.dart (1)
  - features/trips/tools/search/trip_search_results.dart (1)
  - features/trips/tools/stats/trip_stats_page.dart (1)
  - features/trips/tools/weather/trip_weather_page.dart (1)

## COERENZA gruppo F - passo F1 (1.61.0)
Valutazione (regola 1): (a) la pagina Privacy usa frase introduttiva + AmaterasuSettingsCard espandibili; Aspetto aveva titoli e chip in fila; (b) Aspetto usa gli stessi componenti identici (card con icona, titolo e scelta attuale come descrizione; dentro le stesse scelte e le stesse chiavi), file diviso con un part; (c) nessun dato o calcolo: le scelte si salvano come prima. Card a tutta larghezza su schermo largo: nel codice delle Impostazioni non c'è nessun limite di larghezza; verificato con un test a 1400 punti (card oltre 1300). Test: impostazioni 17 (nuovi: frase, schermo largo, 130 % su telefono con tutte le card aperte).

## Mappa con i dati veri (1.62.0), prima della Coerenza F2
Valutazione (regola 1): (a) ogni sezione ha già la posizione (alloggi e bucket list: latitude/longitude; le altre: TripSectionPlace; trasporti: from e to) e uno store o repository di lettura; (b) lettura unica all'apertura con quegli store (alloggi con il loro repository, bucket list con la lettura a pagine estratta da Cerca in sections/data/trip_bucket_reader.dart, usata da Cerca e Mappa); nuovo modello TripMapPoint (gli elementi delle sezioni non hanno sempre un giorno), mappa, riquadro e gruppi riusati dalla bozza; (c) nessuna regola, funzione o API; alloggi e bucket list solo letti. Etichetta "Bozza" tolta dalla Mappa; l'Itinerario resta bozza fino al passo 2 (dati veri), dove si toglie l'implementazione demo.
- Trasporti: due punti (partenza e arrivo); annullati esclusi; elementi senza posizione contati ("N luoghi · M senza posizione").
- Filtro per giorno: gli elementi senza giorno restano visibili ma attenuati (decisione 8); linee tratteggiate per giorno in ordine di ora.
- Zone: città o area già salvate (nessun dato Google in più).

Prove da fare sul sito:
1. Altro > Mappa in un viaggio vero: compaiono alloggi, trasporti (due pin), prenotazioni, ristoranti, luoghi, bucket list; il contatore dice quanti non hanno posizione.
2. Filtro per giorno: i pin del giorno pieni, quelli senza giorno attenuati.
3. Tocco su un pin: "Apri la sezione" porta alla sezione giusta; "Apri su Maps" apre Google Maps.
4. Rotazione con due dita e "Nord in alto".

## Punto di ripresa (25/11/2026, dopo la 1.62.0)
Fatto: Mappa con i dati veri (1.62.0+71). Prossimo: ITINERARIO con i dati
veri, a passi come in docs/design/MAPPA-ITINERARIO.md (sezione 7) con le
11 decisioni (sezione 8), il principio fisso (sezione 9) e "Aggiungi
all'itinerario" (sezione 10):
1. Raccolta trips/{tripId}/itinerary: FirestoreTripItineraryRepository
   (stessa interfaccia TripItineraryRepository; togliere
   trip_itinerary_demo*.dart e l'etichetta "Bozza"); campi del documento
   (day, time, endTime, order, kind, ref, title, note, place con zona,
   actual {text?, ref?}, createdByUid, createdAt, updatedAt, updatedByUid);
   regole con sectionBase e firma; elimina solo autore o OWNER; test in
   rules-tests/sections/itinerary.test.mjs; raccolta in auditSections
   (functions/src/audit/audit-changes.ts) e nell'elenco delle sezioni
   dell'Audit Trail; "itinerary" in trip-duplication-policy (non copiato);
   deleteTrip la cancella già con le sottoraccolte; informativa: nessuna
   voce nuova di dati personali (stessi dati delle sezioni). Stato vuoto
   comune con invito ad aggiungere. Info del viaggio vere (giorni dal
   viaggio, nomi con tripStaysMemberNamesProvider, catalogo dagli elementi
   delle sezioni come la Mappa).
2. Giorno per giorno, zone, riordino solo delle voci senza ora, avvisi
   (sovrapposizioni con endTime quando c'è).
3. "Nuovo" dal "+" per ogni sezione (decisione 13 del 26/11: editor vero
   della sezione, poi la voce; alloggi e bucket list solo se l'editor si
   chiama senza modificarlo, altrimenti solo "Cerca").
4. Previsto/fatto (testo o elemento), condividi il giorno.
5. Vista mappa dell'itinerario; pulsante "Aggiungi all'itinerario" sulle
   card delle sezioni nuove (giorno e ora facoltativa).
Poi: COERENZA dal gruppo F (F2 dialoghi e username, F3 token, data/ora,
130 %), E, D, B, C con la home, A per ultimo.

## Correzioni al piano dell'Itinerario (26/11/2026)
Registrate in docs/design/MAPPA-ITINERARIO.md (sezione 8bis):
- Decisione 12: giorni = dal primo all'ultimo giorno del viaggio (niente
  "da oggi"); voci fuori dalle date nel gruppo "Fuori dalle date";
  viaggio senza date: invito a impostarle.
- Decisione 13 (sostituisce la 11): "+" chiede prima cosa aggiungere
  (Voce libera, Giornata libera o una sezione); per una sezione "Nuovo"
  (editor vero della sezione, poi la voce) oppure "Cerca" (elementi non
  ancora nell'itinerario per primi); poi giorno e ora facoltativa. Passo
  1: scelta e "Cerca"; passo 3: "Nuovo".

## Itinerario, passo 1: dati veri (1.63.0)
Valutazione (regola 1): (a) il modulo comune delle sezioni (TripSectionStore, codec, controlli, firma updatedByUid, sectionBase nelle regole, TripSectionEmpty) copre già tutto; (b) l'Itinerario lo usa in modo identico: TripItineraryCodec e StoreTripItineraryRepository al posto della bozza in memoria (tolti trip_itinerary_demo*.dart e l'etichetta "Bozza"); catalogo degli elementi preso dalla lettura della Mappa (nessuna lettura in più); "Cerca" nuovo foglio, perché nessun componente esistente cerca dentro una sola sezione con l'avviso "Già nell'itinerario"; (c) tocca firestore.rules (nuovo blocco itinerary: impatto solo sulla nuova raccolta, elimina solo autore o OWNER), functions (Audit Trail e duplicazione), test regole (rules-tests/sections/itinerary.test.mjs) e Flutter (18 test).
- Raccolta trips/{tripId}/itinerary; non copiata da duplicateTrip; deleteTrip la cancella con le altre sottoraccolte; registrata nell'Audit Trail con filtro e icona.
- Decisione 12: giorni solo dalle date del viaggio; gruppo "Fuori dalle date" (Linea del tempo in fondo, Giorno per giorno come scelta in fondo alla striscia); viaggio senza date: invito "Imposta le date" (Impostazioni > Informazioni).
- Decisione 13, prima parte: "+" chiede cosa aggiungere; per le sezioni "Cerca" (non ancora collegati per primi). "Nuovo" al passo 3.
- Informativa: nessuna voce nuova (stessi dati delle sezioni).

Prove da fare sul sito:
1. Itinerario di un viaggio senza voci: stato vuoto con invito, nessuna "Bozza".
2. "+" > Voce libera: il titolo è obbligatorio; salvata compare nel giorno scelto.
3. "+" > Prenotazione (o un'altra sezione) > cerca per nome > scegli > giorno e ora: la voce mostra nome e stato aggiornati dell'elemento; quelli già nell'itinerario hanno la scritta "Già nell'itinerario".
4. Con un secondo account viaggiatore: modifica una voce altrui (si può), il cestino compare solo sulle proprie (o per il proprietario).
5. Cambia le date del viaggio accorciandole: le voci rimaste fuori finiscono in "Fuori dalle date"; aprile e scegli un giorno.
6. Registro attività: aggiunta, modifica e eliminazione di voci dell'itinerario, con il filtro "Itinerario".
7. Duplica il viaggio: l'itinerario non viene copiato.

## Punto di ripresa (26/11/2026, dopo la 1.63.0)
Fatto: Itinerario passo 1 con i dati veri (1.63.0+72), decisioni 12 e 13
registrate (MAPPA-ITINERARIO sezione 8bis). Prossimo:
2. Giorno per giorno, zone, riordino delle sole voci senza ora, avvisi:
   già presenti dalla bozza e collegati ai dati veri nel passo 1; resta da
   rifinire con i dati veri (zona: area scritta dall'utente, poi città
   dell'elemento) e provare sul sito.
3. "Nuovo" dal "+" per ogni sezione (decisione 13): verificare per ogni
   sezione se l'editor si chiama senza modificarlo; alloggi e bucket list
   solo "Cerca" se servirebbe toccare un loro file (dirlo al proprietario).
4. Previsto/fatto (testo o elemento), condividi il giorno.
5. Vista mappa dell'itinerario; "Aggiungi all'itinerario" sulle card delle
   sezioni nuove.
Poi: COERENZA da F2, F3, E, D, B, C con la home, A per ultimo; Budget 2.

## Piano in 9 giri (prompt del 26/11/2026)
Ordine: giro 1 bug e correzioni piccole (9 punti), 2 Impostazioni, 3
Itinerario modello dati, 4 Mappa e card, 5 generale card/editor, 6
Itinerario passi 2-5, 7 Coerenza (D, E, B, C con la Home, A), 8 Budget 2,
9 audit completo. Fermarsi solo ai "CHIEDI OK", a un test che fallisce o
ai limiti d'uso. Un rilascio per punto (minor +1), mai 2.0.0.

### Giro 1.1 Statistiche nella valuta del budget (1.64.0)
Valutazione (regola 1): (a) il budget sceglie la valuta con
amaterasuShownCurrency (Aspetto, poi viaggio); Statistiche usava sempre la
valuta del viaggio; (b) stessa scelta nel caricamento delle Statistiche,
stessi tassi e totali (BudgetCategoryTotals, nessun calcolo nuovo); (c)
tocca solo trip_stats_data.dart; test Statistiche (+1). PDF del riepilogo
spese usa già la valuta del budget; la Home del viaggio non mostra totali.
Prova: Aspetto in EUR, viaggio in yen: Statistiche in EUR con gli stessi
totali del cruscotto del budget.

### Giro 1.2 Mappa: elenco dei luoghi senza posizione (1.65.0)
Valutazione (regola 1): (a) il contatore c'era, l'elenco no; gli elementi senza posizione sono già nel catalogo letto all'apertura; (b) il conteggio diventa l'elenco stesso (nessuna lettura in più), foglio comune showAmaterasuSheet con la miniatura dell'itinerario e il percorso della sezione (TripSearchSection.route); (c) tocca trip_map_builders/sources/view e il nuovo trip_map_missing.dart; test Mappa aggiornati.
Prova: Altro > Mappa, tocca "N senza posizione": elenco con sezione e nome; un tocco apre la sezione.

### Giro 1.3 Trasporti: un solo "Posti" (1.66.0)
Valutazione (regola 1): (a) c'erano due campi: testo "Posti" nel blocco Compagnia e passeggeri e i posti per passeggero (extras); (b) tolto il primo dall'editor, nessun dato cambiato: un testo già salvato resta e si vede sulla card; (c) tocca trip_transport_editor_blocks.dart e la chiave transportSeats; test trasporti 20.
Prova: Trasporti > Modifica: in "Compagnia e passeggeri" niente più "Posti"; i posti si scrivono per passeggero.

### Giro 1.4 Altro: barra Cerca, via Viaggiatori (1.67.0)
Valutazione (regola 1): (a) "Cerca" era una voce dell'elenco; "Viaggiatori" una pagina segnaposto (TripPlaceholderPage) usata solo da Altro; (b) barra in alto con lo stesso stile delle voci di Altro (stessi colori, bordo e raggio) che apre la stessa pagina /more/search; tolti voce, indirizzo /more/travellers e file della pagina segnaposto; i viaggiatori restano in Impostazioni del viaggio > Viaggiatori (approvata, non toccata); (c) tocca trip_more_page.dart, router.dart e 3 chiavi di testo; nuovo test trip_more_page_test.dart.
Prova: Altro: barra "Cerca" in alto che apre la ricerca; nell'elenco niente "Cerca" né "Viaggiatori".

### Giro 1.5 Info paese: significato dei numeri di emergenza (1.68.0)
Valutazione (regola 1): (a) i numeri venivano da Wikidata (P2852) senza significato; (b) lo stesso strumento tool/build_country_info.mjs legge anche il qualificatore "has use" (P366) e salva emergencyUses (codici fissi: police, fire, ambulance, general, coastGuard, deaf; 112/911/999/000/111 senza uso = numero unico); testi it/en nell'app; tenuti solo i codici ISO a 2 lettere (Wikidata aveva anche "GB-WLS"); (c) file rigenerato: cambia solo il nuovo campo (226 paesi su 255), nessuna chiamata dall'app; API-ESTERNE aggiornato (8 richieste dello script).
Nota: il significato è quello di Wikidata (es. Giappone 119 = vigili del fuoco; nella realtà anche ambulanza). Se un numero non ha significato noto, resta il solo numero.
Prova: Altro > Info paese (Giappone, Italia): ogni numero su una riga con il significato.

### Giro 1.6 Audit Trail unico con il filtro Spese (1.69.0)
Decisione del proprietario (26/11): filtro "Spese" nell'Audit Trail; "Storico della spesa" resta nei dettagli della spesa.
Valutazione (regola 1): (a) lo Storico del viaggio era un dialogo separato nella pagina Spese (BudgetTripHistoryDialog con BudgetHistoryList e la funzione listBudgetHistory); (b) l'Audit Trail usa BudgetHistoryList identico (nessun cambio a funzioni, dati, regole o calcoli del budget), caricato solo scegliendo "Spese"; persona/azione/periodo non valgono lì (avviso); (c) budget (modulo approvato), cosa cambia: tolto il pulsante orologio dalla pagina Spese e il file del dialogo non più usato; test budget 281 prima e dopo (il test del pulsante ora controlla che non ci sia). Informativa 7.2: aggiunti itinerario (mancava dalla 1.63.0) e filtro Spese.
Prova: Audit Trail > Filtri > Sezione "Spese": compare lo Storico del budget; la pagina Spese non ha più l'orologio; nei dettagli di una spesa "Storico della spesa" c'è ancora.

### Giro 1.7 Cestino al posto del menu con solo "Elimina" (1.70.0)
Casi trovati (tutti i PopupMenuButton dell'app): solo gli Alloggi (vista Card e viste Elenco/Dettagli: "Modifica" è già un pulsante a parte, il menu aveva solo "Elimina"). Gli altri menu hanno più voci e restano: checklist (azzera, duplica, stampa, CSV), spesa collegata (crea, collega) di alloggi e sezioni, esporta spese (PDF, CSV), inviti (copia, condividi, rigenera, revoca). Le sezioni nuove avevano già il cestino dalla COERENZA G.
Valutazione (regola 1): (a) cestino comune TripSectionMenu (stessa chiave "<prefisso>-menu-<id>"); (b) usato identico negli Alloggi, tolto trip_stay_card_menu.dart; (c) alloggi (modulo approvato), cosa cambia: solo il pulsante, stessa funzione di eliminazione con la stessa doppia conferma, stessi permessi (creatore o proprietario); test alloggi 80.
Prova: Alloggi: sulle card proprie c'è il cestino rosso (non i tre puntini), su quelle altrui no (tranne il proprietario); il cestino apre la conferma di sempre.

### Giro 1.8 Aspetto: più formati della data con esempio (1.71.0)
Valutazione (regola 1): (a) AmaterasuDates.day aveva 3 formati (lingua, gg/mm/aaaa, aaaa-mm-gg); (b) una sola funzione AmaterasuDates.withFormat per tutti i formati (nuovi: mdy, ymdSlash, long con intl nella lingua dell'app) usata anche per l'esempio sulla data di oggi nelle scelte di Aspetto (stesse chiavi appearance-date-<codice>); (c) impostazioni (modulo approvato), cosa cambia: solo le scelte di Data e ora; firestore.rules: validAppearance accetta i 3 nuovi valori (impatto solo sulle preferenze di Aspetto dell'utente, nessun'altra regola); test regole e date aggiornati. Applicato dove AmaterasuDates è già usato (sezioni nuove); nei moduli approvati arriva con la COERENZA (giro 7).
Prova: Impostazioni > Aspetto > Data e ora: le scelte mostrano la data di oggi in ogni formato; scegline uno e controlla le date in Itinerario, Prenotazioni o Note.

### Giro 1.9 Drive: diagnosi (nessuna modifica)
Errore reale: sul Web il collegamento usa il client OAuth letto alla build da --dart-define GOOGLE_DRIVE_WEB_CLIENT_ID (drive_web_authorization_web.dart). Il file .env.local.json usato dalla pubblicazione contiene solo GOOGLE_MAPS_WEB_API_KEY: il client ID è vuoto, authorizeGoogleDriveWeb lancia "GOOGLE_DRIVE_WEB_CLIENT_ID is not configured" e la pagina dell'archivio (trip_cloud_archive_page.dart, catch generico) mostra "non è stato possibile". Nessuna finestra Google si apre.
Da fare dal proprietario (console Google Cloud, progetto amaterasutrip):
1. API e servizi > Libreria: "Google Drive API" abilitata.
2. Credenziali: un "ID client OAuth" di tipo "Applicazione web" con origini JavaScript autorizzate https://amaterasutrip.web.app e https://amaterasutrip.firebaseapp.com (più http://localhost per le prove). Copiare l'ID (finisce con .apps.googleusercontent.com) in .env.local.json come "GOOGLE_DRIVE_WEB_CLIENT_ID" (file locale, mai nel codice).
3. Schermata di consenso OAuth: se è "In test" aggiungere ogni account che deve usarlo in "Utenti di test" (altrimenti "accesso bloccato"); ambito .../auth/drive.file (non richiede verifica Google).
4. Il browser deve permettere il popup di accounts.google.com (la richiesta parte dal tocco su "Google Drive").
5. Il token dura circa un'ora e non viene salvato: a ogni nuova operazione l'app richiede di nuovo il consenso.
Dopo il passo 2 serve una nuova pubblicazione (la build legge il client ID). Proposta per dopo: messaggio più preciso quando manca la configurazione (oggi è generico).

### Riepilogo Giro 1 (1.64.0 - 1.71.0)
Fatto: 1 Statistiche nella valuta del budget (1.64.0), 2 elenco senza posizione della Mappa (1.65.0), 3 un solo "Posti" nei Trasporti (1.66.0), 4 Altro con barra Cerca e senza Viaggiatori (1.67.0), 5 significato dei numeri di emergenza (1.68.0), 6 Audit Trail unico con filtro Spese e informativa 7.2 (1.69.0), 7 cestino negli Alloggi (1.70.0), 8 formati della data con esempio (1.71.0), 9 diagnosi Drive (sopra).
Prossimo: Giro 2 Impostazioni, con CHIEDI OK sullo schema finale prima di toccare.

## Giro 2 Impostazioni
Decisioni del proprietario (26/11): schema con la card Informazioni separata; segnalazioni e idee via email come Supporto (flusso unico, 2c).

### 2a Schema (1.72.0)
Valutazione (regola 1): (a) c'erano Privacy, Informazioni (App, Legale con la sola informativa, Supporto con email, Crediti) e "Assistenza e privacy" (modulo segnalazioni, stato dell'app, informativa, conformità): informativa, versione e assistenza comparivano due volte; (b) stessi componenti (AmaterasuSettingsCard) e stesse pagine interne, spostate: Conformità in Privacy e legale (/settings/privacy/compliance), Contatti in Assistenza (nuovo modulo condiviso AmaterasuSupportEmail), Informazioni = Stato dell'app + Crediti e licenze (riga comune InformationSubItem estratta da information_app_page, identica); tolte le pagine Legale e Supporto delle Informazioni e le voci doppie; (c) impostazioni (modulo approvato), cosa cambia: solo posizione e titoli delle voci, nessun dato o regola; nuovo test settings_schema_test.dart (ordine, distanza, voci di ogni pagina, 130 %).
Prova: Impostazioni: l'ordine nuovo; Privacy e legale > Conformità; Assistenza > Contatti apre l'email; Informazioni > Crediti e licenze > Licenze open source.

### 2b Spaziature uniformi (1.73.0)
Riferimento Privacy: margine 20/12/20/32, 10 tra le card. Diversi e corretti: Assistenza (margine in alto 4, card attaccate), righe di Stato dell'app (attaccate, in Crediti 10), impostazioni del viaggio Gestione e Privacy (margine in alto 8; gestione viaggio è approvata: cambia solo il margine di 4 punti). Account, Dati, Aspetto, Informazioni e pagina principale erano già uguali. Test: distanza 10 controllata anche in Assistenza.
Prova: Impostazioni > Assistenza e Informazioni > Stato dell'app: distanza uguale tra le voci.

### 2c Segnalazioni e idee in un solo flusso, per email (1.74.0)
Decisione del proprietario: email come Supporto. Valutazione (regola 1): (a) due flussi: email preparata (Informazioni > Supporto) e modulo con raccolta feedback (Assistenza, Extra F); (b) un solo modulo AmaterasuSupportEmail (Contatti, Segnala, Suggerisci: stessa email, oggetto diverso, versione, build e lingua); tolti feedback_sheet.dart e feedback_repository.dart; (c) firestore.rules: la raccolta feedback non accetta più scritture (impatto: nessun nuovo messaggio nel database); restano elenco ed eliminazione per l'autore, usati dalla cancellazione dell'account, che non cambia e continua a cancellare le vecchie segnalazioni; test regole feedback riscritti (2); informativa 7.1 e conformità aggiornate.
Prova: Impostazioni > Assistenza > Segnala un problema / Suggerisci un'idea: si apre l'app di posta con oggetto e versione; Contatti: email vuota.

### Riepilogo Giro 2 (1.72.0 - 1.74.0)
Fatto: schema finale (1.72.0), spaziature (1.73.0), flusso unico per email (1.74.0). Prossimo: Giro 3 Itinerario (modello dati), con CHIEDI OK sullo schema degli Scali dei Trasporti.

## Giro 3 Itinerario: modello dati (prompt del 30/11/2026, giri 1-2 fatti)
Passi: 3a Scali nei Trasporti; 3b voci dei trasporti in più parti e date automatiche lette dall'elemento (day + endDay); 3c ordine unico (numeri, distanze verso la voce successiva, zona solo etichetta con un nome per quartiere, frecce di riordino, nuova voce in fondo al giorno); 3d "Nuovo" dall'itinerario.
Regole costi Google (30/11): una foto per luogo, mai in automatico, solo al tocco con cache; quota esaurita (429) = icona senza riprovare; nessuna chiamata nuova senza dirlo; campi minimi.

### 3a Scali nei Trasporti (1.75.0)
Decisione del proprietario (26/11): fino a 3 scali in extras.stops; ogni scalo luogo (nome obbligatorio; indirizzo, placeId, posizione facoltativi), arrivo e ripartenza (giorno e ora), fuso facoltativo.
Valutazione (regola 1): (a) i trasporti avevano solo da/a e lo scalo calcolato dal codice di prenotazione; (b) nuovo modello TripTransportStop dentro gli extras (stesso schema dei campi rari), blocco a tendina AmaterasuFoldSection con i campi comuni (luogo Google come da/a, giorno, ora): nessuna chiamata Google nuova, la ricerca è quella che c'era; (c) firestore.rules: validTransportExtras accetta "stops", controllo compatto per scalo (testi uniti da "~" in un solo confronto, perché con controlli separati il terzo scalo superava il limite di 1000 operazioni; l'app cambia "~" in "-"); posizione: le regole controllano che sia un numero, l'intervallo lo controlla l'app. Test regole: 7 casi sbagliati, 3 scali creati e modificati da un altro membro. Test Flutter: salvataggio, card, editor, pin sulla Mappa.
Prova: Trasporti > nuovo volo > Scali > Aggiungi scalo (Doha, orari) > Salva: la card mostra "Scali: Doha 14:05–16:30"; la Mappa ha il pin di Doha tra partenza e arrivo.

### 3b Date automatiche e trasporti in più voci (1.76.0)
Valutazione (regola 1): (a) le voci collegate copiavano solo nome, luogo e stato; il catalogo della Mappa ha già tutte le date degli elementi; (b) TripItineraryRef porta giorno, ora, ultimo giorno e le parti di un trasporto (TripItineraryLeg: partenza, scali, arrivo); la voce collegata legge dal vivo giorno e ora (il giorno salvato resta solo come riserva se l'elemento perde le date); con date: le voci nascono subito senza editor; un trasporto = una voce per parte (campi part e stopIndex), tolte insieme con la conferma "tutte le parti"; alloggio: endDay = check-out, "fino al", i giorni coperti non sono "senza voci"; voci nuove in fondo al giorno (TripItineraryLogic.atEnd); editor: per le voci con date dell'elemento una nota al posto di giorno e ora; (c) firestore.rules (solo itinerary): campi endDay, part, stopIndex; test regole (+1 caso, 5 casi sbagliati) e Flutter (trip_itinerary_dates_test).
Da sistemare nell'audit: trip_map_sources.dart (~290 righe) e trip_itinerary_screen.dart (~220) oltre le 200 righe.
Prova: Itinerario > "+" > Trasporto > un volo con scalo: compaiono subito "Partenza da", "Scalo a", "Arrivo a" nei giorni giusti; cambia l'ora nel trasporto: l'itinerario si aggiorna con Aggiorna; cestino su una parte: escono tutte. "+" > Alloggio: voce al check-in con "fino al".

### 3c Ordine unico (1.77.0)
Valutazione (regola 1): (a) il giorno mostrava gruppi per zona in ordine di orario della prima voce (riordinava), la linea della mappa andava per ora; (b) un solo ordine (TripItineraryLogic.compare: ora, poi ordine a mano) per lista, numeri, distanze e linea: TripItineraryDayContent elenco unico con numeri (tripItineraryNumbered), distanza verso la voce successiva con posizione; pin numerati (TripMapPoint.number, stesso disegno del numero dei gruppi) e tripMapRoutes che segue il numero; zona solo etichetta con un nome per quartiere (tripItineraryZoneName toglie "City", "Ward", "-ku", "-shi", 区, 市); frecce su/giù sulle voci senza ora (solo senza filtri), che scrivono l'ordine come RIORDINA; nuove voci già in fondo al giorno dalla 1.76.0; (c) nessuna regola, solo l'Itinerario e la vista mappa; test aggiornati (zona, numeri, frecce).
Prova: Itinerario > Giorno per giorno: voci numerate; frecce su/giù sulle voci senza ora; vista Mappa: pin con gli stessi numeri e linea nello stesso ordine; due luoghi "Taito City" e "Taito" mostrano la stessa zona.

### 3d "Nuovo" dall'itinerario (1.78.0)
Valutazione (regola 1): (a) gli editor di alloggi, trasporti, prenotazioni, ristoranti e luoghi salvati si aprono con una funzione di salvataggio passata da fuori (onSave), come fanno le loro pagine; la bucket list ha l'editor dentro la sua pagina (parte privata del modulo approvato); (b) nuovo modulo trip_itinerary_new_element.dart che apre l'editor identico e restituisce l'id creato; poi si rilegge il catalogo e la voce nasce come con "Cerca" (date automatiche se l'elemento le ha); bucket list: solo "Cerca" (per "Nuovo" servirebbe cambiare un suo file: detto al proprietario); (c) nessuna regola, nessun editor modificato; test trip_itinerary_new_test (ristorante, bucket list senza "Nuovo").
Prova: Itinerario > "+" > Ristorante > Nuovo: si apre l'editor dei ristoranti; salva: compare la voce (con giorno e ora da scegliere se il ristorante non è prenotato). "+" > Bucket list: solo la ricerca.

### Riepilogo Giro 3 (1.75.0 - 1.78.0)
Fatto: scali nei trasporti (1.75.0), date automatiche e trasporti in più voci (1.76.0), ordine unico con numeri, distanze, zona etichetta e frecce (1.77.0), "Nuovo" dall'itinerario (1.78.0). Giorni del viaggio, "Fuori dalle date", "+" con Cerca, regole e duplicazione erano già nella 1.63.0.
Prossimo: Giro 4, prima l'audit dei costi Google (solo analisi), poi le correzioni dei costi e le funzioni di Mappa e card; CHIEDI OK sui confini delle città.

## Giro 4 Mappa, card e costi Google
### 4a Audit dei costi e regole applicate (1.79.0)
Audit completo in docs/audit/COSTI-GOOGLE.md (chiamate, campi, sessioni, uso tipico, risparmio stimato).
Valutazione (regola 1): (a) foto chieste in automatico da AmaterasuPlacePhotoCarousel e BucketPlacePhoto, fino a 5 per luogo; ricerca da 2 caratteri; Place Details con displayName (Pro); (b) nuovo modulo condiviso AmaterasuPhotoBudget (una foto per luogo, solo al tocco, max 8 per sessione, memoria di sessione, stop al primo errore o 429) usato identico dai due componenti; maxPhotos = 1; ricerca da 3 caratteri, pausa 600 ms nella destinazione; Place Details senza displayName quando c'è il suggerimento (Essentials); (c) bucket list (modulo approvato): cambia solo il momento della richiesta della foto e il minimo di 3 caratteri; nessun dato o regola; test foto degli alloggi riscritti, nuovo test della bucket list.
Non fatto con motivo: mappa unica tra due pagine (costo zero entro la soglia), clickableIcons (non esiste in Flutter: arriva con lo stile pulito).
Prova: apri Alloggi e Bucket list: nessuna foto, solo "Mostra foto"; toccalo: una foto; riapri: la foto c'è senza nuova richiesta. Crea un luogo: la ricerca parte da 3 lettere.

### 4b Mappa pulita, zoom sul pin, voci nello stesso luogo (1.80.0)
Valutazione (regola 1): (a) lo stile scuro comune mostrava luoghi, negozi e fermate di Google (toccabili); il tocco su un pin apriva solo il riquadro; voci nello stesso luogo: solo la prima; (b) amaterasuCleanMapStyle = stile scuro comune + luoghi, trasporti, icone delle strade e nomi minori nascosti (la mappa della destinazione resta com'era); tocco su un pin: zoom (almeno 16) e riquadro; tripMapSamePlace raccoglie le voci entro circa 10 m e il riquadro le scorre con le frecce; (c) solo Mappa e vista Mappa dell'Itinerario, solo estetica; nessuna chiamata nuova (lo stile non costa); test trip_map_clean_test.
Prova: Mappa: niente icone di Google; tocca un pin: la mappa si avvicina; due voci nello stesso luogo: frecce "1/2" nel riquadro.

### 4c Riquadro come card, finestra Info, "Portami alla selezione" (1.81.0)
Valutazione (regola 1): (a) il riquadro aveva solo miniatura e testi, "Apri la sezione" apriva la pagina senza portare all'elemento; Cerca evidenzia già nelle sezioni nuove (tripSectionFocusProvider); (b) TripMapPoint porta il placeId (sezioni, alloggi, bucket list); riquadro e finestra Info usano AmaterasuPlacePhotoCarousel identico (foto solo al tocco, budget di sessione); nuova finestra trip_map_info.dart con "Portami alla selezione": sezioni nuove = stesso segno di Cerca, bucket list = piccolo aggancio di sola navigazione (?focus=, bucket_focus_part.dart: scorre ed evidenzia 3 secondi; ok del proprietario), alloggi = apre la pagina (evidenza con COERENZA D1); (c) bucket list (modulo approvato): parametro focusId nella pagina e nel percorso, una parte nuova; nessun dato o funzione cambiati. Test: trip_map_info_test.
Prova: Mappa > tocca un pin: card con "Mostra foto"; "Apri la sezione" > finestra Info > "Portami alla selezione": la sezione si apre ed evidenzia l'elemento; prova con un'attività della bucket list.

### 4d Icone dei pin per tipo di luogo e Legenda (1.82.0)
Valutazione (regola 1): (a) i pin avevano l'icona della sezione; nessun tipo di luogo; (b) nuovo trip_map_kind.dart: tipo ricavato da sezione, categoria (tipo di trasporto, categoria di prenotazioni e luoghi, tipo della bucket list) e parole del nome (tempio/santuario/-ji/chiesa, museo/galleria, parco/giardino/lago) senza richieste a Google; TripMapPoint.kind dà l'icona del pin (stesso disegno dei marcatori); Legenda con i tipi presenti (pulsante accanto al contatore, anche nella vista Mappa dell'Itinerario); (c) solo mappa; test trip_map_kind_test.
Prova: Mappa: icone diverse (treno, tempio, ristorante...); "Legenda" (i) elenca i tipi presenti.

### 4e Filtro "In itinerario" nella Mappa (1.83.0)
Valutazione (regola 1): (a) i filtri della Mappa (TripItineraryFilters) attenuavano già i luoghi senza giorno; (b) stesso meccanismo: valore inItinerary nei filtri, gruppo mostrato solo nella pagina Mappa; le voci dell'itinerario si leggono solo mentre il filtro è attivo (nessun ascoltatore altrimenti); (c) solo Mappa; test in trip_map_test.
Prova: Mappa > Filtri > In itinerario > "Attenua quelli già inseriti": gli elementi già nell'itinerario diventano trasparenti.

### 4f "Aggiungi all'itinerario" dalle card (1.84.0)
Valutazione (regola 1): (a) si poteva aggiungere solo dal "+" dell'Itinerario; (b) funzione condivisa addElementToTripItinerary (stessa logica del "+": date automatiche, editor solo senza date, in fondo al giorno, niente doppioni) usata dal pulsante comune delle azioni rapide (TripSectionList.onItinerary, icona "playlist_add") in trasporti, prenotazioni, ristoranti, luoghi salvati, e dalla card della bucket list (ok del proprietario: un pulsante accanto a Modifica); note e shopping non hanno un luogo collegabile (l'Itinerario collega solo le sezioni con luogo: regole); alloggi (approvati) restano dal "+"; letture solo al tocco (viaggio, catalogo, voci); (c) bucket list: un pulsante nella card, nessun dato cambiato. Test trip_itinerary_add_element_test.
Prova: Prenotazioni > icona "aggiungi all'itinerario" su una card con data: messaggio "Aggiunto all'itinerario." con "Apri"; di nuovo: "Già nell'itinerario". Bucket list: lo stesso pulsante accanto a Modifica (sceglie giorno e ora).

### 4g Perimetro delle città: costi e fattibilità (in attesa dell'ok)
- Google "confini" (data-driven styling, livello LOCALITY): richiede una mappa vettoriale con Map ID e lo stile definito nella console (lo stile scuro dell'app andrebbe rifatto lì; con il Map ID lo stile scritto nell'app non vale). Il pacchetto Flutter delle mappe non dà accesso al livello dei confini: servirebbe un ponte JavaScript su misura. Servono anche gli ID Google delle città, che oggi non abbiamo (solo il nome della zona): una richiesta Geocoding/Places per città (salvabile). Costo dei confini: secondo la documentazione nessuna voce a parte oltre ai caricamenti della mappa, da confermare sul listino. Lavoro: alto, rischio sullo stile.
- Alternativa gratuita: poligono della città da OpenStreetMap (Nominatim, dati ODbL con attribuzione, massimo 1 richiesta al secondo), chiesto al tocco su "Mostra confini", ricordato per la sessione, disegnato con i poligoni che la mappa Flutter già supporta; da dichiarare in API-ESTERNE. Lavoro: medio, costo 0.
- Oppure non farlo: la zona resta un'etichetta.

### Riepilogo Giro 4 (1.79.0 - 1.84.0)
Fatto: audit e regole dei costi Google (1.79.0, docs/audit/COSTI-GOOGLE.md), mappa pulita con zoom e voci nello stesso luogo (1.80.0), riquadro come card con foto al tocco, finestra Info e "Portami alla selezione" con aggancio della bucket list (1.81.0), icone per tipo di luogo e Legenda (1.82.0), filtro "In itinerario" (1.83.0), "Aggiungi all'itinerario" dalle card (1.84.0).
In attesa: ok sul perimetro delle città (4g). Poi Giro 5 (generale: Info sulle card, editor a step, sezioni ridotte).

### Decisione 4g (01/12/2026)
Perimetro delle città: non si fa (decisione del proprietario). La zona resta un'etichetta.

## Giro 5 Generale: elenco dei casi (01/12/2026, prima di toccare)
1. Pulsante "Info" su ogni card (card semplice con le informazioni importanti, senza entrare in Modifica):
   - Sezioni nuove (trasporti, prenotazioni, ristoranti, luoghi salvati, note, shopping, checklist, ricordi): tutte passano da TripSectionList e TripSectionQuickActions; l'Info si costruisce dallo stesso TripSectionEntry (titolo, luogo, date, righe, chip, link) con un solo componente: un pulsante "Info" nelle azioni rapide, uguale per tutte.
   - Alloggi (approvati): TripStayQuickActions; stesso pulsante con le informazioni dell'alloggio (date, notti, prenotazione, cancellazione, servizi).
   - Bucket list (approvata): card con molti dettagli già visibili; pulsante "Info" accanto a "Aggiungi all'itinerario".
   - Itinerario: la voce ha già Modifica; Info = finestra della Mappa (trip_map_info) riusata.
   - I miei viaggi (TripCard) e card delle impostazioni: non sono elementi con dettagli (si aprono o si espandono): esclusi.
2. Editor "a step" per il "Nuovo" (componente unico): oggi tutti i blocchi (TripSectionBlock) partono aperti. Proposta: nel "Nuovo" restano aperti i blocchi essenziali (nome/luogo e quando), gli altri si chiudono sotto "Aggiungi dettagli"; in Modifica tutto come oggi. Casi: trasporti (7 blocchi; passi guidati per le tratte: già gli Scali a tendina), prenotazioni (6), ristoranti (6), luoghi salvati (3), note (3), shopping (2 editor), checklist (2), ricordi (3); alloggi (approvati, editor a sezioni proprie: passi guidati richiesti, da fare con il loro componente senza cambiare dati); bucket list (approvata, editor dentro la pagina: solo "Aggiungi dettagli" se possibile senza cambiare la logica).
3. Card con sezioni espandi/riduci che devono iniziare ridotte: categorie delle checklist (AmaterasuFoldSection, oggi aperte), storico della spesa e blocchi dei dialoghi del budget (già chiusi), novità (aperta solo l'ultima: resta), blocchi di Converti (già chiusi). Da cambiare: categorie delle checklist.
Ordine proposto dei rilasci: 5a Info sulle card delle sezioni nuove e dell'Itinerario; 5b Info su alloggi e bucket list; 5c "Aggiungi dettagli" negli editor delle sezioni nuove; 5d passi guidati di alloggi e bucket list; 5e categorie delle checklist ridotte.

### 5a "Info" sulle card delle sezioni nuove e dell'Itinerario (1.85.0)
Valutazione (regola 1): (a) le card mostrano tutto ma per i dettagli si entrava in Modifica; (b) un solo componente showTripSectionInfo costruito dallo stesso TripSectionEntry della card (stesse righe TripSectionCardLine, etichette e link; foto solo al tocco) e un pulsante "Info" nelle azioni rapide comuni (tutte le sezioni nuove insieme); voci dell'Itinerario: la finestra Info della Mappa (trip_map_info) riusata; (c) solo componenti comuni, nessun dato; test trip_section_info_test e Itinerario.
Prova: Prenotazioni (o un'altra sezione) > icona "i" su una card: card semplice con le informazioni; Itinerario > "i" su una voce: finestra Info con "Portami alla selezione".
Prossimo: 5b Info su alloggi e bucket list.

### 5b "Info" su alloggi e bucket list (1.86.0)
Valutazione (regola 1): (a) alloggi e bucket list (approvati) non avevano Info; (b) stessa finestra comune showTripSectionInfo: per gli alloggi il contenuto si costruisce dai dati dell'alloggio (trip_stay_info.dart: check-in/out con orari, notti, stato e tipo, codice, note, link, foto al tocco), pulsante nelle azioni rapide (Elenco, Dettagli) e accanto a Modifica nella vista Card; per la bucket list dalla card (tipo, categoria, indirizzo, note, link utili); (c) moduli approvati, cosa cambia: solo un pulsante in più che apre la finestra in sola lettura; nessun dato, funzione o regola. Test trip_stay_info_test; suite completa 753.
Prova: Alloggi > "i" su una card: date, notti, codice; Bucket list > "i" accanto ad "Aggiungi all'itinerario".
Prossimo: 5c "Aggiungi dettagli" negli editor del "Nuovo" (sezioni nuove).
Drive: il valore ricevuto il 01/12 era il segreto del client (GOCSPX-...), non l'ID: non inserito; chiesto l'ID client (.apps.googleusercontent.com) e di rigenerare il segreto.

### Drive (01/12/2026)
ID client OAuth web inserito in .env.local.json (escluso da git) come GOOGLE_DRIVE_WEB_CLIENT_ID; sito ripubblicato (1.86.0+95). Il segreto non è usato dall'app; il proprietario ha deciso di non rigenerarlo.

### 5c "Aggiungi dettagli" negli editor del "Nuovo" (1.87.0)
Valutazione (regola 1): (a) tutti i blocchi degli editor partivano aperti; (b) un solo componente: TripSectionEditorFrame(isNew) mette i blocchi essenziali in cima e quelli di dettaglio (TripSectionBlock.detail o widget che dichiarano TripSectionDetailBlock) in un'unica tendina chiusa "Aggiungi dettagli", aperta da sola se c'è un errore; in Modifica nessun cambiamento. Essenziali: trasporti tipo/percorso/orari (Scali già a tendina), prenotazioni nome e quando/dove, ristoranti luogo, luoghi salvati luogo e categoria, note testo, shopping acquisto; checklist e ricordi invariati (già brevi); (c) solo editor delle sezioni nuove, nessun dato; l'aiuto dei test apre "Aggiungi dettagli" dopo "Nuovo" (come una persona); nuovo trip_section_details_test.
Prova: Trasporti > Nuovo: tipo, percorso e orari, poi "Aggiungi dettagli" per compagnia, prenotazione, costo...; Modifica di un trasporto: tutto come prima.
Prossimo: 5d passi guidati di alloggi e bucket list (moduli approvati), 5e categorie delle checklist ridotte.

### 5e Sezioni espandibili ridotte all'inizio (1.88.0)
Dall'elenco dei casi: l'unica che partiva aperta erano le categorie delle checklist (AmaterasuFoldSection); ora partono ridotte con il riepilogo "3/8". Gli altri casi (budget, Converti, storico della spesa) erano già chiusi; le Novità aprono solo l'ultima versione (resta). Test checklist aggiornati (aprono la categoria come una persona).
Prova: Checklist > una lista: categorie chiuse con "3/8"; tocca per aprire.
Prossimo: 5d passi guidati di alloggi e bucket list (moduli approvati).

### 5d Passi guidati degli alloggi (1.89.0)
Valutazione (regola 1): (a) l'editor degli alloggi (approvato) mostrava tutte le sezioni; i passi guidati servono solo per trasporti con più tratte (fatto con gli Scali a tendina, 1.75.0) e alloggi; la bucket list non è tra i casi richiesti e resta com'è; (b) nel nuovo alloggio luogo, tipo, date e stato in vista e il resto in una sola tendina "Aggiungi dettagli" (AmaterasuFoldSection, stessa del componente comune; aperta se c'è un errore); in Modifica stesso ordine di prima; (c) alloggi (modulo approvato), cosa cambia: solo come si presentano le sezioni del nuovo alloggio; nessun dato, campo, controllo o regola. Test: aiuto openStayDetails (apre la tendina come una persona), nuovo trip_stay_steps_test.
Prova: Alloggi > Nuovo alloggio: luogo, tipo, date e stato; "Aggiungi dettagli" per il resto; Modifica di un alloggio: come prima.

### Riepilogo Giro 5 (1.85.0 - 1.89.0)
Fatto: Info sulle card delle sezioni nuove e dell'Itinerario (1.85.0), Info su alloggi e bucket list (1.86.0), "Aggiungi dettagli" negli editor del Nuovo (1.87.0), categorie delle checklist ridotte (1.88.0), passi guidati degli alloggi (1.89.0).
Prossimo: Giro 6, Itinerario passi 2-5 (MAPPA-ITINERARIO sezione 7) con le decisioni dei giri 3-4.

## Giro 6 Itinerario passi 2-5
Confronto con MAPPA-ITINERARIO sezione 7 (le decisioni dei giri 3-4 prevalgono):
- Passo 2 (giorno per giorno, riordino, avvisi): fatto (1.63.0, 1.76.0-1.77.0: vista giorno, riordino delle sole voci senza ora con RIORDINA e frecce, sovrapposizioni con ora di fine, giorni senza voci, "Fuori dalle date").
- Passo 3 ("Nuovo" dall'itinerario): fatto (1.78.0, tutte le sezioni con editor richiamabile; bucket list solo Cerca).
- Passo 4 (previsto/fatto, condividi il giorno): completato nella 1.90.0 (sotto).
- Passo 5 (Mappa con filtri, gruppi, riquadro, distanza e "Apri su Maps"): fatto (1.62.0, 1.77.0, 1.80.0-1.84.0).

### Passo 4 completato (1.90.0)
Valutazione (regola 1): (a) "fatto invece" accettava solo testo (decisione 5: testo o elemento; actualSection/actualRefId erano già nei dati e nelle regole); la condivisione usava il titolo grezzo senza numeri; (b) editor: "Collega un elemento" con ricerca nel catalogo già letto (trip_itinerary_actual_pick.dart), chip per toglierlo; la riga mostra "Fatto invece: <nome aggiornato>"; in Modifica l'editor riceve la voce salvata; condivisione con tripItineraryNumbered e tripItineraryTitle (funzione comune con la riga); (c) nessuna regola cambiata; test trip_itinerary_done_share_test.
Prova: Itinerario > Modifica una voce > Previsto / fatto > Collega un elemento > scegli: la voce mostra "Fatto invece: <nome>"; Giorno per giorno > Condividi: righe numerate "1. 09:00 ...", "Arrivo a ...".
Prossimo: Giro 7 COERENZA (D, E, B, C con la Home, A per ultimo).

### Striscia dei giorni scorrevole con il mouse (1.91.0, richiesta del 01/12)
Valutazione (regola 1): (a) la striscia dei giorni dell'Itinerario (ListView orizzontale) non si trascinava col mouse sul Web; la striscia delle ore del Meteo era uguale; (b) nuovo componente comune AmaterasuHorizontalStrip (lib/core/widgets/layout): frecce ai lati che spostano del 70 % della larghezza e si spengono agli estremi, trascinamento con dito/mouse/trackpad, rotella (anche verticale), elemento scelto centrato in vista; usato identico da Itinerario e Meteo (le altre strisce orizzontali sono selettori a segmenti o il percorso del Drive, non strisce di elementi); (c) nessun dato; test del componente (3).
Prova: Itinerario > Giorno per giorno: frecce, trascinamento col mouse, rotella; il giorno scelto resta visibile. Meteo: le ore si scorrono allo stesso modo.

## Giro 7 COERENZA (D, E, B, C con la Home, A per ultimo)
### Gruppo D - Alloggi (1.92.0)
- D1: l'elenco degli alloggi usa il segno comune tripSectionFocusProvider (Cerca e "Portami alla selezione" della Mappa): scorre fino all'alloggio e lo evidenzia 3 secondi.
- D2: le sezioni dell'editor sono i blocchi a tendina comuni (TripSectionBlock); pulsanti comuni (AmaterasuButton) fissi in basso; "Aggiungi dettagli" già dalla 1.89.0.
- D3: titoli flessibili (blocco comune) e tendina "Prenotato su" a tutta larghezza (isExpanded).
- D4: eliminazione con la doppia conferma rossa comune (confirmAmaterasuAction).
- D5: date nel formato di Aspetto (AmaterasuDates) in card, dettagli, editor, cancellazione e periodo.
Moduli approvati: alloggi, cambia solo l'aspetto e la conferma; nessun dato, campo o regola. Test: eliminazione aggiornata, nuovo trip_stays_focus_test; suite 762.
Prova: Cerca un alloggio o "Portami alla selezione" dalla Mappa: l'alloggio è evidenziato; Modifica: sezioni a tendina; Elimina: due conferme; Aspetto > formato data: cambia anche negli alloggi.
Prossimo: gruppo E (bucket list).

### Punto di ripresa (01/12/2026, dopo la 1.92.0)
Fatto nel Giro 7: gruppo D (1.92.0); prima, la striscia dei giorni con frecce e mouse (1.91.0).
Gruppo E (bucket list) misurato, da fare in tre rilasci:
- E-a: E1 "+" in alto a destra come le sezioni (oggi in basso nella pagina), E2 matita in alto (c'è già; togliere la voce di menu se rimasta), E5 filtri con il componente condiviso, E6 nomi dei votanti con la funzione comune dello username, E7 18 colori scritti a mano in token e prova al 130 %.
- E-b: E3 circa 137 testi _t(...) in 9 file da spostare in app_it.arb / app_en.arb (chiavi bucket...), senza cambiare le frasi.
- E-c: E4 sostituire le copie della bucket list con i moduli comuni lib/core/links e lib/core/places (stesso comportamento; test prima e dopo).
Poi: gruppo B (Home globale), C (Home del viaggio per fase, HOME-VIAGGIO.md, 5 passi), A per ultimo (budget: test prima e dopo, A4 verificare il significato dei totali prima di rinominarli).

### Gruppo E - Bucket list (1.93.0)
- E1 "+" in alto a destra: già così (intestazione della pagina), nessuna modifica.
- E2 matita in alto nella card: già così, nessun menu con "Modifica".
- E3: i 136 testi _t('it', 'en') in lib/l10n (126 automatici con le stesse frasi, chiavi bucket..., 109 chiavi; 9 a mano con segnaposto per numeri e nome); tolti _t e la scelta della lingua della pagina (era la stessa lingua dell'app); AUDIT L5/L6: bucket list risolta.
- E5: pulsante comune dei filtri (AmaterasuFilterIconButton) con il numero dei filtri attivi; il pannello resta il suo (ricerca e ordinamento non sono nel pannello comune), "Azzera filtri" c'era già.
- E6: la bucket list non mostra nomi dei votanti (solo conteggi e medie): niente da cambiare.
- E7: i colori scritti a mano compaiono al massimo due volte ciascuno (regola: token da tre usi): restano; prova al 130 % da fare a mano.
Moduli approvati: bucket list, cambiano solo il pulsante dei filtri e da dove arrivano i testi (identici). Suite 762, controllo traduzioni ok.
Prova: Bucket list in italiano e in inglese: stesse frasi di prima; Filtri: il pulsante mostra il numero dei filtri attivi. Al 130 % su telefono: nessun testo fuori dallo spazio.
Prossimo: E4 (moduli comuni di link e luoghi nella bucket list), poi B, C, A.

### Gruppo E4 - moduli comuni nella bucket list (1.94.0)
Valutazione (regola 1): (a) la bucket list aveva tre copie della logica dei link (Maps dalla foto, link utili, "Apri mappa" nell'editor) e un suo ponte JavaScript per la foto (amaterasu_bucket_photos.js); (b) link: AmaterasuWebLink.googleMaps + AmaterasuLinkOpener.openMaps/openWebLink (stessi testi, stessa nuova scheda, "Copia link"); foto: servizio comune amaterasuPlaceInfoProvider (stessa richiesta, cache di sessione e budget foto); tolti i tre file del caricatore, il file JS e la sua riga in index.html; (c) bucket list (approvata), cambia solo da dove passano link e foto: nessun dato o regola; la ricerca dei luoghi della bucket list resta la sua (ha il controllo dei doppioni). Test foto aggiornato; suite verde.
Prova: Bucket list: tocca la foto (Mostra foto), poi la foto per Google Maps; un link utile si apre in una nuova scheda; "Apri mappa" nell'editor.
Gruppo E completato. Prossimo: gruppo B (Home globale).

### Gruppo B - Home globale (1.95.0)
Valutazione (regola 1): (a) /home era la pagina di prova "Login completato!" con nome completo, email e UID; "I miei viaggi" aveva già le card dei viaggi; (b) le funzioni private della card (stato, etichetta, date, avanzamento, riga in fondo) estratte identiche in trip_card_for.dart e usate da "I miei viaggi" e dalla nuova Home; Home: saluto con lo username (profilo), viaggio in corso o prossimo con conto alla rovescia, fino a 3 altri viaggi non conclusi, stato vuoto comune, "Nuovo viaggio", "Tutti i miei viaggi", Impostazioni; nessuna email o UID; tolte 7 chiavi della pagina di prova (lo script di rimozione ora tocca solo le chiavi di primo livello); (c) gestione viaggio (approvata): solo spostamento di codice in "I miei viaggi", stesso aspetto e comportamento; test home_page_test (3, anche al 130 %), suite 765.
Prova: dopo l'accesso: saluto con lo username, prossimo viaggio con "Parte tra N giorni", "Nuovo viaggio", "Tutti i miei viaggi"; un viaggio in corso va in cima con "In viaggio adesso".
Prossimo: gruppo C (Home del viaggio per fase, HOME-VIAGGIO.md).

### Gruppo C - Home del viaggio per fase
#### Passo 1: struttura per fase e conto alla rovescia (1.96.0)
Valutazione (regola 1): (a) sotto la copertina c'erano tre riquadri (Itinerario, Bucket list, Altro) che ripetevano la barra inferiore; (b) fase calcolata in phases/trip_home_phase.dart (prima, durante, dopo nel fuso del dispositivo); riquadro comune TripHomeTile (stile delle card del workspace) usato da tutti i riquadri dei prossimi passi; primo riquadro TripHomeCountdown (conto alla rovescia con il sole, "Giorno X di Y", "Viaggio concluso" con la data di Aspetto); tolti i tre riquadri, il loro widget e 8 testi; copertina invariata; C2 colori: tutti i colori rimasti compaiono al massimo due volte (regola: token da tre usi); (c) gestione viaggio (approvata, piano HOME-VIAGGIO approvato): solo la home del viaggio; nessun dato o regola. Test trip_home_phase_test (giorni limite, tre fasi, 130 %).
Prova: un viaggio futuro: "Prima del viaggio" e "Mancano N giorni"; in corso: "Giorno X di Y"; concluso: "Viaggio concluso".
Prossimo: passo 2 (Prima: prontezza, scadenze, checklist valigia).

#### Passo 2: Prima - prontezza, scadenze, valigia (1.97.0)
Valutazione (regola 1): (a) esistevano già il calcolo delle notti senza alloggio (TripStaysGaps), l'apertura del check-in dei trasporti (TripTransportSchedule), la scadenza "da prenotare entro" e la barra delle checklist (TripChecklistProgress); (b) riusati identici in phases/trip_home_before_data.dart (dati letti una volta all'apertura con le letture esistenti, nessun ascoltatore sempre attivo) e trip_home_before_tiles.dart (tre riquadri TripHomeTile: "Sei pronto?" con ✔/✖ e tocco verso la sezione, "Prossime scadenze" max 5, "Valigia"); (c) solo la home del viaggio, il budget personale è solo letto (esiste o no); nessun dato o regola. Test trip_home_before_test (calcoli e riquadri al 130 %).
Prova: un viaggio futuro con un alloggio che non copre tutte le notti: "N notti senza alloggio" con ✖; un volo il giorno prima della partenza: andata ✔; una prenotazione "da prenotare" con scadenza: compare in "Prossime scadenze"; una checklist Valigia: barra di avanzamento.
Prossimo: passo 3 (Durante: oggi, prossimo evento, ora locale, emergenze, pulsanti rapidi).

#### Passo 3: Durante - Oggi, prossimo evento, sul posto, azioni rapide (1.98.0)
Valutazione (regola 1): (a) esistevano già le letture delle sezioni, il calcolo dell'ora in un fuso (AmaterasuZoneClock), i numeri di emergenza con il loro uso (Info paese, tripCountryEmergencyText), il dialogo "Crea spesa" (BudgetCreateDialog) e l'editor delle note; (b) riusati identici: phases/trip_home_during_data.dart (una lettura all'apertura; "Oggi" da check-in/check-out, trasporti attivi, prenotazioni non annullate, ristoranti prenotati e voci libere dell'Itinerario, quelle collegate sono già gli elementi delle sezioni), trip_home_today_tile.dart, trip_home_during_tiles.dart ("Sul posto": fuso salvato nei trasporti, altrimenti l'unico fuso del paese; azioni rapide); (c) solo la home del viaggio; il budget è usato solo con il suo dialogo esistente; nessun dato, regola o chiamata esterna nuova. Test trip_home_during_test (ordine, prossimo evento, fuso, pieno e vuoto al 130 %).
Prova: un viaggio in corso con un trasporto e una prenotazione di oggi con orario: "Oggi" in ordine e "Prossimo alle ..."; "Sul posto" con ora locale e numeri di emergenza; "Aggiungi spesa" apre il dialogo delle spese, "Aggiungi nota" l'editor delle note.
Prossimo: passo 4 (Meteo, spese finora e di oggi, debiti aperti).

#### Passo 4: Meteo e spese (1.99.0)
Valutazione (regola 1): (a) esistevano già la richiesta del Meteo (tripWeatherProvider, una per sessione con cache condivisa sul server), le sue icone ed etichette, e i totali delle spese delle Statistiche (modulo condiviso BudgetCategoryTotals: stessi tassi, stessa valuta, totale e per giorno); (b) la lettura delle spese delle Statistiche è stata estratta identica in tripStatsExpensesLoaderProvider (trip_stats_data.dart), usata da Statistiche e home; nuovo phases/trip_home_money_tiles.dart (Meteo del giorno di partenza o di oggi, Spese finora e di oggi); (c) budget solo in lettura, nessun calcolo cambiato; nessuna chiamata nuova (il Meteo è la stessa richiesta della sua pagina). Test trip_home_money_test e test delle Statistiche invariati e verdi.
Rinviati con richiesta di OK: "Debiti aperti" e "Conti da saldare" (calcolo dentro il budget approvato, da estrarre).
Prova: un viaggio che parte entro 16 giorni: "Meteo alla partenza"; in corso: "Meteo di oggi", "Spese: Finora ... / Oggi ..." uguali alla pagina Statistiche.
Prossimo: passo 5 (Dopo: statistiche, ricordi e PDF).

#### Passo 5: Dopo - statistiche e ricordi (1.100.0)
Valutazione (regola 1): (a) esistevano già la lettura e i calcoli delle Statistiche (tripStatsProvider, TripStats, totali del budget), le pagine Ricordi ed Esporta e il link della cartella del viaggio (cloudArchive.folderUrl, modulo link comune); (b) riusati identici in phases/trip_home_after_tiles.dart: tre numeri (notti, città, spese condivise) con tocco verso le Statistiche e riquadro Ricordi (diario e album, Esporta, cartella se collegata); testi già esistenti, nessuna chiave nuova; (c) solo la home del viaggio, nessun dato o regola, budget in sola lettura. Test trip_home_after_test (numeri, pulsanti, 130 %).
Prova: un viaggio concluso: "Statistiche" con notti, città e spese; "Ricordi" apre il diario, "Esporta" la pagina di esportazione, "Cartella del viaggio" Drive (solo se collegata).
Gruppo C completato tranne "Debiti aperti" e "Conti da saldare": serve l'OK per estrarre il calcolo dei debiti dal budget approvato.

#### Debiti aperti e conti da saldare (1.101.0, OK dell'utente 01/12)
Valutazione (regola 1): (a) il calcolo dei saldi personali era dentro il riepilogo dei conti del budget (BudgetUserSettlementSummary, approvato) con BudgetSnapshotDebts (stesso calcolo del server, test di parità); BUDGET-2 citava BudgetDebtOverviewCalculator, ma la pagina del budget non lo usa: scelto quello della pagina perché i numeri devono coincidere; (b) estratto senza cambiamenti in budget/calculations/budget_user_balances.dart (debiti per spesa, rimborsi confermati tolti, in attesa a parte, righe ordinate per valuta e persona), usato dal riepilogo e dalla home; nella home una lettura all'apertura (spese condivise non annullate e rimborsi di ciascuna, nessun ascoltatore), importi con BudgetDisplayAmount nella valuta di Aspetto, nomi con lo username (BudgetPeople); (c) budget: solo spostamento del calcolo; test del budget prima 281 verdi, dopo 281 verdi, nessun file di test del budget cambiato; nuovo trip_home_debts_test (calcolo e stessi importi home/riepilogo).
Prova: con una spesa pagata da un altro e divisa con te: "Debiti aperti" nella home mostra "Devi a <username>" con lo stesso importo di Spese > Conti; a viaggio concluso il titolo è "Conti da saldare".
Gruppo C completato. Prossimo: gruppo A (spese).

### Gruppo A - Spese (budget), OK dell'utente 01/12
#### A1-A4, A6 (1.102.0)
Valutazione (regola 1): (a) A1 risolto nella 1.46.0; A6 già così ("Fonte e data dei cambi" compare solo se ci sono cambi applicati): nessuna azione; (b) A2: nel riepilogo dei conti un solo messaggio "Sei in pari" quando non ci sono righe da dare né da ricevere (stesse righe di BudgetUserBalances), altrimenti i due riquadri come prima; A3: il selettore Condivise/Personali sale sopra il cruscotto e vale per cruscotto ed elenco (il cruscotto accetta `personal` dalla pagina e nasconde il suo); A4: significati verificati nel codice prima di rinominare: b6MyShare = somma delle mie parti → "La mia parte"; b6GroupTotal = totale delle spese condivise a cui partecipo → "Totale del gruppo"; btDashMyAdvances = quanto ho anticipato io → "Ho pagato"; btPersonalYourSharePaidAnd → "La mia parte (pagata e da saldare)"; btHistShare → "Parte"; spiegazione al tocco con budgetInfoLabel (nuovo, piccolo); (c) budget approvato: cambiano solo testi e posizione del selettore, nessun calcolo; test del budget 281 verdi prima e dopo (nessun file esistente cambiato) + coerenza_a_test (3).
Scelta mia: "Ho pagato" sostituisce "I miei anticipi" (stesso numero); il selettore unico usa le parole della pagina (Condivise/Personali).
Prova: Spese senza debiti: "Sei in pari"; con un debito: i due riquadri; il selettore in alto cambia sia il cruscotto sia l'elenco; tocca la "i" accanto a "La mia parte".

#### A5, A12, A13, A14 (1.103.0)
Valutazione (regola 1): (a) la ciambella usava 8 colori del tema con quattro arancioni vicini; le date del budget usavano il formato della lingua; l'elenco vuoto aveva solo icona e testo; esistono già AmaterasuDates e TripSectionEmpty; (b) A5: stessa tavolozza di token del tema in ordine nuovo, alternando caldi, chiari, verde (success), oro, rosso (primary), rosa (accentRose); A13: 7 date del budget (creazione, dettagli, storico spesa e viaggio, rimborsi, dichiara/segna pagato) con AmaterasuDates.day (identico a prima se in Aspetto non si sceglie un formato); le ore restano come prima; A14: TripSectionEmpty (chiave budget-empty) con "Aggiungi spesa" che apre lo stesso dialogo della pagina; senza pulsante (es. altri usi) resta il testo di prima; A12: i colori scritti a mano del budget compaiono al massimo due volte ciascuno (regola: token da tre usi), quindi restano; (c) budget: solo aspetto, nessun calcolo; test del budget verdi (esistenti invariati) + 1 test A14.
Scelta mia: verde e rosa nella ciambella per distinguere le categorie (sono colori del tema già usati nell'app).
Prova: Spese > cruscotto con 4-5 categorie: colori ben distinti; Impostazioni > Aspetto > formato data "aaaa-mm-gg": le date nel dettaglio spesa cambiano; elenco vuoto (filtri senza risultati): pulsante "Aggiungi spesa".

#### A7-A11 (1.104.0)
Valutazione (regola 1): (a) l'intestazione aveva 4 icone (Aggiorna, Esporta, Filtri, Aggiungi); esistono già AmaterasuFilterIconButton (filtri con conteggio), AmaterasuButton.destructive e confirmAmaterasuAction (doppia conferma); (b) A7/A11: tre icone: filtri comuni (conteggio di categoria, stato e periodo; l'ordinamento non conta), Aggiungi, "⋮" (il pulsante Esporta diventa il menu con Aggiorna, CSV, PDF; stesse chiavi, stesso export); il pannello dei filtri resta il suo (ha valuta e ordinamento); A9: "Proponi annullamento"/"Annulla spesa personale" come pulsante distruttivo rosso con la conferma comune a due tocchi, al posto del dialogo semplice; gli altri dialoghi usano già "Annulla" testo + azione piena; (c) budget: solo aspetto, stesse chiamate (requestCancellation/cancelPrivate); test del budget verdi + coerenza_a_header_test.
Scelte mie: A10 non fatto: nel budget "Modifica" crea una proposta di revisione da approvare, una matita in alto farebbe pensare a una modifica diretta, quindi resta il pulsante con il suo nome. A8 limitato alla conferma comune dell'annullamento: trasformare tutti i dialoghi dei soldi (revisioni, rimborsi, dichiara pagamento) in pannelli toccherebbe flussi approvati delicati per un guadagno solo estetico; resta come voce aperta per dopo la 2.0.
Gruppo A completato (A1 e A6 erano già a posto, A10 e A8 come sopra). Prossimo: Giro 8, Budget 2.
Prova: Spese: in alto filtri, + e "⋮"; con un filtro attivo compare il numero; "⋮" > Aggiorna / Esporta; dettaglio spesa > "Proponi annullamento": pannello di conferma, il primo tocco chiede di confermare di nuovo.

### Correzioni spese dalle sezioni (1.104.1, richiesta dell'utente 01/12)
1) Cambi mancanti sulle spese future. Causa: il servizio dei cambi rifiuta per scelta le date future ("FX date is in the future") e il server (ensureBudgetExpenseFx) blocca sulla spesa solo il tasso del giorno della spesa, che per il 27/08/2027 non esiste ancora: la spesa restava senza tasso ("— EUR", "Tasso di cambio non disponibile") ed era esclusa dai totali, dalle Statistiche e dalla home. La Yukata ha una data passata, quindi aveva il tasso storico. Soluzione (regola del tasso bloccato invariata, nessun cambio al server): una sola regola nell'app, BudgetFxService.forDay: data passata → tasso storico del giorno (come prima); data futura → ultimo tasso disponibile marcato "stimato" (BudgetFxQuote.estimated), etichetta "Cambio stimato" con spiegazione. Usata da importi mostrati, totali del budget (cruscotto, Statistiche, home) e budget personale. Per le date future l'app non chiede più al server di bloccare il tasso (falliva e costava una chiamata); quando la data arriva il blocco avviene come prima. Il tasso non dipende dal pagamento: si blocca alla data della spesa (se la spesa si paga prima, resta stimato fino a quel giorno). I cambi sono solo di visualizzazione: debiti e rimborsi restano nella valuta originale, nessun saldo cambia.
2) "Crea spesa" dalle sezioni senza "Personale". Causa: alloggi e sezioni aprivano il dialogo delle spese con sharedOnly: true, che nasconde "Personale"; la Yukata è stata salvata come spesa di gruppo con un solo partecipante. Soluzione: stesso dialogo della pagina spese con tutte le scelte (con tutti, con alcune persone, anticipata per altri, personale); se si sceglie Personale la spesa è privata (solo tua, budget personale) con "Vai a ..." e NON viene collegata alla card condivisa (gli altri non potrebbero leggerla); messaggio "Spesa personale creata nel tuo budget". Etichetta "Personale"/"Gruppo" su ogni spesa dell'elenco.
Modulo approvato alloggi: cambia solo "Crea spesa" (richiesta esplicita). Test: budget prima 286 verdi, dopo 289 (+3 nuovi del cambio stimato, nessun test del budget esistente cambiato); casi corretti: trip_stay_expense_test e trip_transport_page_test ora verificano che "Personale" ci sia (prima verificavano che mancasse); nuovo test "Personale: creata, non collegata". Server e test di parità invariati.
Yukata già creata: aprirla in Spese > dettaglio > "Proponi annullamento" (sei l'unico partecipante: l'annullamento è approvato subito) e ricrearla da Shopping > Crea spesa > Personale.

### Correzioni del 01/12 (seconda richiesta)
#### 1) Spesa personale collegata alla card (1.104.2)
Valutazione (regola 1): (a) la card cercava la spesa collegata solo tra le spese condivise (campo expenseId dell'elemento, visibile a tutti); "Collega spesa esistente" aveva due copie (alloggi e sezioni) con solo le condivise; la spesa personale creata dalla sezione ha già l'origine {sezione, id} salvata dal server, leggibile solo dal proprietario; (b) nuovo modulo comune sections/widgets/trip_section_personal_expense.dart: la card, senza expenseId, cerca tra le MIE spese personali quella con origine uguale all'elemento e la mostra ("Spesa personale: ..." con "Vedi spesa", dettaglio privato); nulla viene scritto nell'elemento condiviso, quindi gli altri non sanno che esiste; selettore comune "Scegli una spesa" con spese di gruppo e personali etichettate, usato da alloggi e sezioni (tolte le due copie); collegare una spesa personale esistente usa la nuova funzione setBudgetPrivateExpenseSource (cambia solo l'origine della spesa privata di chi chiama, nessun importo o stato; le condivise non si toccano); (c) modulo approvato alloggi e budget: cambia solo il collegamento della spesa (richiesta esplicita), nessun calcolo; test del budget 289 prima e dopo; caso corretto: trip_stay_expense_test controllava il titolo "Scegli una spesa condivisa", ora "Scegli una spesa"; nuovo test della spesa personale (card e selettore).
Scelta mia: una sola spesa personale per elemento è mostrata (la prima con quell'origine); collegarne un'altra sposta l'origine su questo elemento.
Prova: Shopping > Crea spesa > Personale: la card mostra "Spesa personale: ..." (un altro viaggiatore non la vede); su un altro elemento "Collega spesa esistente": compaiono anche le tue personali con l'etichetta.

#### 2) Alloggi nell'Itinerario come i trasporti (1.105.0)
Valutazione (regola 1): (a) i trasporti hanno già le parti (TripItineraryLeg: partenza, scali, arrivo) lette dall'elemento, create insieme e tolte insieme; un alloggio era una sola voce dal check-in con "fino al"; (b) stesso meccanismo per gli alloggi: due parti nuove checkIn e checkOut (giorno e ora dal check-in e dal check-out, posizione dell'alloggio), titoli "Check-in <nome>" / "Check-out <nome>", aggiornate dalle date dell'alloggio, tolte insieme come le parti di un trasporto (con la conferma della voce); sulla mappa dell'itinerario un solo pin per alloggio (la prima delle due voci); notti e "fino al" restano nell'alloggio; le voci di alloggio già salvate (una sola, senza parte) continuano a funzionare come prima; (c) firestore.rules: il campo "part" delle voci dell'itinerario accetta anche 'checkIn' e 'checkOut' (impatto: solo due valori in più per quel campo, nessun permesso o altro campo cambia); test delle regole itinerary.test.mjs (+1, 8 verdi); test dell'app: nuovo trip_itinerary_stay_parts_test; in trip_itinerary_dates_test "tutte le parti" (TripItineraryPart.values) scritto come le tre parti del trasporto, stesso controllo.
Prova: Itinerario > + > Alloggio > un alloggio con date: nascono "Check-in ..." e "Check-out ..." nei due giorni; cambia le date dell'alloggio: le voci si spostano; togli una delle due: chiede conferma e spariscono entrambe; vista Mappa: un pin.

#### 3) "Nuovo" in tutte le sezioni dell'Itinerario (1.106.0, OK dell'utente sulla bucket list)
Valutazione (regola 1): (a) nel "+" dell'Itinerario "Nuovo" c'era per alloggi, trasporti, prenotazioni, ristoranti e luoghi salvati; mancava solo nella bucket list (il suo editor sta dentro la pagina, modulo approvato); note, checklist e shopping non sono sezioni dell'Itinerario (shopping arriva con il punto 5); (b) bucket list: aggancio minimo per aprire il suo editor da fuori: parametro newForItinerary (?new=itinerary), un campo con l'ultima attività creata, una riga nel salvataggio, un file part nuovo (bucket_itinerary_new_part.dart) che apre lo stesso editor, poi aggiunge l'attività all'itinerario (giorno predefinito, in fondo) e torna all'Itinerario; nessun campo, dato, regola o comportamento cambiato; (c) test della bucket list 80 prima e 80 dopo; caso corretto: trip_itinerary_new_test verificava che per la bucket list "Nuovo" mancasse, ora che ci sia.
Scelta mia: dopo il salvataggio si torna sempre all'Itinerario (anche se si chiude senza salvare).
Prova: Itinerario > + > Bucket list > Nuovo: si apre l'editor della bucket list; salva: torni all'Itinerario con l'attività aggiunta in fondo al giorno.

#### 4) Giorno predefinito (1.106.1)
Valutazione (regola 1): (a) il "+" e "Aggiungi all'itinerario" usavano oggi (se dentro il viaggio) o il primo giorno, ignorando il giorno scelto nella striscia; (b) nuovo models/trip_itinerary_day_memory.dart: per viaggio, durante la sessione, il giorno scelto nella vista "Giorno per giorno" e l'ultimo giorno usato (voce aggiunta o modificata, anche nella linea del tempo); usato come giorno di partenza dal "+" (se un filtro di giorno non lo fissa già), dalla finestra del giorno e da "Aggiungi all'itinerario" delle card; la vista "Giorno per giorno" riapre su quel giorno; la voce va sempre in fondo al giorno (come prima); (c) solo Itinerario; nessun dato o regola. Test trip_itinerary_day_memory_test (3).
Prova: Itinerario > Giorno per giorno > scegli il 19 ago > +: la voce va il 19 ago in fondo; da una card "Aggiungi all'itinerario": la finestra parte dal 19 ago.
Nota del rilascio 1.106.1: un test delle novità (amaterasu_changelog_test) è fallito perché il file assets/changelog/changelog.json ha superato i 50 KB: oltre questa misura Flutter legge il file in un altro processo e nel test serve un'attesa reale (tester.runAsync), come già nel test accanto. Solo il test è cambiato; l'app legge il file come prima.

#### 5) "Aggiungi all'itinerario" ovunque (1.107.0, OK dell'utente sulla bucket list)
Elenco prima: c'era su trasporti, prenotazioni, ristoranti, luoghi salvati (azioni rapide) e bucket list (icona sulla card); mancava su alloggi, shopping e in tutte le finestre "Info"; nessuna card diceva "Già nell'itinerario". Note e checklist: escluse (non hanno data né luogo nei loro dati; aggiungerli cambierebbe campi e regole).
Valutazione (regola 1): (a) ogni pagina passava una sua funzione onItinerary; (b) pulsante comune itinerary/presentation/trip_itinerary_add_button.dart: icona "Aggiungi all'itinerario" o, se l'elemento c'è già, "Già nell'itinerario" (verde; un tocco apre l'Itinerario); le voci si leggono con un solo ascolto per pagina (chiuso uscendo); TripSectionList riceve la sezione (itinerarySection) e, per lo shopping, quando vale (itineraryIf: con "dove"); stesso pulsante con testo nella finestra Info (showTripSectionInfo con actions); alloggi (azioni rapide e Info) e bucket list (stessa chiave bucket-add-itinerary-<id>, stesso colore, e Info) usano lo stesso pulsante; dopo il clic la stessa finestra di prima con il giorno predefinito (punto 4), alloggi e trasporti prendono le loro date (punto 2); shopping è una sezione dell'Itinerario (catalogo con il "dove" come luogo, niente pin perché non ha posizione; "+" con Cerca e Nuovo con il suo editor); (c) firestore.rules: refSection e actualSection delle voci accettano anche 'shopping' (impatto: solo un valore in più; note e altre sezioni restano rifiutate); test delle regole itinerary.test.mjs 9 verdi; bucket list 80 test prima e dopo; nuovi test del pulsante e dello shopping; azioni rapide degli alloggi su due righe solo se non entrano (telefono stretto).
Prova: su ogni sezione (alloggi, trasporti, prenotazioni, ristoranti, luoghi, bucket list, shopping con "dove") l'icona di aggiunta, anche dentro "Info"; aggiungi: l'icona diventa verde "Già nell'itinerario"; Itinerario > + > Shopping > Cerca / Nuovo.

### Giro 8 - Budget 2 (OK dell'utente 01/12)
#### Punti 8 e 7 (1.108.0)
Valutazione (regola 1): (a) l'andamento per giorno esisteva fino a 45 giorni (B8.5), poi per mese; il costo previsto è già in alloggi, trasporti, prenotazioni e ristoranti; la spesa collegata ha il suo totale; i tassi sono quelli del budget (budgetCategoryQuotes); (b) punto 8: BudgetTrend.from(daily: true) e un pulsante "Per giorno / Per mese" nel cruscotto solo quando il viaggio supera i 45 giorni; punto 7: riquadro "Previsto e speso" nelle Statistiche (tools/stats/trip_stats_planned.dart e _block.dart): per sezione previsto (cambio del giorno, una richiesta per valuta), speso (totale delle spese collegate con i tassi del budget, nella valuta del budget), differenza; elementi annullati esclusi; "parziale" se manca un tasso; la lettura delle spese delle Statistiche aggiunge il totale per spesa (spentById) e legge anche le prenotazioni (facoltative: se non si leggono il resto si vede); (c) budget approvato: solo lettura e una vista in più, nessun calcolo dei soldi cambiato; test del budget 289 prima e dopo; nuovo trip_stats_planned_test (3).
Scelta mia: il previsto si converte con il cambio del giorno (non ha una data di spesa); le spese personali collegate non entrano (le Statistiche leggono le condivise, come prima).
Prova: Statistiche: "Previsto e speso" con un alloggio con costo previsto e spesa collegata; Spese > cruscotto di un viaggio di più di 45 giorni: "Per giorno".

#### Punti 1-3: budget previsto per categoria e avviso (1.109.0)
Valutazione (regola 1): (a) esistevano il budget personale totale (B7.1, documento personalBudget, approvato) e i totali per categoria del cruscotto (BudgetCategoryTotals, nella valuta mostrata); (b) nuovo modello models/budget_plan.dart (valuta + importo per categoria) con due documenti separati per non toccare il budget personale approvato: trips/{tripId}/budgetPlans/group (di gruppo) e budgetPrivateOwners/{uid}/settings/personalPlan (personale); riquadro presentation/budget_plan_block.dart nel cruscotto sotto le categorie: "Speso X su Y" per categoria con barra, avviso nella pagina "N categorie oltre il previsto" e "Oltre il previsto di ..." (punto 3, nessuna notifica), "parziale" se mancano tassi (stesse esclusioni del cruscotto); "Imposta" (presentation/budget_plan_dialog.dart, stesso inserimento importi) solo per l'organizzatore nella vista di gruppo, per tutti nella vista personale; il previsto si salva nella valuta del viaggio e si converte con il cambio del giorno; BudgetCategoryPicker espone solo l'elenco delle categorie predefinite (sola lettura); (c) firestore.rules (impatto): nuova raccolta budgetPlans: leggono i membri, scrive solo l'organizzatore e solo il documento 'group' (campi currency, categories fino a 40, updatedAt, updatedByUid = chi scrive); nuovo documento personale 'personalPlan' leggibile e scrivibile solo dal suo autore; nessun permesso esistente cambia; nessun saldo o calcolo dei soldi cambia (solo confronto). Test: budget 289 prima, 292 dopo (+3 nuovi, nessun test esistente cambiato); regole: budget-plans.test.mjs 3 verdi, B7.1 invariato e verde.
Scelte mie: scrittura diretta con le regole (controllo dell'organizzatore nelle regole) invece di una nuova funzione sul server: non è un calcolo dei soldi; previsto nella valuta del viaggio.
Prova: da organizzatore Spese > cruscotto (Condivise) > Budget del gruppo per categoria > Imposta: Cibo 100; con spese di cibo oltre 100: avviso rosso; da un altro viaggiatore: vede il riquadro senza "Imposta"; vista Personali: "Il mio budget per categoria" impostabile da ognuno.

#### Punto 4: percentuali e parti (1.110.0)
Valutazione (regola 1): (a) le quote personalizzate esistevano solo come importi per persona (controllate dall'app e dal server); EqualSplitCalculator ha la regola dei centesimi (ai primi in ordine stabile); (b) nuovo calculations/weighted_split_calculator.dart: parti o percentuali (due decimali, devono fare 100 %) diventano importi PRIMA dell'invio con la stessa regola dei centesimi (con pesi uguali dà esattamente la divisione in parti uguali); nel dialogo "Personalizzate" ha la scelta Importi / Percentuali / Parti (part budget_create_dialog_weights.dart), stessi campi; anteprima e salvataggio usano la stessa funzione; il server riceve importi come prima (nessun cambio a Cloud Functions); (c) budget approvato: solo un modo di inserimento nuovo, nessun calcolo esistente cambiato. Test del budget 292 prima, 298 dopo (+5 casi dispari del calcolo: 100 EUR in 3 parti, 2:1, 33,33/33,33/33,34 %, importi dispari, pesi non validi; +1 nel dialogo: 2/1/1 parti di 100 EUR = 50/25/25); parità app/server 16 prima e 16 dopo.
Giro 8 completato (punti 1-5, 7, 8; 6 e 9 rinviati come deciso). Prossimo: Giro 9, audit completo.
Prova: Crea spesa con tutti > Importo totale 100 > Personalizzate > Parti: 2, 1, 1: anteprima 50/25/25; Percentuali 33,33 / 33,33 / 33,34: somma 100; percentuali che non fanno 100: messaggio.

### Giro 9 - Audit completo (01/12, sulla 1.110.0)
Report in docs/audit/AUDIT-FINALE.md: funzioni complete; uniformità UI quasi (143 colori scritti a mano in 43 file, 7 date fuori da Aspetto, 8 testi _t); sicurezza quasi (regole con test, nessun segreto; App Check non imposto sulle funzioni, CSP assente); manutenibilità da migliorare (73 file sopra 200 righe, 34 TODO(audit)); costi a posto; conformità: 8 lacune aperte su 10. Il "Questionario Amaterasu" (187 domande) e release-2-0-0.md non sono stati ricevuti: audit fatto sulle cinque porte di qualità del prompt. Versione ferma a 1.110.0: la 2.0.0 solo con l'ok dell'utente.

### Quote nella valuta di visualizzazione (1.110.1, richiesta dell'utente 01/12)
Causa: nel dettaglio spesa il totale passava da BudgetDisplayAmount (valuta mostrata, tasso della spesa), mentre "Come si divide la spesa" e "Chi ha pagato il fornitore" stampavano gli importi originali (es. 303,41 EUR in testa e quote in JPY).
Valutazione (regola 1): (a) esistevano budgetDisplayQuote (stesso tasso del totale) e la regola dei centesimi di EqualSplitCalculator; (b) nuovo calculations/budget_converted_split.dart: ogni quota convertita con lo stesso tasso, la somma torna al totale convertito, la differenza sulla prima quota (nell'ordine mostrato); dettaglio spesa (part _shown) con l'importo convertito e "Originale: ..." in piccolo; senza tasso restano gli originali; storico della spesa e metodi dichiarati: importi nella valuta della spesa con l'etichetta "Originale". Controllati: elenco spese (BudgetDisplayAmount con originale), saldi e debiti (BudgetDisplayAmount per riga), Statistiche, Home e budget per categoria (tutto nella valuta del budget): nessun importo in un'altra valuta senza etichetta; (c) solo visualizzazione: server, saldi e debiti restano nella valuta originale. Test del budget 298 prima, 301 dopo (+3 nuovi, nessun test esistente cambiato); parità app/server 16 e 16.
Prova: apri "The Bridge Hotel Shinsaibashi" (52925 JPY, 4 persone, Aspetto EUR) > Come si divide la spesa: quattro quote in EUR con "Originale: ... JPY", la somma è il totale in testa.

### Decisioni dell'audit (01/12/2026)
#### 1) Checklist senza assegnatario (1.111.0)
Decisione dell'utente: nascondere dall'interfaccia l'assegnatario e il filtro per persona senza cancellare dati; le checklist personali restano.
Valutazione (regola 1): (a) l'assegnatario compariva nella riga della voce, nel pannello della voce, nel filtro per persona, in stampa e CSV; (b) tolti dall'interfaccia: filtro solo per stato, nessun nome accanto alle voci, nessuna scelta nel pannello; stampa e CSV senza nomi (colonna vuota); il campo assigneeUid resta nel modello, nelle regole e nei dati, e salvando una voce il valore già salvato resta uguale; (c) nessun dato o regola cambiato. Test: caso corretto in trip_checklists_page_test (il nome "Bruno" non si vede più); nuovo test "nessun assegnatario, dati mantenuti".
Prova: apri una checklist: nessun nome accanto alle voci, Filtri solo con lo stato, il pannello della voce senza "Assegnatario".

#### 2) Mappa: linee tra le tappe come "ordine del giorno" (1.112.0)
Decisione dell'utente: tenere le linee tra le tappe con i numeri e scrivere in legenda "ordine del giorno, non percorso".
Valutazione (regola 1): (a) le linee tratteggiate (polylines) e i numeri sui pin esistevano già; la legenda (trip_map_legend.dart) mostrava solo i tipi di pin; (b) la legenda, quando ci sono linee, aggiunge in testa "Linea tratteggiata e numeri: ordine del giorno, non percorso" con la spiegazione (la strada vera si apre su Google Maps); stessa legenda per Mappa e vista Mappa dell'Itinerario; (c) nessun dato cambiato. Test: legenda con e senza linee (trip_map_kind_test).
Prova: Mappa con un giorno pianificato > Legenda: la prima riga spiega la linea tratteggiata.

#### 3a) Pulizia dei dati alla cancellazione dell'account (1.113.0)
Decisione dell'utente: collegare la funzione del server che esiste già, con test.
Valutazione (regola 1): (a) esistevano in functions/src/account-deletion l'orchestratore (cleanupAccountTripMemberships: si ferma se l'utente possiede un viaggio, ricontrolla alla fine) e l'adattatore Firestore (uscita dai membri in transazione), non collegati; l'app bloccava la cancellazione se l'utente era in un qualsiasi viaggio; (b) nuova funzione cleanupAccountTripData (cleanup-account-trip-data.ts, solo utente verificato): per ogni viaggio in cui l'utente è viaggiatore elimina le sue note (condivise e private), le sue checklist personali e il suo budget privato (budgetPrivateOwners/{uid}), poi lo toglie dai membri con l'adattatore esistente; le spese condivise restano con i nomi registrati (B8.6); chi possiede un viaggio è fermato prima di qualsiasi eliminazione; l'app la chiama prima di eliminare profilo e account e ricontrolla che non resti in nessun viaggio; testi del dialogo e del blocco aggiornati; (c) Impostazioni (modulo approvato): cambia solo il passo dei viaggi della cancellazione account, su richiesta; nessuna regola cambiata (la funzione usa i permessi del server). Test: nuovo account-deletion-trip-data.emulator.cjs (2 casi) aggiunto a check_all; caso corretto: account_deletion_blocked_message_test (testo nuovo del blocco).
Prova: con un account di prova viaggiatore (non organizzatore) che ha note, una checklist personale e una spesa personale: Impostazioni > Account > Elimina account: l'account è eliminato; dall'organizzatore il viaggio non ha più il membro né le sue note, le spese condivise restano; con un account organizzatore compare il messaggio di blocco.

#### 3b) Esportazione dei propri dati e backup (1.114.0)
Decisione dell'utente: un solo file, nel browser, senza server.
Valutazione (regola 1): (a) la pagina Privacy > Esportazione dei dati diceva che la funzione non c'era; esistevano il download di file nel browser (amaterasuDownloadText) e le letture delle sezioni; (b) nuovo settings/data/services/personal_data_export.dart: un file JSON (formato 1) con profilo, segnalazioni e, per ogni viaggio di cui si fa parte, il viaggio e i dati che l'utente può già leggere: sezioni, note e checklist condivise più le proprie private, spese condivise in cui partecipa, le proprie spese private, il proprio budget e budget per categoria, il budget di gruppo; date in testo ISO; una parte non leggibile è lasciata fuori senza fermare il resto; letto una volta al tocco; la pagina ha il pulsante "Scarica i miei dati" (file amaterasu-dati-AAAA-MM-GG.json); (c) Impostazioni (modulo approvato): cambia solo la pagina dell'esportazione, su richiesta; nessun dato o regola cambiati (le letture rispettano le regole esistenti). CONFORMITA-LACUNE punto 2 risolto (da citare nell'informativa). Test: personal_data_export_test (dati propri e privati solo propri, file JSON valido, pulsante).
Scelta mia: niente ripristino dal file (non richiesto); il file è la copia di sicurezza leggibile.
Prova: Impostazioni > Privacy > Esportazione dei dati > Scarica i miei dati: si scarica un file .json; aprilo: profilo e viaggi con le loro sezioni.

#### 3c) Mappa dei ricordi (1.115.0)
Valutazione (regola 1): (a) i ricordi non avevano un luogo; esistevano il campo luogo comune (TripSectionPlaceField con la ricerca Google già usata dalle sezioni) e la mappa dell'app (TripMapView con pin raggruppati e linee del giorno); (b) campo facoltativo "Luogo" nelle pagine di diario (stessi campi place* delle sezioni, solo diario), "Mappa dei ricordi" nella pagina Ricordi (widgets/trip_memories_map.dart: un pin per ogni pagina con posizione, in ordine di giorno, stessa mappa e legenda); la Mappa del viaggio non cambia; nessuna chiamata Google in più oltre alla ricerca quando si sceglie il luogo; (c) firestore.rules (impatto): i ricordi accettano i campi facoltativi placeName, placeAddress, placePlaceId, placeLatitude, placeLongitude con gli stessi controlli delle sezioni (sectionPlace); nessun permesso cambia. Test: trip_memories_map_test (luogo salvato e riletto, pin solo con posizione in ordine di giorno); regole memories.test.mjs +1 (7 verdi).
Scelta mia: la mappa dei ricordi è una pagina dei Ricordi, non un filtro della Mappa del viaggio (resta semplice e non legge altre sezioni).
Prova: Ricordi > nuova pagina di diario > Luogo: cerca "Nara Park"; salva; nella pagina compare "Mappa dei ricordi" con il pin.

#### 4) Pulsante Discord nascosto (1.115.1)
Decisione dell'utente: nascondere il pulsante Discord finché non è attivo.
Valutazione (regola 1): (a) il pulsante compariva nell'accesso (disattivato) e nella registrazione (attivo ma senza azione); (b) costante amaterasuDiscordEnabled = false nel file del pulsante: accesso e registrazione lo mostrano solo quando sarà vera; il pulsante resta nel progetto per quando l'accesso con Discord sarà fatto; (c) accesso e registrazione: solo il pulsante, nessun altro cambio. Test: amaterasu_discord_hidden_test.
Prova: pagine di accesso e di registrazione: solo il pulsante Google.
Tutte le decisioni dell'audit del 01/12 sono state applicate (1.111.0-1.115.1).

### Sicurezza (02/12/2026)
#### 1) App Check sulle Cloud Functions, sola verifica (1.116.0)
Valutazione (regola 1): (a) l'app manda già il gettone App Check (reCAPTCHA Enterprise sul web, lib/core/security/firebase_app_check_bootstrap.dart); le funzioni non lo controllavano (enforceAppCheck: 0); (b) nuovo functions/src/shared/app-check-monitor.ts (noteAppCheck): una chiamata senza gettone valido scrive nei log "appcheck-missing" (nome della funzione, utente collegato sì/no) e prosegue; chiamato da requireVerifiedUid (16 file) e all'inizio delle altre 15 funzioni chiamabili; tutte le 34 funzioni chiamabili ripubblicate; (c) nessun blocco, nessun dato o regola; test app-check-monitor.test.cjs in check_all.
Come controllare i log: Google Cloud Console > Logging > Esplora log, progetto amaterasutrip, query: jsonPayload.message="appcheck-missing" (ultimi 7 giorni); oppure da terminale: firebase functions:log --project amaterasutrip | grep appcheck-missing. Zero righe dopo qualche giorno di uso normale (login, creazione viaggio, spese, Meteo, Drive) = si può attivare il blocco.
Attivazione vera (DOPO l'ok dell'utente): enforceAppCheck: true sulle funzioni chiamabili, un rilascio a parte.

Nota App Check (08/12): nei log dal 02/12 tutte le chiamate risultano "app":"MISSING". Causa: sul web App Check si attiva solo se la build riceve AMATERASU_RECAPTCHA_SITE_KEY, che non è in .env.local.json; quindi l'app non manda il gettone. Il blocco NON va attivato finché la chiave non è aggiunta, il sito ripubblicato e i log non mostrano più "appcheck-missing".

#### 2) Intestazioni di sicurezza e CSP in sola osservazione (1.117.0)
Valutazione (regola 1): (a) l'hosting aveva solo Cache-Control; (b) attive subito X-Content-Type-Options: nosniff e Referrer-Policy: strict-origin-when-cross-origin (non bloccano nulla); CSP in Content-Security-Policy-Report-Only con frame-ancestors 'none' (in Report-Only il browser lo ignora: vale quando la CSP sarà attiva) e report-uri /csp-report; nuova funzione cspReport (functions/src/security/csp-report.ts, europe-west1, al massimo 2 istanze, 128 MiB) che scrive "csp-violation" nei log con risorsa bloccata, direttiva e pagina, senza salvare nulla; domini ammessi: Flutter/CanvasKit (www.gstatic.com, wasm-unsafe-eval), Firebase (*.googleapis.com, *.cloudfunctions.net, *.run.app, *.firebaseapp.com), Google Maps (maps.googleapis.com, immagini https), reCAPTCHA (www.google.com, www.recaptcha.net), accesso Google e Drive (accounts.google.com, apis.google.com, drive.google.com, docs.google.com), font (fonts.googleapis.com, fonts.gstatic.com), cambi e fusi (api.frankfurter.dev, geocoding-api.open-meteo.com); script in linea ammessi ('unsafe-inline') perché index.html ne ha due; (c) nessun dato o regola.
Come leggere le violazioni: firebase functions:log --project amaterasutrip | grep csp-violation, oppure Cloud Logging con jsonPayload.message="csp-violation". Attivazione (Content-Security-Policy al posto di -Report-Only) in un rilascio a parte, dopo zero violazioni.

#### 3) Informativa privacy su Firebase Hosting (1.118.0)
Valutazione (regola 1): (a) l'informativa era su GitHub Pages (docs/privacy.html, repository pubblico); non nominava un titolare né un contatto; diceva che l'esportazione non c'era; dopo la cancellazione dell'account le spese condivise mostravano ancora il nome registrato (participantNames, B8.6); (b) nuova hosting/privacy/index.html servita da Firebase Hosting allo stesso dominio dell'app (https://amaterasutrip.web.app/privacy/), stesso testo con: titolare del trattamento "Amaterasu Trip" e contatto atlaslanternproject@gmail.com (lo stesso indirizzo di Impostazioni > Assistenza); cancellazione: cosa si elimina e cosa resta (spese condivise con "Ex viaggiatore", Audit Trail con "Utente eliminato", elementi condivisi del viaggio; organizzatore: prima elimina i suoi viaggi; Drive non toccato); esportazione: cosa contiene e cosa no; docs/privacy.html (GitHub Pages) ora rimanda alla nuova pagina; link aggiornati: Impostazioni > Privacy (costante amaterasuPrivacyPolicyUrl), registrazione (nuovo link "Informativa privacy"), pagine statiche di cancellazione (piè di pagina it/en); la funzione cleanupAccountTripData toglie anche il nome dell'utente da participantNames delle spese condivise (gli importi non cambiano), quindi l'app mostra "Ex viaggiatore" (stesso testo di B8.6); (c) Impostazioni e registrazione: solo il link; budget: solo il nome registrato tolto alla cancellazione dell'account, nessun calcolo. Test: emulatore della cancellazione esteso (nome tolto); pagina controllata (script valido).
Da fare nella console Google (utente): schermata di consenso OAuth > Link all'informativa sulla privacy: https://amaterasutrip.web.app/privacy/; dominio autorizzato amaterasutrip.web.app (se non c'è già).

### Correzioni del 08/12
#### 1) Prontezza: andata e ritorno (1.118.1)
Regola precedente: andata = un trasporto che parte il giorno prima o il primo giorno; ritorno = uno che parte l'ultimo giorno o il giorno dopo. Un ritorno la sera del penultimo giorno, o importato con un giorno diverso, non contava.
Regola nuova (phases/trip_home_before_data.dart): momento di partenza = data + ora (mezzogiorno senza ora); metà viaggio = metà tra l'inizio del primo giorno e la fine dell'ultimo; si considerano i trasporti attivi da 3 giorni prima dell'inizio a 3 giorni dopo la fine; andata = il primo che parte prima di metà viaggio e non dalla destinazione; ritorno = l'ultimo che parte dopo metà viaggio, oppure uno che parte dalla destinazione (città di partenza o nome del luogo che contiene il nome della destinazione); mai lo stesso trasporto per entrambi. Il riquadro mostra "Trasporto di ritorno: Osaka → Venezia · 18 apr" e il tocco apre quel trasporto evidenziato (tripSectionGoTo, nuovo aiuto comune). Test: trip_home_ready_legs_test (4 casi); test esistenti invariati.
Prova: un viaggio futuro con un volo di ritorno la sera del penultimo giorno: "Trasporto di ritorno" con ✔ e il nome del volo; toccalo: si apre Trasporti con il volo evidenziato.

#### 2) "Vai a..." con evidenziazione ovunque (1.119.0)
Dove non funzionava: Cerca escludeva di proposito alloggi e bucket list ("moduli approvati"), anche se gli alloggi avevano già l'evidenziazione; la bucket list da Cerca si apriva senza ?focus=; "Vai al trasporto / all'hotel ..." dal dettaglio di una spesa apriva la pagina senza indicare l'elemento; l'elenco "senza posizione" della Mappa idem. Funzionavano: Mappa e Itinerario (finestra Info, "Portami alla selezione"), elenchi delle sezioni nuove, scadenze e prontezza della Home (dalla 1.118.1).
Soluzione: un solo aiuto comune tripSectionGoTo (trip_section_focus.dart: segna l'elemento e apre la pagina; l'elenco lo raggiunge scorrendo e lo evidenzia per qualche secondo, o dice che un filtro lo nasconde); usato da Cerca, Mappa (Info e senza posizione), Itinerario (Info), dettaglio spesa e Home; la bucket list riceve ?focus= dal percorso comune. Restano senza evidenziazione: le spese del budget (l'elenco delle spese è nel modulo approvato del budget; proposta a parte) e la checklist (si apre la lista stessa). Test: casi corretti in trip_search_test (alloggi e bucket list ora evidenziati); nuovo trip_section_goto_test.
Prova: Cerca > un alloggio: si apre Hotel e alloggi con l'alloggio evidenziato; Cerca > un'attività della bucket list: idem; Mappa > Info > "Portami alla selezione" su un ristorante; dettaglio di una spesa creata da un trasporto > "Vai al trasporto".
