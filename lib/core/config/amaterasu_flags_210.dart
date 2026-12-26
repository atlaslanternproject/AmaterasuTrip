// Interruttori della 2.1.0 (giro 11 Parte 2 e giro 12). Giro 12, D: ACCESI
// di serie per decisione di Yato (pubblicazione 2.1.0 del 24/12/2026); si
// spengono solo con --dart-define=AMATERASU_210=false (lo usa check_all per
// provare anche lo stato spento). Importare sempre amaterasu_flags.dart.

/// Tutte le novità della 2.1.0 insieme.
const bool amaterasu210 = bool.fromEnvironment(
  'AMATERASU_210',
  defaultValue: true,
);

/// G: ruoli Organizzatore / Può modificare / Solo lettura, pagina "Ruoli e
/// privilegi", cambio di ruolo e passaggio dell'Organizzatore. Prima di
/// accenderlo vanno pubblicate le functions e le regole del blocco G
/// (docs/v2.0.0/GIRO11-PARTE2-FATTO.md).
const bool amaterasuRuoliEnabled = amaterasu210;

/// H: "Aggiungi un file" carica foto e PDF nella cartella Drive del viaggio
/// (Spese, Ricordi/<data>, Prenotazioni), solo per l'Organizzatore con la
/// cartella creata dall'app. Nessun file passa da Firebase.
const bool amaterasuDriveCaricaEnabled = amaterasu210;

/// J: inviti leggibili (/invito/giappone-2027-volpe-blu, con approvazione
/// dell'Organizzatore) e link di sola lettura (/vedi/...) senza account.
/// Prima di accenderlo nel sito vero vanno pubblicate le functions del
/// blocco J (docs/v2.0.0/GIRO11-PARTE2-FATTO.md).
const bool amaterasuLinkLeggibiliEnabled = amaterasu210;

/// K: cose saltate (voce Cartella Drive nelle impostazioni del viaggio,
/// Bucket list / Checklist / Note nel PDF, frasi utili e taxi in giapponese).
const bool amaterasuCoseSaltateEnabled = amaterasu210;

/// L: piccoli punti di VERIFICA-168 (saluto dopo mezzanotte, "Alloggi" in
/// Cerca e PDF, "Aggiungi idea", testi di Checklist, Shopping e Trasporti,
/// niente card dei conti con un solo viaggiatore).
const bool amaterasuPiccoli210Enabled = amaterasu210;

/// M: ricontrollo delle tavole (titoli dei passi di "Nuovo …" scritti come
/// domande, come la tavola NuovoFasi).
const bool amaterasuTavole210Enabled = amaterasu210;

/// Giro 12, A: "Ricevuta" nella spesa (aggiungi o togli il link senza
/// modifica da approvare, setBudgetExpenseReceipt).
const bool amaterasuRicevutaModificaEnabled = amaterasu210;

/// Giro 12, B: Drive per tutti (Google Picker con drive.file, "Condividi la
/// cartella" per l'Organizzatore, collegare una cartella solo-link).
const bool amaterasuDrivePerTuttiEnabled = amaterasu210;

/// Giro 12, C: in Privacy la voce "Link, tentativi e file su Drive".
const bool amaterasuPrivacyLinkEnabled = amaterasu210;

/// Giro 19 (2.1.6): nelle schede il file parte quando si salva (non appena
/// scelto) e il suo nome nel Drive segue titolo e data della voce.
const bool amaterasuDriveAlSalvataggioEnabled = amaterasu210;
