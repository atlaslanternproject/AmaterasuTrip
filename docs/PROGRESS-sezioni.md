# Avanzamento delle sezioni (ultimi passi)

Qui stanno solo gli ultimi passi, le valutazioni della regola 1 e il
prossimo passo. La cronologia vecchia (tappe 0-10, prompt v2, extra,
giri 1-6) è in docs/archivio/PROGRESS-sezioni-fino-al-2026-12-01.md.

## Prossimo
Fase 1 di docs/v2.0.0/LANCIO.md (fondamenta invisibili): passi del prompt
del 10/12/2026 (App Check, documenti, test guardiani, cache del sito,
avviso di nuova versione, moduli comuni, mascotte Hikari dietro un
interruttore spento).

## Correzione urgente mappa = 2.1.9 (fix/2-1-9, 2.1.9+258)
Esiste già? Sì: si corregge la causa comune (confini del mondo in trip_map_zoom.dart,
simmetrici -179.99..179.99) e i segnaposto in un solo modulo (tripItineraryPins:
per giorno, uno per alloggio in "Tutti"); TripItineraryDayMapBox per il giorno vuoto.
Test: map/trip_map_world_bounds, itinerary/trip_itinerary_pins; collaudo_mappa.sh.

## Giro 20 (E) = 2.1.8, punti minori di VERIFICA-168 (fix/2-1-8, 2.1.8+257)
Esiste già? Sì: cause comuni (AmaterasuPageFrame, AmaterasuDates.keepTogether,
TripSectionList con shortCards, AmaterasuInfoActions con fold, AmaterasuChoiceTile
per Al volo e Aggiungi voce, tripSectionTitleColor). Flag amaterasuPuntiMinoriEnabled.
Test: giro20/minor_points, minor_points_more, transport_short, restaurant_short.

## Giro 20 (A-D) = 2.1.7, collaudo dal vivo (fix/2-1-7, 2.1.7+256)
Esiste già? Sì: si correggono le cause comuni (AmaterasuStepper con missingOf,
AmaterasuUnsavedGuard, AmaterasuActionRow, TripCanBuilder per la sola lettura,
amaterasuZoneGrouper, amaterasuCountryZone). Solo sito, dietro le flag giro 20.
Test: giro20/ (forms_say_what_is_missing, forms_more, data_and_texts, ...).

## Giro 19 = 2.1.6, i file partono al salvataggio (fix/2-1-6, 2.1.6+255)
Esiste già? Sì: si riusa TripDriveUploadButton (con i file in attesa), un invio unico
(tripDriveSend), un flusso unico di salvataggio e una sola funzione di rinomina
(tripDriveRenameFiles) per Spese, Ricordi, Prenotazioni e Trasporti. Solo sito.
Test: drive_on_save, drive_expense_on_save, drive_rename (Drive finto, 360/390/1280).

## Giro 16 = 2.1.5, rifiniture (fix/2-1-5, 2.1.5+254)
Esiste già? Sì: si riusano TripMapFallbackCenter e TripMapEmpty in ogni mappa
senza luoghi, AmaterasuFitRow + AmaterasuFilterBar come la Bucket list, una
cornice unica dei Nuovo (AmaterasuNewDialog), TripSectionListRow per tutti.
Nuovi: trip_map_zoom (zoom minimo), sfondo scuro della mappa in web/index.html.
Test: giro16_map, giro16_itinerary_row, giro16_expense_edit, giro16_finish.

## Giro 15 = 2.1.4, un solo invito (fix/2-1-4, 2.1.4+253)
Esiste già? Sì: resta solo l'invito leggibile (createReadableLink) e un
componente unico TripInviteActions (Copia, Condividi, Rigenera, Revoca) in
widgets/invite/ sostituisce le tre copie. Tocca Viaggiatori, Privacy,
Inviti e link, Viaggio creato, Altro, acceptTripInvite (unica function).
Test: one_invite_test, readable_links_test, old-invite-request.emulator.

## Giri 17 e 18 = correzione 2.1.3 (fix/2-1-3, 2.1.3+252)
Esiste già? Sì: si toglie ensureSemantics (main.dart) e si riusa una costante
unica AmaterasuSpacing.cardGap (12) negli elenchi comuni; la sezione della
cartella si sposta (non si copia) da Gestione viaggio a una pagina sua.
Tocca main.dart, gli elenchi comuni, settings/drive/, router, testi. Test:
no_ensure_semantics_test, card_gap_test, trip_drive_folder_test.

## Giro 14 = correzione 2.1.2 (fix/2-1-2, 2.1.2+251)
Esiste già? Quasi tutto: si riusano i componenti comuni invece delle copie
(AmaterasuStepper per "Nuova idea", AmaterasuPageHeader nelle pagine delle
impostazioni, AmaterasuFilterBar nell'Itinerario, TripSectionEmpty come
unico stato vuoto anche in Alloggi e Mappa, AmaterasuActionGrid per i
pulsanti dei link, TripSectionListRow nella pagina /vedi/, TripNotFoundView
per gli indirizzi sbagliati). Nuovi: temi di switch/checkbox/radio in
core/theme, font con l'impronta nel nome (tool/fingerprint_fonts.cjs) e il
controllo nel collaudo. Niente functions né regole: la categoria Ristorante
della bucket list le richiederebbe (vedi docs/v2.0.0/GIRO14-FATTO.md).

## Correzione 2.1.1 (fix/link-leggibili, 2.1.1+250)
Esiste già? Il vecchio hosting/invite/ porta già alla versione con #: per
/vedi/ e /invito/ uno script piccolo in web/ (amaterasu_pretty_links.js)
fa lo stesso prima che l'app parta; il sistema di indirizzi resta con #.
Riverpod 3 riprovava ogni provider fallito 10 volte: una regola unica
(core/providers/amaterasu_retry.dart) nel ProviderScope riprova solo per
la rete, max 3. getTripView non cambia: aprire un link giusto dopo il
blocco direbbe a chi tira a indovinare quali link esistono. Tolto il
service worker deprecato di Flutter (web/flutter_bootstrap.js), che si
scavalcava con amaterasu_sw.js. Nuovi: tool/build_rilascio.sh, collaudo con
tipi dei file e link. Test: trip_view_once_test, invito_return_test,
test/web/pretty_links.test.cjs.

## Giro 12 = 2.1.0 completata e pubblicata (prompt in docs/v2.0.0/PROMPT-GIRO12.md)

