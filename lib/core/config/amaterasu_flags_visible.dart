// Interruttori dei cambi visibili della 2.0.0 (passo 6, giro del
// 15/12/2026): uno per punto, così se ne spegne uno senza buttare il resto.
// Tutti spenti di serie e accesi insieme dall'anteprima (amaterasuPreview).
// Importare sempre amaterasu_flags.dart, che riesporta questo file.

import 'amaterasu_flags.dart' show amaterasuPreview;

/// 6a: titoli di pagina e nomi nelle card col font serif incluso (Noto
/// Serif, OFL, in assets/fonts).
const bool amaterasuSerifTitlesEnabled = amaterasuPreview;

/// 6b: testo scuro sui pulsanti pieni arancio (contrasto almeno 4,5:1).
const bool amaterasuReadableButtonsEnabled = amaterasuPreview;

/// 6c: icone nella versione "rounded" (quella piena solo per la voce
/// attiva della navigazione).
const bool amaterasuRoundedIconsEnabled = amaterasuPreview;

/// 6d: pannello "Aggiungi" a strade (Cerca su Google Maps / Inserisci a
/// mano) nelle sezioni che cercano luoghi.
const bool amaterasuAddChoicesEnabled = amaterasuPreview;

/// 6e: editor con etichetta sopra il campo e "Salva" a tutta larghezza.
const bool amaterasuEditorLayoutEnabled = amaterasuPreview;

/// 6f e 6n: pillole informative e di stato nelle card (sezioni e bucket
/// list).
const bool amaterasuCardPillsEnabled = amaterasuPreview;

/// 6g: interruttore Card / Elenco nell'intestazione.
const bool amaterasuHeaderViewSwitchEnabled = amaterasuPreview;

/// 6h e 6k: "Altro" a griglia con i tre gruppi (approvato; si accende
/// insieme al resto).
const bool amaterasuMoreGridEnabled = amaterasuPreview;

/// 6i: piccola fiamma sopra la voce attiva della barra in basso.
const bool amaterasuNavFlameEnabled = amaterasuPreview;

/// 6j e 6t: barra del viaggio per fase (Prima / Durante / Dopo).
const bool amaterasuPhaseNavigationEnabled = amaterasuPreview;

/// 6l e 6x: "Nuovo" a passi (card al centro con avanzamento).
const bool amaterasuStepperEditorsEnabled = amaterasuPreview;

/// 6m: prezzi in parole o importi, mai "€€".
const bool amaterasuPriceWordsEnabled = amaterasuPreview;

/// 6o: errori e conferme con Hikari sopra la card che respira.
const bool amaterasuHikariPopupsEnabled = amaterasuPreview;

/// 6q: avvisi brevi con Hikari e barra che si svuota.
const bool amaterasuHikariToastEnabled = amaterasuPreview;

/// 6r e 6z: barra laterale del viaggio con parte alta ferma, gruppi che
/// scorrono e username in fondo.
const bool amaterasuTripSideBarEnabled = amaterasuPreview;

/// 6s e 6v: intestazione e "Aggiungi" unici in ogni pagina.
const bool amaterasuPageHeaderEnabled = amaterasuPreview;

/// 6u: ritaglia e zoom prima di caricare un'immagine.
const bool amaterasuImageCropEnabled = amaterasuPreview;

/// 6w: computer, pannello "info" a destra al tocco di una card.
const bool amaterasuInfoPanelEnabled = amaterasuPreview;

/// 6y: Impostazioni riordinate (niente profilo nel viaggio, gruppo
/// "Sul dispositivo").
const bool amaterasuSettingsTidyEnabled = amaterasuPreview;

/// Fondamenta 2.0.0 (15/12/2026 notte), decisione 1: ogni pagina in una
/// colonna centrata con la larghezza del suo tipo (AmaterasuPageFrame).
const bool amaterasuPageColumnEnabled = amaterasuPreview;

