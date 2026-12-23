# Direttive grafiche (prompt v2)

Valgono per ogni nuova schermata e, dopo l'ok sulla tabella
docs/audit/COERENZA.md, per i moduli approvati. Colori, font e icone
restano quelli attuali (lib/core/theme): i mockup di altre app servono
solo per la struttura, mai per colori, immagini o aspetto. Solo tema
scuro.

## Editor
- Un solo componente per tutti gli editor: sezioni a tendina con icona,
  titolo e freccia; da chiusa ogni sezione mostra una riga di riepilogo
  (es. "13 ago 15:35 → 14 ago 17:35").
- In creazione è aperta solo la sezione essenziale; in modifica restano
  chiuse e si apre quella toccata.
- "Salva" pieno arancio sempre visibile in basso; "Annulla" testuale.
- Un errore apre la sezione che lo contiene e la porta in vista.
- 2.0.1 (giro 11, amaterasuEditorCentraleEnabled): tra due riquadri
  vicini (campi, card, pulsanti) lo spazio lo mette solo
  AmaterasuBlockStack, sempre uguale (12 px); mai spazi a mano. Lo
  controlla il guardiano test/guardians/block_spacing_test.dart.
- 2.1.0 (giro 11, amaterasuTavole210Enabled): in "Nuovo …" a passi la
  riga "Passo N di M" porta una domanda semplice ("Hai già prenotato?"),
  da trip_section_step_questions.dart; i moduli approvati tengono i loro
  titoli. Con il testo grande Indietro e Avanti vanno uno sotto l'altro.

## Popup
- Oggi: telefono = pannello dal basso con barra di trascinamento;
  schermo largo = finestra centrale (showAmaterasuSheet).
- 2.0.0 (interruttore amaterasuCentredPopupsEnabled, giro del 15/12/2026):
  popup comuni sempre al centro, anche sul telefono.
- Editor delle sezioni (interruttore amaterasuSidePanelEditorsEnabled):
  telefono a tutto schermo, tablet finestra centrale, computer pannello
  che entra da destra (showAmaterasuEditorPanel).
- Struttura: icona facoltativa, titolo, testo breve, un pulsante
  principale e uno secondario.
- Azioni distruttive in rosso e con DOPPIA conferma.
- Evitare popup sopra popup: preferire la modifica sul posto.
- 2.0.1 (giro 11, amaterasuPopupBarraEnabled): ciò che si apre da solo
  passa da una coda unica (AmaterasuPopupQueue): prima il giro di
  benvenuto, poi le Novità, poi l'avviso di nuova versione; mai due
  insieme. Chi si iscrive non vede le Novità al primo accesso.
- 2.0.1 (giro 11, amaterasuEditorCentraleEnabled): "Nuovo" e "Modifica"
  sono sempre un popup al centro, anche sul computer (via il pannello di
  lato) e sul telefono (via il tutto schermo), con margini attorno. Anche
  le scelte (valuta, foto, fuso) passano da showAmaterasuChoiceSheet, al
  centro; gli avvisi brevi solo da showAmaterasuMessage. A tutto schermo
  resta solo il biglietto.
- 2.0.1 (giro 11, F6, amaterasuUltimiSeiEnabled): l'avviso breve senza
  pulsante si chiude toccando ovunque, anche sopra la sua card, e il tocco
  arriva comunque alla pagina sotto (non blocca più quel punto).
- Card in griglia: al massimo 2 per riga (card larghe almeno 360 nei 1050
  della pagina); il codice delle 3 colonne, mai raggiunto, è stato tolto.

## Filtri e viste
- 2.0.1 (giro 11, amaterasuFiltriRigaEnabled): una riga sola, "Filtri"
  a sinistra e Card / Elenco a destra (solo icone se i nomi non ci
  stanno). L'ordine si sceglie solo nel pannello Filtri; con filtri attivi
  la pillola dice "Filtri · 2" e Azzera sta nel pannello.
- Elenco = una riga compatta uguale in tutte le sezioni
  (TripSectionListRow): segno, nome, data o zona · stato, ›; si tocca
  tutta e apre la scheda. Card = foto, dettagli e azioni.
- Strumenti della pagina (Cerca, Aggiorna) nel menu ⋮ dell'intestazione
  (AmaterasuPageMenu).

## Impostazioni
- 2.0.1 (giro 11, amaterasuImpostazioniUnicheEnabled): una sola card per
  tutte le impostazioni di app e viaggio (AmaterasuSettingsTile), stile
  "Connessione": icona arancio nel quadrato, titolo crema, sottotitolo
  grigio. Varianti: freccia, interruttore, solo testo, spenta, rossa per
  eliminare. Mai un interruttore finto: una voce che non fa niente si
  toglie. Se una voce non si può usare, il motivo sta nel sottotitolo.
- Viaggiatori ha una sola strada, Altro > Viaggiatori
  (/trips/ID/more/travellers; il vecchio indirizzo rimanda qui).

## Barra in alto
- 2.0.1: un solo AppBarTheme nel tema, del colore della pagina; non
  cambia colore quando la pagina scorre.

## Azioni della scheda
- 2.0.1: griglia ordinata uguale in tutte le sezioni
  (AmaterasuActionGrid): 2 colonne sul telefono, 3 con spazio; la
  principale si allarga se serve, Elimina è l'ultima e mai da sola su
  una riga (sostituisce "Elimina in una riga sua" del settimo giro).

## Pulsanti (quattro tipi in tutta l'app)
- Principale: pieno arancio.
- Secondario: contorno.
- Terziario: solo testo.
- Distruttivo: rosso, solo per eliminare.
- Il "+" per aggiungere: da valutare in tabella se spostarlo in basso.

## Modifica
- Icona matita in alto nella card, sempre nello stesso punto; su
  schermo largo con la parola "Modifica".

## Card
- La foto del luogo in testa alla card RESTA com'è (carosello al tocco,
  vedi tappa 1b punto 7). Mascotte Hikari nei punti elencati in
  CLAUDE.md, sezione Mascotte; niente banner decorativi.
- Icona diversa per ogni sezione, stesso colore di accento.

## Link
- Sempre il modulo lib/core/links/ con il campo "Link utili" della
  bucket list (icona, "Aggiungi un link", rimuovi).

## Crea spesa
- Tipo di spesa a scelta, selettore "Totale / Per persona",
  partecipanti a selezione multipla con lo username accanto alla spunta
  e pulsante "Tutti".

## Filtri
- Resta il componente degli alloggi (un pulsante "Filtri" con conteggio,
  pannello, "Azzera filtri"), uguale in tutte le sezioni.

## Checklist
- Categorie a tendina, ognuna con barra di avanzamento e spunte in
  linea; pulsante "+" per aggiungere.

## Nomi
- Sempre lo username, mai nome completo né iniziali.

## Home del viaggio per fase (piano in docs/design/HOME-VIAGGIO.md)
- Fase scelta dalle date: Prima, Durante, Dopo; dashboard sotto la
  copertina.
- Prima: riquadro numerico con conto alla rovescia (icona sole, nessuna
  illustrazione), prontezza voce per voce, prossime scadenze, meteo,
  spese finora, checklist valigia, debiti aperti.
- Durante: "Oggi" in ordine di orario, prossimo evento, meteo, ora
  locale, spese di oggi, numeri di emergenza, pulsanti rapidi (aggiungi
  spesa).
- Dopo: statistiche (tre numeri, ciambella delle spese per categoria),
  conti da saldare, link ai ricordi, PDF.
- Nessun tema legato alla destinazione.