### C - Privacy dei link (v21/privacy-link, 2.1.0+248)
Esiste già? L'informativa pubblica (hosting/privacy, it/en) sì, senza link
leggibili, contatore e Drive; nell'app la Privacy apre quella pagina.
Aggiunte le sezioni 7.3-7.5 (stessi testi in app, voce "Link, tentativi e
file su Drive", un test controlla che siano identici) e la data 24/12/2026.
Il contatore linkAttempts ora ha expiresAt (24 ore dopo l'ultimo tentativo)
e una regola TTL in firestore.indexes.json (fieldOverrides): si pubblica
con firestore:indexes. Test: roles-and-links.emulator.cjs (solo impronta,
scade in 24 ore), privacy_links_card_test.

### B - Drive per tutti (v21/drive-per-tutti, 2.1.0+247)
Esiste già? "Aggiungi un file" (H) solo per l'Organizzatore, con
sottocartelle cercate per nome. Con drive.file chi non ha creato la cartella
non la vede: cercare per nome creerebbe doppioni. Quindi: l'Organizzatore
con "Condividi la cartella" prepara Spese/Ricordi/Prenotazioni e ne salva
gli id dal server (saveTripDriveFolders, cloudArchive.subfolderIds; cambiando
cartella spariscono); gli altri in "Può modificare" scelgono quelle cartelle
una volta nel Picker (stesso id controllato) e non creano mai cartelle;
Ricordi senza sottocartella del giorno (il nome del file ha la data).
"Collega la cartella" (H4) per la cartella solo-link. CSP già sufficiente.
Test: trip-drive-folders (node + emulatore), drive_shared_logic_test,
drive_per_tutti_test. NON provato con due account Google veri.

### A - Ricevuta in Modifica spesa (v21/ricevuta-in-modifica, 2.1.0+246)
Esiste già? Il campo link della spesa e "Aggiungi un file" (Nuova spesa)
sì; nessun modo di cambiarlo dopo. Nuova function piccola
setBudgetExpenseReceipt (solo tripId, expenseId, link https; chi ha creato
la spesa o l'Organizzatore, mai Solo lettura), che scrive solo "link" e
una voce in receiptLog: lo Storico (Audit Trail > Spese) la mostra.
Nessuna regola cambiata (le sottoraccolte delle spese le scrive solo il
server). In app: riquadro "Ricevuta" in "Modifiche e approvazioni"
(BudgetExpenseReceipt, stesso campo e stesso TripDriveUploadButton di
Nuova spesa, più Apri e Togli). Test: budget-expense-receipt.test.cjs,
budget-expense-receipt.emulator.cjs, budget_expense_receipt_test.

## Giro 11, Parte 2 = 2.1.0 (dietro amaterasu_flags_210.dart, spenti)

### M - Ricontrollo tavole (v21/ricontrollo-tavole, 2.1.0+245)
Esiste già? Il passo a passi (AmaterasuStepper) e i titoli dei blocchi
c'erano: aggiunta solo una tabella blocco -> domanda in un file nuovo
(trip_section_step_questions.dart), dietro amaterasuTavole210Enabled.
Indietro/Avanti in OverflowBar (uguali se c'è spazio). "Cosa si vede"
nel link di sola lettura. Test: trip_section_step_questions_test,
readable_links_test.

### L - Piccoli (v21/piccoli, 2.1.0+244)
Esiste già? Molti punti di VERIFICA-168 risultavano già fatti (parte 1,
giro 8, K): segnati nel file. Nuovo dietro amaterasuPiccoli210Enabled:
saluto dopo mezzanotte, "Alloggi" in Cerca/PDF/note, "Aggiungi idea",
testi di Checklist vuota, Shopping e aeroporto, niente card dei conti con
un solo viaggiatore. Test: piccoli_210_test e i 3 test con i testi vecchi.

### K - Cose saltate (v21/cose-saltate, 2.1.0+243)
Esiste già? Info paese già divisa in Prima di partire / Sul posto / Aiuto;
note automatiche (taxi, emergenze) già fatte. Nuovo dietro
amaterasuCoseSaltateEnabled: voce Cartella Drive, Bucket/Checklist/Note
nel PDF (solo condivise), frase del taxi e frasi utili in giapponese.
Test: cose_saltate_test, trip_pdf_parts_test.

### J - Link leggibili (v21/link-leggibili, 2.1.0+242)
Esiste già? Invito con codice lungo (/invite/, resta com'è). Nuovo:
functions in functions/src/trip-links (non pubblicate), pagine /invito,
/vedi e "Link leggibili" dietro amaterasuLinkLeggibiliEnabled.
Test: roles-and-links.emulator.cjs, link-helpers.test.cjs,
readable-links.test.mjs (regole), readable_links_test (390 px, 200%).

### I - Collegamenti (v21/collegamenti, 2.1.0+241)
Esiste già? Sì, tutto (1.124.0-1.125.0) dietro amaterasuSectionLinksEnabled;
regole nel tag v2.0.0 pubblicato. Ora = amaterasu210 (solo anteprima).
Nuovo: "Trasforma" e "Aggiungi a Shopping" nascosti a Solo lettura.
Test: collegamenti_210_test (390 px al 100% e 200%, Solo lettura).

### H - Drive automatico (v21/drive-automatico, 2.1.0+240)
Esiste già? Sì: GoogleDriveArchiveService (crea la cartella, permesso
drive.file), AmaterasuLinksDraft, TripSectionLinksBlock, campo ricevuta di
Spese v2, confirmAmaterasuAction. Nuovo: amaterasuPickFile (web),
google_drive_upload_part (sottocartelle con DriveFolderLock, consenso solo
se serve), TripDriveUploadButton unico per Spese, Ricordi, Prenotazioni e
Trasporti. Test: drive_upload_test (390 px al 100% e 200%). Corrette le
regole di G (limite di 1000 operazioni sul trasporto con 3 fermate).

### G - Ruoli e privilegi (v21/ruoli-privilegi, 2.1.0+239)
Esiste già? Sì: TripAccessPolicy (app), isTripMember (functions e
regole), members/{uid}.role. Nuovo: tabella unica shared/trip-permissions.json
con i suoi tre gemelli (Dart, TS, regole) e i test che li confrontano;
viewerUids nel viaggio (chi manca = Può modificare, nessun dato da
cambiare); functions setTripMemberRole e transferTripOwnership; pagina
Ruoli e privilegi; TripCanGate per i "+". Test: trip_roles_test,
trip-permissions.test.cjs, rules-tests/sections/roles.test.mjs.

## Giro 11 (23/12/2026), Parte 1 = 2.0.1

### F - Ultimi 6 (fix/ultimi-6, 2.0.1+238)
Esiste già? Sì per tutti: griglia (tolte le 3 colonne mai raggiunte),
nomi dell'Audit Trail, riga Dettagli, TripItineraryOutside (riusato nella
Linea), testo del check-in, avviso breve. Nuovo solo
TripSectionExpenseLinkedLine. Test: ultimi_sei_test (anche 390 px al 200%).

### E - Impostazioni (fix/impostazioni, 2.0.1+237)
Esiste già? Sì, 6 card diverse: ora AmaterasuSettingsTile (nuova) e le
vecchie la usano con l'interruttore. Tolte le voci finte (Connessione,
Sincronizzazione, Sessione). Popup del link di invito nuovo, stesse
funzioni del server. Test: settings_unique_test.

### D - Filtri ordinati (fix/filtri-ordinati, 2.0.1+236)
Esiste già? Sì: AmaterasuFilterBar, AmaterasuFitRow, TripSectionSegments
(modalità compatta mai usata, ora sì), riga Dettagli. Nuovi: squeezeEnd
in AmaterasuFitRow, TripSectionListRow (Elenco di sezioni, Bucket, Alloggi),
AmaterasuPageMenu. Test: filters_one_row, list_row_view, page_menu.

### C - Nuovo e modifica (fix/nuovo-e-modifica, 2.0.1+235)
Esiste già? Sì: Dialog centrale degli editor, showAmaterasuSheet,
showAmaterasuMessage. Con amaterasuEditorCentraleEnabled gli editor sono
sempre al centro; le scelte passano da showAmaterasuChoiceSheet (nuovo, 11
file) e lo spazio tra i riquadri da AmaterasuBlockStack (nuovo). Test:
trip_section_editor_centred_test, guardiani bottom_sheet e block_spacing.

### B - Popup e barra (fix/popup-e-barra, 2.0.1+234)
Esiste già? No la coda: nuova AmaterasuPopupQueue; AppBarTheme unico nel
tema; AmaterasuActionGrid nuova dentro AmaterasuInfoActions. Test nuovi.

### A - Dati e scorrimento (fix/dati-e-scorrimento, 2.0.1+233)
Esiste già? Sì: AmaterasuListPage e TripSectionScaffold con lead e
bodyWhenEmpty, usati identici da Note, Checklist e Luoghi salvati.

## Sesto giro (16/12/2026): verifica dei 130 punti

### F - Ancora da fare (v2/ancora-da-fare, 1.180.0)
Esiste già? Sì per tutti: piccole correzioni dentro i componenti di oggi,
con amaterasuAncoraDaFareEnabled. Altro con il nome del viaggio (P31),
Continua pieno nel recupero password (P7), Converti con BCE e data
leggibile (P45, trip_convert_source.dart), nomi in MAIUSCOLO ammorbiditi
solo nelle scadenze (P17, trip_home_display_name.dart, test), voci spente
della barra in grigio (M20), Itinerario senza freccia (M14,
TripSectionHeader.showBack). Bucket, Alloggi e Spese non toccati (moduli
approvati); i punti grandi restano in VERIFICA-130.md.

### E - Card del viaggio ed errore (v2/viaggi-card-errore, 1.179.0)
Esiste già? Sì: la card "Prossimo viaggio" della Home e AmaterasuErrorBox.
Estratta senza cambiamenti la card della Home in TripCoverCard (trips/
presentation/widgets), usata identica da HomeNextTrip e, con
amaterasuViaggiCardEnabled, dalla vista Card di "I miei viaggi" (niente
badge doppio, destinazione ripetuta o barra vuota). Riga "date ·
viaggiatori" con spazi che non vanno a capo (tripCoverLine, anche nelle
righe dell'Elenco). Errore dei viaggi: AmaterasuErrorBox con due opzioni
nuove (hikari, codeClosed = codice dietro "Dettagli") e Riprova. Home:
frase quando "Gli altri viaggi" è vuota, "Tutti i miei viaggi" solo se ci
sono viaggi non mostrati. Test trip_cover_card_test; foto
viaggi_screenshots_test (il kit accetta noRetry).

### D - Impostazioni come le tavole (v2/impostazioni-tavole, 1.178.0)
Esiste già? Sì: pagine Aspetto, Dati (tre card), Supporto e la card comune
AmaterasuSettingsCard. Con amaterasuImpostazioniTavoleEnabled: Tema in
Aspetto (solo Scuro, gli altri "in arrivo", decisione 12) al posto di
"Dimensione del testo" (resta in Accessibilità); riassunto della valuta
leggibile; Dati e offline in una pagina (data_one_page.dart, stesse parti
di prima, titolo uguale alla voce, "Amaterasu Trip"); "Supporto"; Account
subito sotto il profilo; titoli dei gruppi con AmaterasuGroupLabel (le
tavole li vogliono in maiuscolo ovunque); icone in quadrato pieno
(AmaterasuIconBadge) nelle card e nelle righe di Dati, Account,
Informazioni. FAQ 20 già legata alla regola dei 3 giorni
(amaterasuSpeseV2Enabled, accesa in anteprima). Foto in
test/screenshots/impostazioni_screenshots_test.dart.

### C - Itinerario su computer (v2/itinerario-computer, 1.177.0)
Esiste già? Sì, TripItineraryWide (tavola ItinComputer), ma a 1440 la mappa
non c'era mai (serviva 1400 + il pannello). Con
amaterasuItinerarioComputerEnabled (≥1100 px, viste Giorni e Linea):
giorni a sinistra, giorno al centro, a destra sempre la mappa del giorno
con i numeri; toccando una tappa la scheda (pannello comune) prende il
posto della mappa con "Torna alla mappa". Mappa che non si carica: il
riquadro comune del giro 5. Telefono invariato. Foto
test/screenshots/itinerario_screenshots_test.dart (sectionsTestOverrides
estratto dal supporto dei test).

### B - Shopping (v2/shopping, 1.176.0)
G13 con amaterasuShoppingV2Enabled: link uguali una volta sola
(TripSectionLabels.uniqueLinks, vale per tutte le sezioni), siti uguali con
un numero; spesa collegata "4 × 28,47 € = 113,88 €" quando è un multiplo
intero del prezzo (tripSectionTimesText, solo visualizzazione: nessun
collegamento sbagliato trovato, il prezzo reale è per pezzo o per persona);
"Comprato" pulsante (TripSectionDoneBox spostato in un file suo); stato
"Comprato" con una spesa collegata, solo in vista. Itinerario già tolto e
"Apri in Maps" già presenti dal giro 2. Test shopping_v2_test (2).

### A - Verifica dei 130 (v2/verifica-130, 1.175.0)
Verifica scritta in docs/v2.0.0/VERIFICA-130.md (31 risolti nel giro 5,
16 ora, 77 da fare, 6 non veri). Corretti ora, con amaterasuVerificaEnabled
dove si vede: spunta dell'informativa in Registrati (G10), campi mancanti per
nome, forza della password, informativa in Accedi, "Crea account",
copertina compatta che scorre (G8), note automatiche anche senza note
(G14), spazio sotto l'ultima card per il "+"; testi corretti (all'
itinerario, Check-in, Scegli un giorno, sottotitolo di Registrati, Bucket
"mostrate"); splash in serif. Lexend per la dislessia (richiesta
dell'utente, file OFL copiati da AtlasLantern, solo il font) con
amaterasuLexendEnabled; Atkinson resta a interruttore spento.

## Quinto giro (16/12/2026): valutazione severa

### M - Collaudo (v2/collaudo, 1.174.0)
L (Impostazioni) saltato: modulo approvato, serve l'ok. Viaggio di prova
(scelta 5) solo nei dati dei test: test/fixtures/viaggio_prova.json con il
suo test (quote e anticipi interi che sommano al totale, solo OWNER e
TRAVELER, solo username). tool/crea_viaggio_prova.cjs lo scrive SOLO
nell'emulatore (rifiuta senza FIRESTORE_EMULATOR_HOST e senza progetto
demo-...): non lanciato. tool/collaudo_anteprima.sh legge solo pagine
pubbliche di un canale amaterasutrip--* (risposta, versione, intestazioni):
non lanciato. Fotografie: test/screenshots/screenshot_kit.dart comune,
in più Altro e Home del viaggio (saltate di serie).

### I - Residui e accesso (v2/residui-accesso, 1.173.0)
Esiste già? I campi comuni sì: ricevono in più autofillHints,
textInputAction e onSubmitted (facoltativi, nessun cambio se non passati).
Con amaterasuAccessoResiduiEnabled: Accedi (email, password, Invio accede)
e Registrati (nuovo username, email, nuova password) riconosciuti dai
gestori di password; Copia sulle note automatiche. Shopping: da verificare
(senza il testo della valutazione non so quale fosse il punto). Test
amaterasu_fields_autofill_test (1).

### H - Pagine grandi (v2/pagine-grandi, 1.172.0)
Scelte 2-4 dell'utente, ognuna col suo interruttore: copertina compatta
(240 invece di 410, periodo con amaterasuFormatPeriodo), Altro a riquadri
(TripMoreTiles, stessi gruppi e rotte, 3-6 per riga, descrizione nel
suggerimento e per i lettori di schermo), Esporta unico (Aggiungi al
calendario esce da Altro e si apre dal blocco Calendario di Esporta: la
pagina resta). Mappa: errore dei dati nel riquadro comune; nuovo
AmaterasuMapProblem sopra la mappa se lo script non si carica (Riprova) o
se Google rifiuta la chiave (gm_authFailure in web/google_maps_loader.js).
Prontezza: esiste già (trip_home_before_ready). Itinerario a 3 colonne:
non fatto (da fare con calma). Test trip_more_tiles_test (4).

### G - Spese come le tavole (v2/spese-tavole, 1.171.0)
Esiste già? Spese v2 era già quasi tutta "uguale" (CONFRONTO-MOCKUP); le
differenze rimaste chiedono functions nuove (regola 7). Nuovo test
test/screenshots (saltato di serie) che fotografa Spese a 390x844 e
1440x900 con i font veri; le foto (docs/v2.0.0/screenshot) hanno mostrato
"Devi restituire 0" senza valuta, riquadri a metà larghezza sul telefono e
lo Storico senza riquadro: corretti con amaterasuSpeseTavoleEnabled,
aspetto identico da spento. Nessun calcolo toccato.

### F - Card e voto (v2/card-azioni, 1.170.0)
Esiste già? AmaterasuCard sì, e le azioni delle card sono già un solo
componente (TripSectionQuickActions, in tutte le sezioni): nessun
AmaterasuAzioni nuovo. Nuovo AmaterasuVoto (SS/S/A/B, tono per livello,
"Priorità SS" letto) in luoghi salvati e shopping con
amaterasuCardAzioniEnabled; la bucket list usa la stessa funzione per la
media (amaterasuVotoFromAverage, soglie identiche, aspetto invariato).
Card del viaggio uguale alle altre: da decidere (gestione viaggio è un
modulo approvato). Test amaterasu_voto_test (3).

### E - Kit di pagina (v2/kit-pagina, 1.169.0)
Esiste già? Sì: TripSectionScaffold era già comune a 8 sezioni. Estratto in
core come AmaterasuListPage (intestazione fissa, schede, attesa, errore,
vuoto, elenco, "+", tasto N) e la sezione lo riusa identico. Con
amaterasuKitPaginaEnabled: errore nel riquadro comune, attesa paziente.
Fuori dal kit restano Hotel, Bucket list, Spese e Viaggi (moduli approvati,
da decidere: Viaggi mostra l'errore tecnico così com'è). Guardiano
list_page_kit_test; test amaterasu_list_page_test (3).

### D - Popup unico (v2/popup-unico, 1.168.0)
Esiste già? showAmaterasuSheet e AmaterasuPopupCard sì: i Filtri li riusano
identici (lucien, mood "scelta"); nuovi solo il giro di benvenuto
(HikariWelcomeTour, 5 passi nel popup comune, visto una volta per
dispositivo, solo con accesso fatto, sostituisce HikariTipOverlay) e la
transizione comune delle pagine (dissolvenza, Riduci animazioni = niente).
Tocca app.dart, filtri, popup card (il conteggio delle Hikari scende dopo il
fotogramma: un popup tolto durante un ridisegno dava errore). Interruttori
amaterasuPopupUnicoEnabled e amaterasuGiroBenvenutoEnabled (anteprima).
Guardiano nuovo: showModalBottomSheet solo nei componenti comuni (11 file
"da sistemare" in eccezione). Test: hikari_welcome_tour_test (5).

### C - Formattatori (v2/formattatori, 1.167.0)
- Valutazione: date quasi tutte da AmaterasuDates.day (63 punti), soldi da
  BudgetMoneyFormatter (41 file): cambiati i due comuni invece delle
  pagine. Nuovo lib/core/format/amaterasu_format.dart (data, periodo,
  soldi, ordine dei viaggiatori). Soldi senza valuta (campi da modificare)
  invariati. Fuso "fuso +9" al posto di "UTC+09:00".
- Parole: chiavi gloss... scelte con amaterasuFormattatoriEnabled; il
  controllo degli errori della Bucket list ora ignora maiuscole/minuscole.
- Guardiano glossary_words_test.dart con l'elenco delle chiavi vecchie da
  togliere alla 2.0.0. GLOSSARIO.md in docs/v2.0.0.

### B - Bug e privacy (v2/bug-privacy, 1.166.0)
- Bucket list: le card già caricate erano nascoste finché _refresh non
  finiva; una lettura senza risposta teneva il sole per sempre. Ora le card
  si vedono subito e le letture hanno un limite di 20 s (poi errore).
- Spese su computer: il cruscotto aspettava i cambi (servizio esterno)
  senza limite e ignorava l'errore del FutureBuilder. Ora 10 s per cambio
  (poi "cambio non disponibile") e AmaterasuPatientLoader (nuovo, comune)
  nel cruscotto e nel budget personale.
- "ven ven 13 ago": il formato della lingua ha già il giorno della
  settimana; AmaterasuDates.dayWithWeekday lo scrive una volta sola.
- Primo tocco: SemanticsBinding.ensureSemantics() all'avvio sul web (il
  motore web usava il primo tocco per accendere la semantica). Da
  verificare in anteprima su telefono.
- Profilo: senza nome e cognome, email nascosta (profileMaskedEmail); i
  dati salvati non cambiano. "No Bio" non esiste nel codice.
- Tutto dietro amaterasuBugPrivacyEnabled.

### A - Soldi (v2/soldi, 1.165.0)
- Valutazione: media al giorno in SpeseV2DailyAverage (ora con tripDays da
  BudgetApi.tripDays); "La mia parte" usata per due numeri diversi
  (b6MyShare = parte nelle spese di gruppo; btPersonalYourSharePaidAnd =
  gruppo + personali senza previste) -> due nomi. "Ho pagato" (miei
  anticipi) e "Pagato ai fornitori" (tutti gli anticipi) sono già numeri
  diversi: nessun errore di etichetta, ora si vede con le voci.
- "Di cui già restituito": calcolato sul server (spendingFor: paidMinor,
  returnedMinor, rimborsi "confirmed" a me), letto dal riepilogo
  budgetSpending. Ogni rimborso aggiorna anche la spesa: basta il trigger
  esistente. NON pubblicato.
- "Come si arriva a questo numero": BudgetCategoryTotals.lines (solo
  lettura) + popup comune (showAmaterasuSheet). Tutto dietro
  amaterasuSoldiEnabled.

## Quarto giro (16/12/2026): FAQ e script dei riepiloghi

### B - Script dei riepiloghi (v2/script-riepiloghi, 1.164.0)
- Valutazione: calcolo e scrittura di un viaggio estratti da
  updateBudgetSpending in budget-spending-trip.ts (planTripSpending /
  writeTripSpending): la funzione e lo script usano lo stesso codice.
- functions/scripts/backfill-budget-spending.cjs: prova di serie; scrive
  solo con --apply --confirm-production-write; solo budgetSpending; si può
  rilanciare. NON lanciato. Test (3) in budget-spending-backfill.test.cjs.

### A - FAQ approvate (v2/faq, 1.163.0)
- Valutazione: testi già in l10n (faq...); cambiati faqA13 (senza dire
  dove: la regione di Storage non è verificabile dai file), nuove
  faqA17Offline e faqQ20/faqA20. supportFaq sceglie con gli interruttori
  (offline, regola dei 3 giorni = amaterasuSpeseV2Enabled). Test aggiornati.
- amaterasuSupportoFaqEnabled = amaterasuPreview.

## Terzo giro dell'anteprima (16/12/2026)
### A - Viaggiatori (v2/viaggiatori, 1.157.0)
Valutazione (regola 1): (a) trip_travellers_settings_page aveva 1281
righe; la scheda del membro esisteva già (avatar, ruolo, data, azioni);
(b) divisione in 11 file part (stesso codice, colori come costanti del
file, setState tramite _set): foto prima/dopo identiche pixel per pixel a
390, 1440 e 1920; poi, dietro amaterasuViaggiatoriV2Enabled, "N nel
viaggio", invito in fondo, niente "· Tu" doppio e su computer la STESSA
scheda del membro nel pannello comune (AmaterasuInfoLayout), con le azioni
nella riga comune; (c) tocca solo la pagina Viaggiatori (modulo approvato,
richiesta di Yato) e la larghezza della pagina; l'utente si legge da
firebaseAuthProvider (stesso FirebaseAuth.instance); test: guardiani
(eccezioni spostate sui file nuovi, pagina aggiunta al guardiano del
pannello), check_all.

### B - Conformità come la tavola (v2/conformita, 1.158.0)
Valutazione (regola 1): (a) la pagina Conformità aveva le schede lette da
assets/compliance/compliance.json; (b) si aggiunge in testa, dietro
amaterasuConformitaV2Enabled, la tabella della tavola (ComplianceTable:
norma, Sì / In parte / Non serve, il perché in una riga) con testi in
lib/l10n presi da docs/audit/CONFORMITA-LACUNE.md; le schede restano sotto
come "Dettagli e fonti", con due fatti aggiornati (esportazione dei dati
dalla 1.114.0, Audit Trail costruito); riusati AmaterasuGroupLabel,
AmaterasuCardSurface e AmaterasuStatusPill; (c) tocca solo la pagina
Conformità; test: support, guardiani, check_all.

### C - Costi nel report (v2/report-costi, 1.159.0)
Valutazione (regola 1): (a) il report del viaggio (TripPdfSummary) aveva
le tabelle senza costi; ogni voce ha già il costo previsto
(estimatedCost*) e la spesa collegata (expenseId); (b) un modulo puro
(TripPdfCosts) e la colonna comune (tripPdfWithCosts): previsto e spesa
nella valuta originale con "≈" nella valuta del viaggio (cambio bloccato
della spesa o uno per valuta, cache comune), totale per sezione diviso per
valuta (valute mai sommate, regola 7); shopping con un costo in una tabella
in più; dietro amaterasuReportCostiEnabled; aspetto del report invariato;
(c) tocca solo l'esportazione; le spese si leggono una volta (spese
condivise: le personali non compaiono); test: numeri (trip_pdf_costs),
report, strumenti, check_all.

