# Report dei collegamenti tra sezioni (prompt del 14/12/2026)

Branch feature/collegamenti (dal branch feature/mascotte-spiegazioni).
Niente push, niente deploy. Le novità sono dietro l'interruttore
amaterasuSectionLinksEnabled in lib/core/config/amaterasu_flags.dart,
spento: oggi gli utenti non vedono nulla di diverso.

| Punto | Versione | Controlli |
|---|---|---|
| 1 Bucket list -> Ristoranti / Luoghi salvati | 1.124.0+141 | verdi |
| 2 Checklist -> Shopping | 1.125.0+142 | verdi |
| B3 Barra in basso: ripremere la voce riporta alla sua pagina | 1.125.1+143 | verdi (vedi sotto) |

## Collegamento (stesso principio delle spese collegate)
Modulo comune TripSectionOrigin
(lib/features/trips/sections/models/trip_section_origin.dart): campi
piatti originSection ('bucketList' o 'checklists'), originId e, per le
checklist, originParentId (la lista). È solo un riferimento: l'elemento
di partenza non cambia mai.

## 1. Bucket list -> Ristoranti e Luoghi salvati
- Criterio: se il nome o la categoria personalizzata dell'attività
  contiene parole di cibo (ristorante, trattoria, bar, caffè, ramen,
  sushi, izakaya, gelato, pub...) va in Ristoranti; altrimenti, se il
  tipo della bucket list è attrazione, zona o città va in Luoghi
  salvati; negli altri casi (esperienza, evento, altro) non va da sola da
  nessuna parte e la sezione la scegli tu dal pulsante "Trasforma in…".
- In Ristoranti e Luoghi salvati, in alto, il gruppo "Dalla bucket list":
  riferimenti (nome e città letti dall'attività, quindi sempre
  aggiornati) con "Trasforma in ristorante" / "Trasforma in luogo". Il
  pulsante apre l'editor della sezione già compilato (nome, luogo Google
  con coordinate, link, note; per i luoghi la città come zona e la
  categoria "da vedere"); salvando nasce la scheda con il collegamento.
  Le attività già trasformate spariscono dal gruppo.
- Bucket list (tuo ok: un pulsante e un'etichetta): sulla card compare
  "Già in Ristoranti" / "Già in Luoghi salvati" con "Vai a…" (apre la
  sezione ed evidenzia la scheda), altrimenti "Trasforma in…" con la
  scelta della sezione (prima quella proposta dal criterio). Nessun
  campo, dato o regola della bucket list è cambiato.
- Letture: attività e schede lette una volta per pagina, solo a
  interruttore acceso.

## 2. Checklist -> Shopping
Accanto a ogni voce: icona "Aggiungi a Shopping". Apre l'editor di
Shopping già compilato con il testo della voce (con "(x2)" se c'è una
quantità) e i suoi link; salvando nasce l'articolo collegato. La voce
poi mostra "In Shopping" e il tocco apre Shopping con l'articolo
evidenziato. Da Shopping restano "Crea spesa" / "Collega spesa" come ora.
Niente creazione automatica.

## Regole di Firestore (cambiate, NON pubblicate)
Nuova funzione sectionOrigin: originSection solo 'bucketList' o
'checklists', id con lettere, numeri, _ e - (max 200), originSection e
originId sempre insieme. Ammessi originSection e originId su ristoranti
e luoghi salvati, più originParentId sugli articoli di Shopping.
Impatto: le app già pubblicate non scrivono questi campi, quindi per
loro non cambia nulla; senza pubblicare le regole, con l'interruttore
acceso il salvataggio di una scheda "trasformata" verrebbe rifiutato.
Ordine giusto: prima pubblicare le regole, poi accendere l'interruttore.
Test: rules-tests/sections/section-origin.test.mjs (tutte le regole
delle sezioni verdi, 92 test).

## Moduli approvati toccati
- Bucket list: solo la riga di stato sulla card (spenta).
- Nient'altro: budget, alloggi, impostazioni e gestione viaggio non
  toccati in questo blocco.

## Da provare a mano (con l'interruttore acceso e le regole pubblicate)
1. Bucket list: un'attività "Ichiran Ramen" -> in Ristoranti compare nel
   gruppo "Dalla bucket list"; "Trasforma in ristorante", salva: la
   scheda nasce con nome e luogo, l'attività sparisce dal gruppo.
2. Sulla card della bucket list: "Già in Ristoranti" -> "Vai a…" apre
   Ristoranti con la scheda evidenziata.
3. Un'attività di tipo "esperienza" senza parole di cibo: sulla card
   "Trasforma in…" offre entrambe le sezioni.
4. Checklist: icona carrello su una voce -> salva -> la voce mostra
   "In Shopping"; il tocco apre Shopping con l'articolo evidenziato.
5. Dall'articolo nato dalla checklist: "Crea spesa" funziona come prima.

## B3. Barra in basso del viaggio (dal prompt precedente)
Ripremere Itinerario, Bucket list o Altro mentre sei dentro quella voce
riporta alla sua pagina principale (es. da Hotel e alloggi alla lista di
"Altro"). Prima non succedeva nulla. Non è dietro un interruttore perché
è una correzione che avevi chiesto. Test:
test/features/trips/workspace/trip_workspace_bottom_bar_test.dart.
Prova: Altro > Hotel e alloggi > tocca di nuovo "Altro": torni alla lista.