/// Decisione 2: logo trasparente dentro l'app (mai il quadrato nero).
const bool amaterasuTransparentLogoEnabled = amaterasuPreview;

/// Decisione 7: card comuni (AmaterasuCardSurface) con lo stile delle
/// tavole: stessi bordi, raggi, spazi e ombre ovunque.
const bool amaterasuCommonCardsEnabled = amaterasuPreview;

/// Blocco B: Accedi e Registrati come le tavole (Google sopra, "oppure",
/// card stretta centrata, logo trasparente).
const bool amaterasuAuthV2Enabled = amaterasuPreview;

/// Decisione 3: nuovo viaggio a 4 passi (NuovoViaggio1-4) con
/// AmaterasuStepper, copertine pronte e città in più.
const bool amaterasuNewTripStepsEnabled = amaterasuPreview;

/// Blocco B: "I miei viaggi" come la tavola Viaggi (gruppi In corso e
/// prossimi / Conclusi / Archivio, Card / Elenco, Filtri standard).
const bool amaterasuTripsListV2Enabled = amaterasuPreview;

/// Blocco B: Home globale come la tavola Main (saluto per ora del giorno,
/// card "Prossimo viaggio" con i giorni alla partenza, "Gli altri viaggi").
const bool amaterasuHomeV2Enabled = amaterasuPreview;

/// Blocco C: viaggio per fasi come le tavole (TripHome, TripDurante,
/// TripDopo, DuranteAggiungi, DopoChiusura, Altro).
const bool amaterasuPhasesV2Enabled = amaterasuPreview;

/// Blocco D: sezioni come le tavole (Sezione, PopAggiungi, Alloggi,
/// Trasporti, Prenotazioni, Note, Ricordi, Checklist, Shopping...).
const bool amaterasuSectionsV2Enabled = amaterasuPreview;

/// Decisione 18 "Da approvare" (interruttore separato): inviti leggibili,
/// ospiti, Info paese ampliata, note automatiche.
const bool amaterasuToApproveEnabled = amaterasuPreview;

/// Blocco E: Itinerario e Mappa come le tavole (ItinGiorni, ItinLinea,
/// ItinMappa, ItinComputer, MappaSezione).
const bool amaterasuItineraryV2Enabled = amaterasuPreview;

/// Blocco F: Strumenti come le tavole (Converti, Statistiche, Meteo, Info
/// paese, Ricerca, Audit Trail, Aggiungi al calendario, Esporta).
const bool amaterasuToolsV2Enabled = amaterasuPreview;

/// Blocco G: Impostazioni come le tavole (Impostazioni, Aspetto con
/// anteprima e Annulla/Conferma, Accessibilità, Lingua, Informazioni).
const bool amaterasuSettingsV2Enabled = amaterasuPreview;

/// Blocco J: suggerimenti di Hikari alla prima apertura di ogni schermata
/// (si spengono e si rivedono da Impostazioni > Aspetto).
const bool amaterasuTipsEnabled = amaterasuPreview;

/// Correzioni del 16/12 (blocco A): un solo fondo #1A0B08 da bordo a
/// bordo, larghezze e spazi uguali per le pagine dello stesso tipo.
const bool amaterasuSpacesV2Enabled = amaterasuPreview;

/// Correzioni del 16/12 (blocco B): un solo popup al centro, come quelli
/// di Lucien, con Hikari grande che esce dal bordo alto e il suo fumetto.
const bool amaterasuLucienPopupsEnabled = amaterasuPreview;

/// Correzioni del 16/12 (blocco C): la scheda di un elemento "stile Duel
/// Links" (pannello a destra sul computer, pagina intera sul telefono con
/// la freccia ›); niente più cerchio (i) nelle card.
const bool amaterasuInfoSheetEnabled = amaterasuPreview;

/// Correzioni del 16/12 (blocco E): dati del viaggio più sensati (notti in
/// volo, avviso "a piedi" solo tra luoghi vicini, check-in con la data,
/// scali nella stessa tratta, andata e ritorno separati).
const bool amaterasuTripDataV2Enabled = amaterasuPreview;