### D - Esporta dati e FAQ (v2/esporta-faq, 1.160.0)
Valutazione (regola 1): (a) il Report spese esiste già in Esporta del
viaggio; la pagina Supporto aveva solo le card email; (b) niente CSV
nuovo: in Esporta dati un link per viaggio che apre Esporta del viaggio
(PrivacyExpensesReportLink, viaggi già letti da userTripsProvider) dietro
amaterasuEsportaReportEnabled; FAQ in bozza (docs/v2.0.0/FAQ-BOZZA.md, 5
gruppi, 19 domande, struttura delle FAQ di AtlasLantern letta in sola
lettura) con i testi in lib/l10n e la sezione SupportFaqSection (gruppi,
ricerca, poi "Scrivici" con le stesse card) dietro
amaterasuSupportoFaqEnabled SPENTO anche in anteprima; (c) tocca Esporta
dati e Supporto; test: FAQ, link, check_all.

### E - Hai speso (v2/spese-totale, 1.161.0)
- Valutazione: il totale in valute diverse non esisteva; nuova function
  updateBudgetSpending (trigger sulle spese condivise) che riusa la stessa
  formula di convertMinor e la stessa tabella dei decimali (test che le
  confronta). L'app legge 1 documento: trips/{id}/budgetSpending/{uid}.
