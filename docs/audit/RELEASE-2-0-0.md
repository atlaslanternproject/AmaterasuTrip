# Amaterasu Trip 2.0.0: base definitiva (aggiornata 01/12/2026)

Obiettivo: 2.0.0 = base completa e stabile. Dopo restano solo cose "in piu'" (2.x) e correzioni di bug (2.0.x).

## REGOLA DI VERSIONAMENTO
La 2.0.0 la approva SOLO l'utente con un ok esplicito. Fino ad allora solo 1.x. L'audit non e' l'autorizzazione.

## Porte di qualita' (tutte da superare)
1. Uniformita' UI: componenti condivisi identici, username ovunque, nessun colore scritto a mano, it/en completi.
2. Sicurezza: pulizia dati alla cancellazione account, chiavi Firebase limitate, CSP, regole Firestore con test, nessun dato sensibile.
3. Manutenibilita': file piccoli, check_all verde, documentazione aggiornata.
4. Costi: Firebase + Google Cloud sotto 5 euro al mese (idealmente 0); quote giornaliere e avvisi di budget. Dominio ed email personalizzata sono costi a parte (fino a ~10 EUR/mese).
5. Prove vere: piu' account (proprietario, viaggiatore, ex membro), telefono e computer, italiano e inglese; test di cancellazione account e viaggio; backup prima del rilascio.
6. Nessun bug noto aperto con priorita' alta.
7. Audit finale con le decisioni del Questionario (DECISIONI-QUESTIONARIO.md): verificare che ogni decisione "Essenziale", "No" e "Regola" sia rispettata.
8. Conformita': termini d'uso; esportazione dei propri dati (art. 20); feedback cancellati con l'account; parere su reCAPTCHA/cookie; termini Google Maps sui dati salvati; eta' minima; DPA Google e regione Cloud Storage; base giuridica e registro dei trattamenti; verifica OAuth di Drive; Audit Trail nell'informativa. Revisione di un professionista prima del rilascio.
9. Approvazione dell'utente (vedi regola di versionamento).

## Dominio e database
Dominio personalizzato (Aruba, solo dominio, .it) collegato a Firebase Hosting: in valutazione. Database: si resta su Firestore.

## Dopo il rilascio (esempi 2.x)
Importa conferma e compila (modo in piu'), condivisione in sola lettura, voto esteso ad altre sezioni, allegati su Drive, commenti, checklist ricorrenti, piatti da provare, offline da valutare.