/// Correzioni del 16/12 (blocco F): "Incolla una conferma" con i 5 passi di
/// Hikari, un esempio, il pulsante Incolla (appunti) e "Carica un PDF" letto
/// solo nel browser.
const bool amaterasuPasteV2Enabled = amaterasuPreview;

/// Correzioni del 16/12, giro 2 (blocco A): pannello info unico e mai vuoto
/// (primo elemento già scelto), più largo, azioni in una riga, segnaposto
/// grande, in tutte le sezioni a elenco.
const bool amaterasuInfoPanelV2Enabled = amaterasuPreview;

/// Correzioni del 16/12, giro 2 (blocco B): Spese come le tavole (SpeseHome,
/// SpeseConti, SpeseComputer): situazione in due riquadri, Conti in una
/// pagina a parte, budget per categoria, spese per giorno.
const bool amaterasuSpeseMockupEnabled = amaterasuPreview;

/// Correzioni del 16/12, giro 2 (blocco C): Shopping senza "Aggiungi
/// all'itinerario" (Apri in Maps), niente riquadro "tutte le notti coperte",
/// titolo dei popup sotto Hikari.
const bool amaterasuRitocchiEnabled = amaterasuPreview;

/// Correzioni del 16/12, giro 2 (blocco D): Hikari nelle finestre dei moduli
/// approvati (AmaterasuDialogFrame), "Scrivi ELIMINA" per l'account, pagine
/// delle impostazioni come le tavole.
const bool amaterasuModuliApprovati2Enabled = amaterasuPreview;

/// Terzo giro (16/12, blocco A): Viaggiatori come la tavola
/// ImpViaggioViaggiatori ("N nel viaggio", invito in fondo) con il pannello
/// info su computer.
const bool amaterasuViaggiatoriV2Enabled = amaterasuPreview;

/// Terzo giro (16/12, blocco B): Conformità come la tavola, tabella con
/// Sì / In parte / Non serve e i dettagli con le fonti sotto.
const bool amaterasuConformitaV2Enabled = amaterasuPreview;

/// Terzo giro (16/12, blocco C): nel report del viaggio il costo previsto
/// e la spesa collegata di ogni voce, con il totale per sezione (solo dati,
/// aspetto del report invariato).
const bool amaterasuReportCostiEnabled = amaterasuPreview;

/// Terzo giro (16/12, blocco D): in Esporta dati il link al Report spese
/// di ogni viaggio (niente CSV nuovo).
const bool amaterasuEsportaReportEnabled = amaterasuPreview;

/// Terzo giro (16/12, blocco D): Supporto come la tavola (domande frequenti
/// per gruppi, ricerca, Scrivici). Testi approvati il 16/12 (quarto giro):
/// acceso in anteprima, spento con gli interruttori di serie.
const bool amaterasuSupportoFaqEnabled = amaterasuPreview;

/// Terzo giro (16/12, blocco E): riga "Hai speso X · gruppo Y" nelle Spese,
/// dal riepilogo scritto dal server (function non ancora pubblicata: finché
/// manca la riga non compare).
const bool amaterasuSpeseTotaleEnabled = amaterasuPreview;

/// Terzo giro (16/12, blocco F): copia dei dati sul dispositivo (solo web),
/// cancellata all'uscita, e i viaggi scaricati in Dati offline.
const bool amaterasuOfflineEnabled = amaterasuPreview;

/// Quinto giro (16/12, blocco A, soldi): media al giorno sui giorni del
/// viaggio, due nomi chiari per "la mia parte", "di cui già restituito"
/// dal riepilogo del server e "come si arriva a questo numero".
const bool amaterasuSoldiEnabled = amaterasuPreview;