- Regola nuova budgetSpending: solo lettura del proprio documento, nessuna
  scrittura dall'app, nessuna regola esistente cambia (2 test). NON
  pubblicate: né la function né la regola.
- App: SpeseV2SpentRow dietro amaterasuSpeseTotaleEnabled; senza riepilogo
  o con errore la riga non compare. "gruppo" = spese a cui partecipi.

### F - Dati offline (v2/offline, 1.162.0)
- Valutazione: la copia sul dispositivo non era attiva. Si accende solo
  sul web e con amaterasuOfflineEnabled (OfflineCache.configure in main,
  prima di ogni uso di Firestore, più schede insieme). Si cancella
  all'uscita (signOut), con "Elimina cache" (conferma, poi la pagina si
  ricarica) e all'avvio se nessuno è dentro.
- "Scarica" riusa in modo identico la lettura dell'export dei propri dati
  (PersonalDataExport.trip, estratta da collect: export invariato, test
  verdi). "Togli": Firestore non cancella un viaggio solo, quindi si
  cancella tutta la copia e si riscaricano gli altri dell'elenco.
- Pagina: _StorageItem in un file part (con trailing), DataOfflineTrips in
  un altro part. Nessuna regola e nessuna function toccate.

## Correzioni dell'anteprima del 16/12/2026, giro 2
### A - Pannello info unico (v2/pannello-info, 1.153.0)
Valutazione (regola 1): (a) esistevano il pannello di TripSectionList, la
scheda TripSectionDetail e le schede di alloggi, bucket e mappa; (b) si
estrae UN componente in lib/core (AmaterasuInfoLayout, AmaterasuInfoPanel,
AmaterasuInfoActions, AmaterasuInfoPlaceholder) e una riga d'azioni
comune (tripSectionDetailActions), riusati identici in tutte le sezioni,
più un guardiano (info_panel_test); (c) tocca sezioni, alloggi, bucket
(solo aggancio, dati e funzioni invariati), itinerario, mappa, meteo;
test: sezioni, alloggi, bucket, itinerario, mappa, strumenti, guardiani,
check_all.

