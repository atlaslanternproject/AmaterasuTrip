# Audit finale verso la 2.0.0 (Giro 9)

Data: 01/12/2026, sulla versione 1.110.0+122. Solo analisi: nessuna
modifica al codice in questo giro. La 2.0.0 NON è stata impostata: serve
il tuo ok esplicito.

## Fonte delle domande
Il "Questionario Amaterasu" (187 domande) e il file release-2-0-0.md non
sono nel progetto né nei messaggi ricevuti (sono citati solo per nome).
L'audit usa quindi le cinque porte di qualità indicate nel prompt
(uniformità UI, sicurezza, manutenibilità, costi, conformità) più la
completezza delle funzioni. Se mi mandi il questionario, rispondo domanda
per domanda con gli stessi dati.

## Esito in breve
| Porta | Stato | In una riga |
|---|---|---|
| Funzioni | A posto | tutte le sezioni del piano costruite; nessuna pagina segnaposto in uso |
| Uniformità UI | Quasi | moduli comuni ovunque; restano colori scritti a mano (143 in 43 file) e 7 date fuori dal formato di Aspetto |
| Sicurezza | Quasi | regole con test (62 casi + suite budget), nessun segreto nel codice; App Check non imposto sulle funzioni, intestazioni CSP assenti |
| Manutenibilità | Da migliorare | check_all verde a ogni rilascio; 73 file sopra 200 righe (molti nei moduli approvati), 34 TODO(audit) |
| Costi | A posto | sotto 5 EUR/mese; foto solo al tocco con limite; API esterne dichiarate |
| Conformità | Da completare | 8 lacune aperte su 10 (termini d'uso, portabilità, verifica OAuth ...) |

## 1. Funzioni (completezza)
A posto:
- Tutte le sezioni previste: alloggi, trasporti, prenotazioni, ristoranti,
  luoghi salvati, note, shopping, checklist, ricordi, bucket list, budget,
  Itinerario, Mappa, Home globale e Home del viaggio per fase (Prima,
  Durante, Dopo), Statistiche, Meteo, Info paese, Esporta, Audit Trail.
- TripPlaceholderPage non è più usata da nessuna pagina (era per
  Itinerario, Mappa e Viaggiatori: costruiti; i viaggiatori stanno nelle
  impostazioni del viaggio).
- Budget 2: punti 1-5, 7, 8 fatti; 6 (più categorie) e 9 (scontrini su
  Drive) rinviati come deciso.
Da fare: rimuovere TripPlaceholderPage (non usata) e, se vuoi, una voce
"Viaggiatori" diretta nel workspace (oggi in Impostazioni del viaggio).

## 2. Uniformità UI
A posto:
- Componenti comuni usati da tutte le sezioni nuove: card, editor, filtri
  (AmaterasuFilterIconButton), stato vuoto (TripSectionEmpty), conferma a
  due tocchi, link, luoghi, foto, Info, "Aggiungi all'itinerario" (unico
  pulsante), striscia dei giorni, testi it/en (check_l10n verde).
- Gruppi di coerenza A-E chiusi (A10 e A8 decisi: vedi PROGRESS).
Non a posto:
- 143 colori scritti a mano in 43 file (regola: token da 3 usi; molti
  compaiono 1-2 volte e sono ammessi, ma vanno ricontrollati file per file).
- 7 date ancora con il formato della lingua invece di quello di Aspetto:
  novità della versione, Conformità, invito, impostazioni viaggiatori,
  card dei viaggi (trip_card_for.dart, 2).
- 8 testi `_t(...)` nel profilo del viaggiatore
  (trip_traveller_profile_edit_page.dart, modulo approvato).
- Titolo MaterialApp "AmaterasuTrip" e web/manifest.json (non autorizzati).
Proposta: un rilascio "rifinitura UI" con le 7 date (AmaterasuDates),
gli 8 testi in l10n e i colori ripetuti come token (aspetto identico).

## 3. Sicurezza
A posto:
- Regole Firestore con test sull'emulatore (sezioni, itinerario, budget
  previsto, budget personale B7.1, feedback, alloggi, metodi di
  pagamento): verdi a ogni rilascio dentro check_all; nessun `if true`.
- Soldi scritti solo dal server (Cloud Functions, regione europe-west1),
  test di parità app/server (16) verdi.
- Tutte le funzioni controllano l'utente (requireVerifiedUid o controllo
  esplicito di request.auth).