/// Quinto giro (16/12, blocco B): correzioni dei bug gravi (Bucket list e
/// Spese senza caricamenti infiniti, giorno della settimana una volta sola,
/// semantica accesa: basta un tocco) e Profilo con solo username e bio.
const bool amaterasuBugPrivacyEnabled = amaterasuPreview;

/// Quinto giro (16/12, blocco C): formattatori comuni (date "ven 13 ago",
/// soldi "6.120 €") e parole del glossario (Registro modifiche, Bucket
/// list, Conti, niente "UTC").
const bool amaterasuFormattatoriEnabled = amaterasuPreview;

/// Quinto giro (16/12, blocco D): un solo popup al centro (Filtri compresi),
/// passaggio tra le pagine senza due pagine sovrapposte.
const bool amaterasuPopupUnicoEnabled = amaterasuPreview;

/// Quinto giro, scelta 1: giro di benvenuto alla prima apertura (4-5
/// schermate con Hikari) al posto dei suggerimenti su ogni pagina.
const bool amaterasuGiroBenvenutoEnabled = amaterasuPreview;

/// Quinto giro, blocco E: pagine a elenco con il kit comune
/// (AmaterasuListPage): errore nel riquadro comune con Riprova, attesa lunga
/// spiegata, stessa intestazione e stessi margini.
const bool amaterasuKitPaginaEnabled = amaterasuPreview;

/// Quinto giro, blocco F: il voto SS/S/A/B con la pillola comune
/// (AmaterasuVoto), un tono per livello, nelle card delle sezioni.
const bool amaterasuCardAzioniEnabled = amaterasuPreview;

/// Quinto giro, blocco G: Spese come le tavole (riquadri del cruscotto a
/// tutta larghezza sul telefono, "0 €" con la valuta, niente freccia orfana
/// nel dettaglio).
const bool amaterasuSpeseTavoleEnabled = amaterasuPreview;

/// Quinto giro, scelta 2: copertina compatta nella Home del viaggio (240
/// invece di 410, periodo scritto come "13 – 20 ago").
const bool amaterasuCopertinaCompattaEnabled = amaterasuPreview;

/// Quinto giro, scelta 3: "Altro" a griglia di riquadri (icona e nome, 3
/// per riga sul telefono, fino a 6 sul computer), divisi nei tre gruppi.
const bool amaterasuAltroGrigliaEnabled = amaterasuPreview;

/// Quinto giro, scelta 4: "Esporta" unico (una sola voce in Altro che
/// raccoglie report, calendario ed esportazione).
const bool amaterasuEsportaUnicoEnabled = amaterasuPreview;

/// Quinto giro, blocco I: Accedi e Registrati con i campi riconosciuti dai
/// gestori di password (autofill), tastiera email e Invio che va avanti o
/// conferma.
const bool amaterasuAccessoResiduiEnabled = amaterasuPreview;

/// Sesto giro, blocco A (verifica dei 130 punti): piccole correzioni che si
/// vedono (spunta dell'informativa in Registrati con i campi mancanti per
/// nome, forza della password, informativa in Accedi, note automatiche
/// anche senza note).
const bool amaterasuVerificaEnabled = amaterasuPreview;

/// Sesto giro (richiesta dell'utente): font per la dislessia Lexend, come
/// AtlasLantern, al posto di Atkinson Hyperlegible.
const bool amaterasuLexendEnabled = amaterasuPreview;

/// The family used by "Font per la dislessia".
const String amaterasuDyslexiaFont = amaterasuLexendEnabled
    ? 'Lexend'
    : 'AtkinsonHyperlegible';

/// Sesto giro, blocco B (G13): Shopping con i link uguali una volta sola,
/// il conto "4 × 28,47 € = 113,88 €" sulla spesa collegata, "Comprato"
/// come pulsante e stato "Comprato" quando c'è una spesa collegata.
const bool amaterasuShoppingV2Enabled = amaterasuPreview;