### B - Spese come le tavole (v2/spese-mockup, 1.154.0)
Valutazione (regola 1): (a) esistevano situazione, conti, budget per
categoria, tabella e dettaglio della spesa; (b) si riordinano gli stessi
componenti come le tavole (SpeseHome, SpeseConti, SpeseComputer): due
riquadri della situazione (SpeseV2SituationTiles, stessi calcoli), Conti in
una pagina a parte (lo stesso riepilogo), dettaglio della spesa scelta nel
pannello comune (stessa finestra, modo embedded); (c) tocca solo l'aspetto
delle Spese (modulo approvato, richiesta di Yato del 16/12), nessun calcolo;
test: budget (335), check_all.

### C - Ritocchi (v2/ritocchi, 1.155.0)
Valutazione (regola 1): (a) esistevano la riga dei link delle sezioni, il
riquadro dei buchi degli alloggi, la card dei popup e la riga della spesa
collegata; (b) si modificano sul posto dietro amaterasuRitocchiEnabled:
Shopping senza "Aggiungi all'itinerario" e con "Apri in Maps", link senza
doppioni (tripSectionUniqueLinks), "Comprato" come interruttore, spesa
collegata con "divisa fra N persone" (dato già presente, nessun calcolo),
avviso degli alloggi solo in ambra e solo se manca un alloggio, titolo dei
popup sotto Hikari; Novità 1.147-1.152 riscritte in frasi brevi; (c) tocca
sezioni, alloggi (solo aspetto dell'avviso), popup comuni; test: sezioni,
core, guardiani, shopping, alloggi, check_all.

### D - Moduli approvati, secondo passo (v2/moduli-approvati-2, 1.156.0)
Valutazione (regola 1): (a) le finestre dei moduli approvati erano 37
AlertDialog scritte a mano; Accessibilità aveva già il titolo dei gruppi;
l'Itinerario aveva un "+" piccolo; (b) si estrae UNA cornice
(AmaterasuDialogFrame: spenta è la stessa AlertDialog, accesa è la card
dei popup con Hikari) e un titolo dei gruppi (AmaterasuGroupLabel, riusato
identico in Accessibilità e Privacy); "Scrivi ELIMINA" in un file a parte;
l'Itinerario riusa amaterasuHeaderAdd; (c) tocca account, spese, bucket,
impostazioni del viaggio, Nuovo viaggio (solo la cornice delle finestre,
nessun dato, calcolo o regola); test: guardiani (10 file tolti dalle
eccezioni dei popup), impostazioni, budget, presentation, itinerario,
check_all.

## Correzioni dell'anteprima del 16/12/2026
### A - Spazi e sfondo (v2/spazi, 1.147.0)
Valutazione (regola 1): (a) esistevano già la cornice di pagina
(AmaterasuPageFrame), la scala AmaterasuSpacing con i token legacy e
AmaterasuCardSurface; (b) si riusano identici: un token AmaterasuColors.page
al posto del fondo scuro delle pagine, i numeri degli spazi diventano token
(legacy = stesso valore da spento); (c) tocca 120 file solo nei valori;
test: guardiani (nuovo spacing_scale_test), golden, check_all completo.

### B - Popup come Lucien (v2/popup-lucien, 1.148.0)
Valutazione (regola 1): (a) esistevano showAmaterasuSheet, la conferma,
showAmaterasuFormDialog, HikariTip e AmaterasuMascot; (b) si aggiunge UNA
card (AmaterasuPopupCard + fumetto) usata da tutti e quattro, senza varianti;
(c) tocca solo lib/core/widgets (dialogs, mascot) e le Novità; test: nuovo
amaterasu_popup_card_test, core, guardiani, check_all.

### C - Scheda info (v2/scheda-info, 1.149.0)
Valutazione (regola 1): (a) esistevano il pannello del passo 6w
(TripSectionList), la finestra Info (showTripSectionInfo) e TripSectionEntry;
(b) UNA scheda nuova (TripSectionDetail) costruita dallo stesso
TripSectionEntry, usata dal pannello, dalla pagina del telefono e dalla
finestra Info; (c) tocca le sezioni, Alloggi, Bucket e Itinerario solo
nell'icona; test: trip_section_detail_test, sezioni, alloggi, itinerario.

### D - Moduli approvati (v2/moduli-approvati, 1.150.0)
Valutazione (regola 1): (a) le card rosse venivano dai token legacy (fondi
mappati sul rosso col tema nuovo); (b) si corregge la mappa in un posto
solo, con un guardiano; ruoli, voti, Spese e Nuovo viaggio riusano token e
cornice esistenti; (c) tocca tema, Viaggiatori, Bucket, Spese v2 (solo
aspetto), cornice; test: guardiani, budget, golden, impostazioni, check_all.

### E - Dati del viaggio (v2/dati-viaggio, 1.151.0)
Valutazione (regola 1): (a) esistevano TripStaysGaps, TripTransportSchedule
(scali, check-in), la linea dell'Itinerario e la vista Linea dei Trasporti;
(b) si aggiungono solo calcoli piccoli (notti in viaggio, andata/ritorno,
limite di 24 h per lo scalo, 3 km a piedi) riusati identici dove servono,
dietro amaterasuTripDataV2Enabled; nessun dato nuovo; (c) tocca Alloggi
(solo il conteggio delle notti), Home Prima, Itinerario, Trasporti; test:
nuovo trip_transport_journeys_test, sezioni, check_all.

### F - Incolla una conferma (v2/incolla-conferma, 1.152.0)
Valutazione (regola 1): (a) esistevano il pannello e il lettore fisso delle
conferme (trip_confirmation_parser), showAmaterasuSheet con Hikari e
web/amaterasu_files.js; (b) si riusano identici: i passi e l'esempio in un
file nuovo, il fumetto di Hikari con un parametro line in più nel popup
comune, il PDF letto nel browser nello stesso file JS (nessun pacchetto,
nessun invio, CSP invariata); in più "Andata / Ritorno" nella Linea dei
Trasporti; (c) tocca Incolla una conferma, popup comune, file web; test:
nuovo trip_paste_confirmation_help_test, trasporti, check_all.

## Giro del 15/12/2026 (prompt "secondo giro lungo")
### B1 - Completamento UI (ui/completamento, 1.125.7)
Valutazione (regola 1): (a) esistevano già token (passo 1), AmaterasuButton e
AmaterasuPrimaryButton, showAmaterasuMessage e AmaterasuDates; (b) si unisce
(PrimaryButton -> AmaterasuButton.large; colori quasi uguali -> un nome) e si
riusa identico (token, AmaterasuDates, tripMemberShownName); (c) tocca quasi
tutti i file fuori dalle spese; test: golden prima di tutto (test/golden), guardiani,
schermate al 130%/200%; spenti gli interruttori l'aspetto resta identico.
Fatto: golden di 7 schermate; interruttore di anteprima (AMATERASU_ANTEPRIMA);
tema completo in lib/core/theme/components (interruttore amaterasuNewThemeEnabled);
colori doppi uniti; pulsanti uniti; messaggi brevi come toast con l'interruttore;
numeri -> token in tutte le aree (valori fuori scala = token "legacy", identici da
spenti); 48 SnackBar al componente unico; 7 date; 18 testi _t(); username nei
viaggiatori; tooltip nei moduli approvati; Semantics; test 130%/200%; guardiano
delle misure di pagina.
Non fatto qui (motivo): 52 showDialog con contenuto proprio e i pulsanti/campi
con stile proprio: spostarli cambia l'aspetto, vanno con B2-f e B3 (dietro
interruttore). I 5 menu "tre puntini" hanno tutti più voci: nessuno diventa cestino.

