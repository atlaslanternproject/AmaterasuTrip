# Audit delle decisioni del Questionario (01/12/2026)

Base: docs/audit/DECISIONI-QUESTIONARIO.md e docs/audit/RELEASE-2-0-0.md
(porta 7). Versione controllata: 1.110.1. Solo analisi del codice, nessuna
modifica. Legenda: FATTO, PARZIALE, NON FATTO; per i "No": RISPETTATO,
VIOLATO, DA CHIARIRE.

## Riepilogo
- Essenziali: 35 voci; 28 fatte, 3 parziali, 4 non fatte (di cui 2 rinviate
  per decisione: tutorial a fine progetto, foto dello scontrino).
- No: 30 voci; 25 rispettati, 2 violati (assegnatario nelle checklist,
  checklist personali), 3 da chiarire (checklist come "cose da fare",
  linee tra le tappe sulla Mappa, elementi privati oltre alle note).
- Regole: 9 voci; 6 rispettate, 3 parziali (contenuti di un account
  cancellato, contributo volontario, accessi Apple/Discord).

## Essenziali
| Decisione | Stato | Dove / note |
|---|---|---|
| Creazione guidata del viaggio | FATTO | pages/create_trip (destinazione, valuta, copertina, archivio Drive) |
| Tutorial 3 schermate, "Primi passi", "?" per sezione | NON FATTO (rinviato) | nessun codice; deciso "a FINE progetto, dopo aver approvato ogni modulo" |
| Invito con anteprima | FATTO | pages/invite/trip_invite_page.dart |
| Home a fasi con cambio automatico | FATTO | overview/phases/trip_home_phase.dart (dalle date, nessun cambio manuale) |
| Prontezza voce per voce | FATTO | phases/trip_home_before_tiles.dart |
| Debiti aperti in home | FATTO | phases/trip_home_debts_tile.dart (calcolo del budget, 1.101.0) |
| Spese: budget per persona | FATTO | budget personale B7.1 + budget per categoria personale (1.109.0) |
| Spese: foto dello scontrino | NON FATTO (rinviato) | Budget 2 punto 9 rinviato a 2.x |
| Spese: importi anche nella valuta del viaggio | FATTO | valuta di visualizzazione con "Originale"; quote nella stessa valuta dalla 1.110.1 |
| Spese: divisioni non uguali | FATTO | importi, percentuali e parti (1.110.0) |
| Categorie personalizzate come "altro" della bucket list, multiple, ovunque | PARZIALE | sezioni: categorie personalizzate multiple (Extra D, TripSectionCategories); spese: una sola categoria per spesa (Budget 2 punto 6 rinviato) |
| Trasporti: "arriva in aeroporto entro" | FATTO | transport extras airportMinutesBefore (trip_transport_extras_block.dart) |
| Prenotazioni: biglietto a schermo intero | FATTO | QR a schermo intero (qr_flutter) |
| Prenotazioni: elenco "da prenotare" con scadenza | FATTO | campo bookBy, filtro stato, scadenze in home |
| Ristoranti: fascia di prezzo con conversione come il budget | FATTO | "Orari e prezzi" con il cambio del budget |
| Luoghi: categorie personalizzate | FATTO | categorie dei luoghi + categorie personalizzate comuni |
| Luoghi: priorità come la bucket list senza modificarla | FATTO | TripSectionPriority SS/S/A/B |
| Note collegate a un elemento | FATTO | note, "Collega" (link) |
| Ricordi: diario e valutazione del giorno | FATTO | sezione Ricordi (data, 1-5 stelle) |
| Ricordi: mappa dei ricordi | NON FATTO | i ricordi non hanno un luogo e non compaiono sulla Mappa |
| Converti: unità di misura | FATTO | tools/convert/trip_convert_units_block.dart |
| Cerca: recenti + filtro sezione | FATTO | tools/search (trip_search_recent) |
| Fusi orari con selettore per città | FATTO | AmaterasuZoneField con ricerca della città (Open-Meteo Geocoding) |
| Aspetto: testo, km/miglia, data e ora, valuta predefinita | FATTO | core/appearance; tema chiaro solo valutato (TEMA-CHIARO.md) |
| Backup (file locale o Drive) | NON FATTO | nessun backup dei dati; Drive usato solo per la cartella del viaggio |
| Informativa privacy in app | FATTO | settings/privacy (privacy_page.dart) e link pubblico |
| Segnala problema, suggerisci idea, stato app | FATTO | features/support (feedback, stato dell'app) |
| "Cosa c'è di nuovo" in tutte le lingue | FATTO | core/changelog it/en |
| Caricamento con sole personalizzato | FATTO | AmaterasuLoader + web/index.html |
| Sito vetrina | PARZIALE | hosting/ ha pagine pubbliche (invito, cancellazione dati); manca una vera pagina di presentazione |
| Installabile come vera app (PWA standalone), iPhone | FATTO | manifest standalone e apple-app-site-association verificati a ogni pubblicazione |
| Roadmap pubblica con segnalazione idee | PARZIALE | le idee si segnalano in app; nessuna roadmap pubblica |
| Mappa: pin automatici e raggruppati | FATTO | tripMapClusters (trip_map_canvas.dart) |
| Itinerario: giornate libere come blocchi | FATTO | voce "Giornata libera" (freeDay) |
| Itinerario: condivisione testo (WhatsApp) | FATTO | trip_itinerary_share.dart |

## No
| Decisione | Stato | Note |
|---|---|---|
| Registro errori | RISPETTATO | nessun Crashlytics/Sentry |
| Statistiche anonime | RISPETTATO | nessun analytics |
| Demo | RISPETTATO | nessun dato di esempio; nota: le intestazioni di workspace/itinerary/trip_itinerary_page.dart e map/trip_map_page.dart dicono ancora "bozza con dati di esempio" ma le pagine usano dati veri (commento da correggere) |
| Copertina automatica | RISPETTATO | la copertina la sceglie l'utente |
| Viaggio senza date | RISPETTATO | le date sono obbligatorie alla creazione |
| Più OWNER | RISPETTATO | un solo ownerUid |
| Inviti con scadenza | RISPETTATO | nessuna scadenza negli inviti (functions/src/trip-invites) |
| Sondaggio date | RISPETTATO | assente |
| Cambio fase manuale | RISPETTATO | la fase dipende solo dalle date |
| Link di pagamento/banche | RISPETTATO | PayPal, Satispay ecc. sono solo etichette del metodo usato, nessun link |
| Cassa comune | RISPETTATO | assente |
| Confronto alloggi | RISPETTATO | assente |
| Checklist per alcune persone | VIOLATO (parziale) | le checklist possono essere "personali" (solo l'autore): checklists, campo isPrivate |
| Assegnare compiti | VIOLATO | ogni voce di checklist ha un "assegnatario" (TripChecklistEntry.assigneeUid) con filtro per persona |
| Lista "cose da fare" | DA CHIARIRE | le checklist (modelli "Prima di partire", "Prima di uscire di casa") funzionano come liste di cose da fare |
| Elementi privati ovunque (restano note private) | DA CHIARIRE | private: note (ammesse), checklist personali (vedi sopra), spese personali del budget (B7, modulo approvato), budget personale per categoria (1.109.0) |
| Chat | RISPETTATO | assente |
| "Visto da" | RISPETTATO | assente |
| Menzioni | RISPETTATO | assenti |
| Ruoli parziali | RISPETTATO | solo OWNER e TRAVELER |
| Colore per viaggio | RISPETTATO | nessun colore scelto per viaggio |
| Colore per sezione | RISPETTATO | stesso accento, icona diversa |
| Scorciatoie da tastiera | RISPETTATO | nessuna (la rotella e il trascinamento sulla striscia dei giorni non sono scorciatoie) |
| Annulla dopo eliminazione | RISPETTATO | doppia conferma; "annulla" esiste solo per "segna come pagato" del budget (non è un'eliminazione) |
| Blocco con PIN | RISPETTATO | assente |
| Annullare da Audit Trail | RISPETTATO | registro in sola lettura |
| Modalità manutenzione | RISPETTATO | assente |
| Versioni di prova | RISPETTATO | assenti |
| Tragitti nella mappa (solo A->B su Maps, a piedi) | DA CHIARIRE | i percorsi si aprono su Google Maps a piedi (trip_itinerary_leg.dart, travelmode walking); però Mappa e vista Mappa dell'Itinerario disegnano una linea tratteggiata dritta tra le tappe di ogni giorno (trip_map_canvas.dart, polylines): non è un percorso calcolato ma può sembrarlo |
| Viaggi con più destinazioni | RISPETTATO (rinviato) | una destinazione per viaggio |

## Regole
| Regola | Stato | Note |
|---|---|---|
| Tema solo scuro | RISPETTATA | app_theme.dart scuro; tema chiaro solo analizzato |
| Android deprecato, solo web | RISPETTATA | si pubblica solo il web |
| Non è un navigatore: collegamenti a Google Maps | RISPETTATA | AmaterasuLinkOpener.openMaps; vedi la nota sulle linee tra le tappe |
| Audit Trail 21 CFR Part 11 | RISPETTATA | scritto dal server (recordTripAudit), regole: nessuno modifica o elimina, autore, data, prima/dopo; mai note e checklist private; "Utente eliminato" (auditDeletedUser) |
| Contenuti di un account cancellato (spese restano, note si eliminano) | PARZIALE | la cancellazione dal dispositivo elimina profilo, username, foto e segnalazioni; le note dell'utente nei viaggi non vengono eliminate; la pulizia lato server esiste ma non è collegata (AUDIT C4) |
| Costi: evitare i limiti, poi funzione limitata non bloccata, con contributo volontario | PARZIALE | limiti rispettati (foto al tocco con tetto, stop al 429 senza bloccare); manca il contributo volontario |
| Monetizzazione futura | RISPETTATA | nessun pagamento oggi |
| Login: email, Google, Apple, Discord | PARZIALE | email e Google fatti; pulsante Discord presente ma disattivato; Apple assente (non testabile) |
| Info paese da fonti ufficiali, script, fonte e data visibili | RISPETTATA | tool/build_country_info.mjs (Wikidata CC0), fonte e data nella pagina |

## Proposte (nessuna applicata)
1. Violazioni: togliere l'assegnatario dalle voci delle checklist (o
   tenerlo solo come testo) e decidere se le checklist personali restano;
   serve una tua scelta perché tocca dati e regole già in uso.
2. Da chiarire: linee tra le tappe sulla Mappa (toglierle o tenerle come
   "ordine del giorno"); checklist come liste di cose da fare.
3. Essenziali mancanti per la 2.0.0: backup (esportazione dei propri dati
   in un file, che copre anche la porta di conformità art. 20), mappa dei
   ricordi, pagina di presentazione e roadmap pubblica; tutorial a fine
   progetto come deciso.
4. Regole parziali: collegare la pulizia lato server alla cancellazione
   dell'account (note eliminate), contributo volontario, accesso Discord.
5. Correggere i commenti "bozza con dati di esempio" delle pagine
   Itinerario e Mappa.