/// Sesto giro, blocco C (G16): Itinerario su computer come la tavola
/// ItinComputer (giorni, giorno scelto, mappa del giorno; la scheda della
/// tappa prende il posto della mappa, con "Torna alla mappa").
const bool amaterasuItinerarioComputerEnabled = amaterasuPreview;

/// Sesto giro, blocco D: Impostazioni come le tavole (Tema in Aspetto
/// senza "Dimensione del testo", Dati e offline in una pagina, "Supporto",
/// titoli dei gruppi uguali ovunque, icone in quadrati pieni, Account nel
/// gruppo del profilo).
const bool amaterasuImpostazioniTavoleEnabled = amaterasuPreview;

/// Sesto giro, blocco E (decisioni 2 e 3): in "I miei viaggi" la card del
/// viaggio è la stessa della Home (copertina grande, nome, date,
/// viaggiatori, giorni mancanti) e l'errore di caricamento è quello comune
/// con Hikari; nella Home "Gli altri viaggi" ha il suo stato vuoto.
const bool amaterasuViaggiCardEnabled = amaterasuPreview;

/// Sesto giro, blocco F: correzioni piccole della verifica dei 130 punti
/// (nome del viaggio in Altro, Continua pieno, cambio della BCE con la data
/// leggibile, nomi degli hotel non in maiuscolo, voce attiva della barra).
const bool amaterasuAncoraDaFareEnabled = amaterasuPreview;

/// Settimo giro, blocco A (decisioni 1 e 2 del 16/12): Bucket list, Alloggi
/// e Spese allineati alle tavole nuove (intestazione e "+" comuni, Filtri e
/// vista sulla stessa riga, card corta con le azioni in fondo, Elimina solo
/// nella scheda, voto comune). Calcoli, dati e funzioni non cambiano.
const bool amaterasuModuliAllineatiEnabled = amaterasuPreview;

/// Settimo giro, blocco B: "+" e Filtri uguali in tutte le pagine a elenco
/// (Spese, Mappa, Meteo, Alloggi nel kit; un solo "Aggiungi" negli stati
/// vuoti: resta il "+" comune).
const bool amaterasuPiuFiltriEnabled = amaterasuPreview;

/// Settimo giro, blocco C: freccia indietro, titolo, Filtri e card partono
/// dallo stesso bordo (16 px dalla colonna della pagina) su telefono e
/// computer; un solo sfondo.
const bool amaterasuMarginiEnabled = amaterasuPreview;

/// Settimo giro, blocco D: Home sul computer a due colonne (prossimo
/// viaggio e altri viaggi a sinistra, "Cosa manca" a destra) e una riga di
/// Hikari quando non ci sono altri viaggi.
const bool amaterasuHomeComputerEnabled = amaterasuPreview;

/// Settimo giro, blocco E: titoli dei gruppi in MAIUSCOLO con lo stesso
/// stile ovunque (Altro, Impostazioni del viaggio, FAQ) e nomi degli hotel
/// con le iniziali maiuscole a schermo (i dati salvati non cambiano).
const bool amaterasuTitoliNomiEnabled = amaterasuPreview;

/// Settimo giro, blocco F: i piccoli punti rimasti di VERIFICA-130 (barra
/// laterale, Statistiche, Meteo, cambi, ricerca di Altro, testi e stili).
const bool amaterasuPiccoliEnabled = amaterasuPreview;

/// Ottavo giro, blocco A (G1): Nuovo viaggio nel popup al centro con
/// Hikari, un solo calendario per partenza e ritorno, destinazione cercata
/// dentro i passi (o scritta a mano se Google non risponde) e una riga che
/// dice cosa manca sotto "Avanti".
const bool amaterasuNuovoViaggioEnabled = amaterasuPreview;

/// Ottavo giro, blocco B (G2): con qualsiasi errore di Google Maps (anche
/// la chiave rifiutata per l'indirizzo) al posto della mappa compare
/// sempre lo stato con Hikari, in Itinerario, Mappa e Scegli destinazione.
const bool amaterasuMappaRipiegoEnabled = amaterasuPreview;