### B2 - Telefono e computer (ui/telefono-computer, 1.126.0)
Valutazione (regola 1): (a) esistevano già AmaterasuLayout (formati e soglie),
due barre in basso identiche tranne le voci, showAmaterasuSheet, i filtri comuni
AmaterasuFilter*, showTripSectionEditor; (b) si unisce (una sola barra in basso con
le voci in amaterasu_nav_destinations.dart) e si estende il comune (AmaterasuNavigation,
AmaterasuFixedHeaderPage, AmaterasuCardGridSliver, showAmaterasuEditorPanel,
AmaterasuHover, AmaterasuShortcuts); (c) tocca le due shell, TripSectionScaffold,
TripSectionList, I miei viaggi, editor e popup comuni; test a 400/800/1280 per
ogni punto, golden identici da spenti.
Fatto (ognuno dietro il suo interruttore spento in amaterasu_flags_ui.dart):
5a navigazione adattiva; 5b cornice con intestazione allineata; 5c card in righe
da 1/2/3; 5d filtri: già il componente comune, nessun cambio; 5e editor a tutto
schermo / pannello a destra; 5f popup al centro; 5g mouse (bordo e mano) e
tastiera (Ctrl/Cmd+K Cerca, N aggiunge); 5h "+" rotondo sul telefono, pulsante
con la parola sul computer; 5i test a 400/800/1280.
Non fatto qui (motivo): l'editor degli alloggi (showTripStayEditor, modulo
approvato) resta con la sua finestra; trips_page.dart era già oltre 200 righe.