- Nessun segreto nel codice: la chiave in main.dart è di prova (zeri);
  quella in android/app/google-services.json è la configurazione pubblica
  di Firebase Android (non un segreto, Android deprecato). .env.local.json
  non è nel repository.
- Spese personali: mai scritte negli elementi condivisi (1.104.2).
Non a posto:
- App Check non è imposto sulle Cloud Functions (enforceAppCheck: 0 usi).
- Intestazioni di sicurezza Web (CSP) assenti nell'hosting (S13).
- Limitazioni delle chiavi API da verificare nella console (S6, S7).
- Vulnerabilità che richiedono versioni maggiori (S3, S4, C12).
- Blocco e2eeRoots ancora nelle regole e cancellazione account lato
  server non collegata (S10, C4).
Proposta: attivare enforceAppCheck sulle funzioni (prima in prova), CSP
nell'hosting, pulizia di e2eeRoots; aggiornamenti maggiori in un ramo a
parte con tutti i test.

## 4. Manutenibilità
A posto:
- check_all verde a ogni rilascio (analisi, test Flutter, traduzioni,
  lint e build delle funzioni, test node, 3 suite con emulatori); suite
  dell'app 809 test.
- Moduli condivisi al posto delle copie (spese collegate, selettore spese,
  saldi personali, pulsante itinerario, giorno predefinito).
Non a posto:
- 73 file sopra 200 righe (su 675). I più grandi sono nei moduli approvati:
  impostazioni viaggiatori (1233), informazioni (1071), gestione (980),
  editor della bucket list (864); poi router (632), budget_api (536),
  budget_create_dialog (527).
- 34 TODO(audit) aperti.
- Il file delle novità ha superato i 50 KB (un test ha richiesto un'attesa
  reale): crescerà ancora.
Proposta: dividere i file approvati più grandi con i file `part` (stesso
comportamento, test prima e dopo) se lo autorizzi; il router in moduli per
area; valutare di tenere nell'app solo le ultime N versioni delle novità.

## 5. Costi
A posto:
- Foto Google solo al tocco, una per luogo, massimo 8 per sessione, stop
  al primo errore 429 (AmaterasuPhotoBudget); Autocomplete con minimo 3
  caratteri e token di sessione; Place Details Essentials quando possibile.
- Meteo e Info paese con cache condivisa o dati nell'app; cambi con
  cache; tutte le API esterne in docs/audit/API-ESTERNE.md.
- Letture una volta all'apertura nelle Home e nelle Statistiche; 16 punti
  con ascolto Firestore, tutti in pagine aperte (nessuno sempre attivo).
Da tenere d'occhio:
- Debiti aperti nella home: una lettura dei rimborsi per ogni spesa
  condivisa all'apertura (cresce con il numero di spese).
- Mappa e Itinerario leggono anche lo shopping (una lettura in più).

## 6. Conformità (docs/audit/CONFORMITA-LACUNE.md)
Risolte: 3 (segnalazioni cancellate con l'account) e 10 (Audit Trail
costruito: da descrivere nell'informativa).
Aperte (da far rivedere a un professionista prima dell'uscita pubblica):
1. Termini d'uso da scrivere e pubblicare.
2. Portabilità (GDPR art. 20): la pagina Esportazione dei dati dice che
   la funzione non c'è ancora.
4. Cookie di reCAPTCHA Enterprise (App Check): verificare e citarli.
5. Telefono e sito presi da Google e salvati: verificare i termini di
   Google Maps Platform.
6. Età minima nei termini.
7. Accordi sul trattamento dei dati con Google e regione di Storage.
8. Base giuridica e registro dei trattamenti.
9. Verifica dell'app OAuth (Drive) per l'uso pubblico.
Da aggiornare: l'informativa per l'Audit Trail, il budget previsto per
categoria e le spese personali collegate alle card.

## Cosa propongo di correggere prima della 2.0.0
1. Rifinitura UI: 7 date con AmaterasuDates, 8 testi in l10n, colori
   ripetuti come token (nessun cambio visibile).
2. Sicurezza: enforceAppCheck sulle funzioni, intestazioni CSP.
3. Conformità: termini d'uso, esportazione dei propri dati, informativa
   aggiornata; le voci legali con un professionista.
4. Pulizia: TripPlaceholderPage e blocco e2eeRoots.
Dopo la 2.0.0: divisione dei file approvati grandi, aggiornamenti maggiori
dei pacchetti, Budget 2 punti 6 e 9.