/// Ottavo giro, blocco C (G3): Registro modifiche in frasi italiane, mai
/// identificativi né nomi dei campi; modifiche avanti e indietro dello
/// stesso minuto unite; dice cosa era l'elemento; data una volta sola;
/// solo la pillola Filtri.
const bool amaterasuRegistroLeggibileEnabled = amaterasuPreview;

/// Ottavo giro, blocco D (G6, G7): Nuovo alloggio a passi (Luogo > Date >
/// Tipo e stato > Dettagli) con Hikari, date proposte dalla prima notte
/// senza alloggio, un solo campo per il posto e niente contatori "0/200".
const bool amaterasuNuovoAlloggioEnabled = amaterasuPreview;

/// Ottavo giro, blocco E (G4, G5, R3): card delle sezioni larghe almeno
/// 360 px sul computer (sotto, una colonna), testi lunghi con i puntini
/// dopo 2 righe e "¥" (o "€") mai da solo a capo.
const bool amaterasuCardStretteEnabled = amaterasuPreview;

/// Ottavo giro, blocco F (G12, R2): con il pannello a destra sul computer
/// la card riassume (nome, date, stato, una riga) e il pannello aggiunge;
/// in Spese il pannello mostra solo la spesa scelta e i totali restano
/// nella pagina.
const bool amaterasuPannelloAggiungeEnabled = amaterasuPreview;

/// Ottavo giro, blocco G (G8-G11): stati coerenti. Note automatiche senza
/// "Nessuna nota", Spese "Tra voi siete in pari" e "Ai fornitori restano
/// da pagare", l'icona giusta per ogni tipo di trasporto nell'Itinerario e
/// "1 comprata" al singolare in Shopping.
const bool amaterasuBugStatiEnabled = amaterasuPreview;

/// Ottavo giro, blocco H (R1): una cosa si dice una volta per schermata.
/// Via i conteggi doppi dei voti, "Tramite" al posto di "Prenotato tramite",
/// l'ordine solo nei Filtri, niente doppioni in Spese, Home e Cerca.
const bool amaterasuUnaVoltaEnabled = amaterasuPreview;

/// Ottavo giro, blocco I: le cose ancora vere della valutazione. Verde di
/// riuscita caldo della palette, sempre e solo lo username (mai l'email),
/// un link per pagina e il "+" di Viaggi uguale alle altre pagine.
const bool amaterasuAncoraVeriEnabled = amaterasuPreview;

/// Ottavo giro, blocco J (G13-G16): Durante e Dopo. Copertina "Concluso"
/// dopo la fine, statistiche con le notti e le città del viaggio, Home
/// aggiornata dopo la Spesa veloce e mappa vuota con Hikari.
const bool amaterasuDuranteDopoEnabled = amaterasuPreview;

/// Ottavo giro, blocco K: altri piccoli punti. Niente "Passo 1 di 1" con un
/// solo passo, il fuso dell'arrivo in "2 ore avanti", l'ora senza "HH:MM"
/// e "1,2 km" con la virgola in Aspetto.
const bool amaterasuPiccoli2Enabled = amaterasuPreview;

/// Ottavo giro, blocco K2: giorni con la data. Le pillole dei giorni
/// mostrano "mer 18 ago" (nel formato di Aspetto), "Tutti" resta, il
/// titolo del giorno ha la data intera e i km a 0 non compaiono.
const bool amaterasuGiorniDataEnabled = amaterasuPreview;

/// Nono giro, blocco A (G8, G14, G15, G18): dati giusti. "Comprato" con una
/// sola regola in Shopping, una sola fonte per i totali di Home, Statistiche
/// e Spese, e le spese fuori dalle date contate con un avviso.
const bool amaterasuDatiGiustiEnabled = amaterasuPreview;