### B3 - Rifinitura visibile (ui/rifinitura-visibile, 1.127.0)
Valutazione (regola 1): (a) esistevano già AmaterasuPill, AmaterasuStatusPill,
TripSectionHeader, TripSectionEditorFrame, AmaterasuToast, AmaterasuMascot,
showWebMediaConsentDialog; (b) si riusano identici (pillole, mascotte) e si
promuovono a comuni (AmaterasuPageHeader, AmaterasuAddButton); nuovi solo
AmaterasuHikariHead, AmaterasuImageCrop, TripSectionEditorSteps, TripSideBar;
(c) tocca sezioni, bucket list, Altro, shell del viaggio, popup, avvisi,
impostazioni dati; ogni punto dietro il suo interruttore (amaterasu_flags_visible.dart),
golden identici da spenti. Dettaglio e parziali: docs/REPORT-UI-2026-12-10.md,
sezione "Giro del 15/12/2026".

### C - Spese v2 (spese-v2/*, dalla 1.128.0, interruttore amaterasuSpeseV2Enabled)
Valutazione (regola 1): (a) esistono già modelli e calcoli (budget/models,
budget/calculations, BudgetUserBalances), le funzioni del server (functions/src/
budget) e BudgetApi; (b) si riusano identici: i nuovi calcoli sono solo in
lettura (Conti più corti, regola dei 3 giorni) con la stessa regola sul server e
un test di parità; le schermate nuove stanno ACCANTO alle vecchie; (c) nessun
dato salvato cambia, nessuna regola Firestore; test: budget_v2_parity (app) e
budget-v2-parity.test.cjs (server) sugli stessi casi.
Passo 1 (spese-v2/base): budget_min_transfers.dart / budget-min-transfers.ts e
expense_revision_auto_apply_policy.dart / budget-revision-auto-apply.ts. La
regola dei 3 giorni è solo calcolo: applicarla sul server alla lettura vuol dire
cambiare una funzione e fare il deploy (da decidere).
Passo 2 (spese-v2/nuova-spesa, 1.129.0): lib/features/trips/budget/v2/
(spese_v2_create = un solo punto che sceglie il dialogo di oggi o il popup a
passi; spese_v2_expense_form + _steps; spese_v2_split). Fatti 2a, 2c, 2d; 2e
parziale (Comprato apre la spesa già compilata e collegata; manca la riga "In
Spese · pagato da" e il prezzo reale letto dalla spesa); 2b non fatto (il
dettaglio resta quello di oggi; la modifica in attesa con i 3 giorni chiede una
funzione nuova e il deploy). Limiti: valuta = quella di partenza, chi ha pagato
= solo chi crea (il server non accetta altri), niente "circa X €".
Passo 3 (spese-v2/home-e-conti, 1.130.0): spese_v2_settle_up (debiti rimasti
meno i rimborsi confermati, per valuta, poi budgetMinTransfers) e
spese_v2_situation (La tua situazione + Conti più corti con interruttore, solo
lettura), in cima al riepilogo dei conti; con l'interruttore lo storico dei
rimborsi si nasconde (resta nell'Audit Trail). Parziale: l'interruttore "Conti
più corti" non è ricordato tra le sessioni; Ho pagato / Confermo / Rifiuta / Mi
ha pagato restano il pannello rimborsi di oggi (spesa per spesa: un rimborso
"corto" tra due persone senza una spesa comune non si può registrare senza
cambiare il server); la Home Spese con filtri Gruppo/Personali e "Chiudi il
viaggio" con i conti come passo 1 non sono fatti; Hikari nei Conti no (al
massimo una per schermata). 3c: la voce "Conti" nella fase Dopo c'è dal 6j.
Passo 4 (spese-v2/budget-computer-report, 1.131.0): fatto 4c (blocco "Report
spese" in Esporta, trip_export_expenses_block.dart, riusa budget/export; nel menu
della pagina Spese resta solo Aggiorna). Parziali: il report è a sé (CSV o PDF),
non ancora "insieme al resto" in un unico PDF; 4a (budget Il mio / Del gruppo
con media al giorno e Hikari) e 4b (tabella e grafici sul computer) non fatti:
il budget per categoria di oggi resta com'è.
Passo 5 (spese-v2/pulizia, 1.132.0): guardiano spese_v2_components_test,
prove manuali (sezione 9 della checklist del budget), docs/REPORT-SPESE-V2.md
con i file vecchi da togliere dopo il tuo ok (NON tolti). Migrazione: non serve
(stessi documenti di oggi). Decisioni del 15/12: regola dei 3 giorni SÌ (senza
deploy), pagatori multipli NO (idea 2.x).
Regola dei 3 giorni (spese-v2/regola-3-giorni, 1.133.0): funzione
settleBudgetRevision (budget-settle-revision.ts) e blocco comune
budget-revision-apply.ts usato anche da approveBudgetRevision (stesso
comportamento, test con emulatori emu_settle_revision); nell'app
spese_v2_revision_rule.dart nel pannello delle modifiche. NON pubblicata: il
deploy lo fa Yato dopo il backup (ordine nelle note private).
Passo 4 completato (spese-v2/budget-computer, dalla 1.134.0). Valutazione
(regola 1): (a) esistono già il riepilogo del budget (Gruppo/Personali), i
grafici e il PDF del viaggio; (b) si riusa identico (BudgetCategoryTotals,
pill comuni, BudgetExportWriter) e si aggiunge solo dietro l'interruttore;
(c) tocca budget_category_dashboard_summary, trip_expenses_page,
trip_export_pdf_block; test v2, golden, budget, export.
4a (1.134.0): media al giorno (spese_v2_daily_average.dart) nel riepilogo:
Del gruppo = media del gruppo e la tua, Il mio = una media; giorni dal primo
all'ultimo con spese. Solo lettura, nessun calcolo dei debiti.
4b (1.135.0): sul computer (Spese v2 accese e schermo da 1100 px) la pagina
Spese va su due colonne: a sinistra budget personale, conti, schede
Gruppo/Personali e spese (a schede o in tabella, spese_v2_expense_table.dart,
solo lettura); a destra il pannello con riepilogo e grafici. Le schede
Gruppo/Personali sono in un metodo comune (_kindTabs), identico sul telefono.
4c (1.136.0): PDF unico. Nel blocco "PDF del viaggio" di Esporta, con le
Spese v2, una spunta "Aggiungi il report spese": le stesse tabelle di
BudgetExportWriter (nuovo metodo section) in coda al riepilogo del viaggio
(TripPdfSummary.html con extra, vuoto di default = PDF identico).
Nota: con AMATERASU_ANTEPRIMA il vecchio test "warns when blocked" di
trip_pdf_test non trova l'avviso (diventa un toast): difetto del test già
presente prima, da sistemare quando si accendono i toast.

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