/// Nono giro, blocco B (G17): un viaggio cancellato o senza permesso mostra
/// Hikari con "Questo viaggio non esiste più" e "Torna ai viaggi", anche
/// dai link alle sezioni, mai il sole che gira per sempre.
const bool amaterasuViaggioNonTrovatoEnabled = amaterasuPreview;

/// Nono giro, blocco C (G12, G16): pannelli e mappa. Senza foto niente
/// riquadro vuoto (solo "Mostra foto"), la card riassunto senza indirizzo
/// e la mappa vuota con Hikari al centro e la destinazione sotto.
const bool amaterasuPannelliMappaEnabled = amaterasuPreview;

/// Nono giro, blocco D: cose che uscivano dai bordi. Date della barra
/// laterale su due righe, riga dei giorni che sfuma, risultati del Nuovo
/// viaggio che non coprono la valuta, importi mai a capo da soli, Viaggi
/// allineati al titolo e niente alone scuro sotto il popup.
const bool amaterasuBordiLancioEnabled = amaterasuPreview;

/// Nono giro, blocco E: doppioni che confondono. Durante una sola card
/// "Oggi", un solo nome "Conti" e, sul computer, una sola fila dei giorni
/// nell'Itinerario (la colonna a sinistra, senza le pillole).
const bool amaterasuDoppioniEnabled = amaterasuPreview;

/// Nono giro, blocco F: testi pronti per il lancio. "EUR · euro" in
/// Informazioni, nomi in maiuscolo leggibili anche in Note e nei giorni
/// dell'Itinerario, distanze dei tratti a piedi con la virgola.
const bool amaterasuTestiLancioEnabled = amaterasuPreview;

/// Nono giro, blocco G (punti piccoli per la 2.0.1), un interruttore per
/// punto. Calendario a intervallo in un popup al centro, non a tutto
/// schermo.
const bool amaterasuCalendarioPopupEnabled = amaterasuPreview;

/// Ristoranti: il voto con i quattro pulsanti comuni della Bucket list e
/// la priorità del gruppo, al posto dei chip "SS · 0".
const bool amaterasuVotoRistorantiEnabled = amaterasuPreview;

/// Due link dello stesso sito: "amazon.it · pagina", non "(2)".
const bool amaterasuLinkPaginaEnabled = amaterasuPreview;

/// Home Prima: "idee salvate" invece di "idee in bucket".
const bool amaterasuIdeeBucketEnabled = amaterasuPreview;

/// Itinerario: niente "Senza zona", "Scalo: Dubai", "giorni ancora liberi".
const bool amaterasuParoleItinerarioEnabled = amaterasuPreview;

/// Viaggi: un gruppo filtrato senza viaggi dice perché, non resta vuoto.
const bool amaterasuViaggiGruppoVuotoEnabled = amaterasuPreview;

/// Alloggi vuoto: Hikari al posto dell'icona e un solo "+" per aggiungere.
/// OK di Yato il 22/12/2026 (docs/audit/COERENZA.md, D6).
const bool amaterasuAlloggiVuotoEnabled = amaterasuPreview;

/// Copertina di partenza senza pagoda: una valigia, buona per ogni paese.
const bool amaterasuCopertinaNeutraEnabled = amaterasuPreview;

/// Decimo giro, punto 1: passando da un viaggio a un altro senza ricaricare,
/// ogni sezione riparte con i dati del viaggio nuovo (chiave del viaggio
/// sulla pagina).
const bool amaterasuCambioViaggioEnabled = amaterasuPreview;

/// Decimo giro, punto 2: sul telefono la mappa ha le sue +/- in alto a
/// destra, sotto "Nord in alto", e non finiscono sotto il "+" arancione.
const bool amaterasuZoomMappaEnabled = amaterasuPreview;

/// Decimo giro, punto 3: i link mostrano solo il sito ("amazon.it"), mai
/// codici come "ref=ox_sc..."; più link dello stesso sito si distinguono
/// con parole chiare. L'indirizzo che si apre non cambia.
const bool amaterasuLinkChiariEnabled = amaterasuPreview;