## Rifinitura UI (notte del 14/12/2026, passi 1-4 del prompt UI)
### Passo 1 - Token e tema (ui/token-tema)
Valutazione (regola 1): (a) esistevano AmaterasuColors (51 colori),
AmaterasuSpacing e AmaterasuRadius; nessuno stile di testo, durata,
misura di pagina o colore per ruolo; (b) aggiunti amaterasu_text.dart,
amaterasu_motion.dart, amaterasu_layout.dart, amaterasu_palette.dart
(ThemeExtension, context.amaterasu), sm2 = 12 negli spazi e 12/16/20/
pillola nei raggi, senza togliere nulla; (c) nessuna schermata cambiata,
test amaterasu_tokens_test. Non fatto: il ThemeData completo (testi,
campi, pulsanti, popup...) perché cambierebbe l'aspetto di tutti i widget
che oggi usano i valori predefiniti; e gli alias @Deprecated dei colori
doppi, perché ogni uso darebbe un avviso nell'analisi.
### Passo 2 - Componenti unici (ui/componenti-unici)
Valutazione (regola 1): (a) esistevano AmaterasuCard, AmaterasuTextField,
AmaterasuButton e AmaterasuPrimaryButton (due aranci diversi), le
etichette TripSectionChip / TripStayStatusChip (identiche) e le pillole
della bucket list scritte nel file; nessun avviso breve comune; (b) nuovi
AmaterasuToast (al centro, 6 s, tocco anche fuori per chiudere),
AmaterasuStatusPill (estratta da TripSectionChip, che ora la usa con lo
stesso aspetto) e AmaterasuPill (come le pillole della bucket list, token
surfacePill e textPill); (c) nessuna schermata cambia aspetto; test
amaterasu_ui_new_components_test. Non fatto: unire i due pulsanti
principali (cambierebbe il colore di uno dei due: decide il proprietario),
"Avvisi più lunghi" (passo 6), migrazione di card e campi (passo 3).
### Passo 3 - Migrazione (ui/migrazione), parziale
Valutazione (regola 1): (a) 40 messaggi brevi (SnackBar di solo testo)
fuori da spese e moduli approvati, scritti a mano in 21 file; (b) passano
tutti dal componente comune showAmaterasuMessage /
showAmaterasuMessageOn (stessa SnackBar, aspetto identico), così domani
si cambiano in un solo punto (es. con AmaterasuToast al centro, che è un
cambio visibile: passo 5/6); (c) nessun dato; 13 file tolti dalle
eccezioni del guardiano dei popup; nuovi guardiani text_size_tokens_test
(185 file in eccezione) e radius_tokens_test (105). Non fatto stanotte:
fontSize, raggi, spazi e colori numero per numero, pulsanti, campi e card
(centinaia di punti in quasi tutti i file, molti nei moduli approvati),
date fuori formato, testi _t() e displayName: richiedono una prova a
occhio schermata per schermata.
### Passo 4 - Accessibilità (ui/accessibilita), parziale
Valutazione (regola 1): (a) 24 file con IconButton senza tooltip, 8 fuori
da moduli approvati e spese; nessun test con testo ingrandito; (b) tooltip
aggiunti negli 8 file (indietro, chiudi, precedente/successivo dai testi
di Material; mostra/nascondi password e cancella nei file di traduzione),
tolti dalle eccezioni; nuovo test amaterasu_text_scale_test (componenti
comuni al 130% e 200% su 360 px); (c) nessun dato. Non fatto: tooltip nei
moduli approvati (16 file), Semantics su card e riquadri, test di intere
schermate al 200%, focus visibile da tastiera (cambia l'aspetto) e
guardiano delle misure di pagina.
