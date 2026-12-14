// Interruttori delle funzioni pronte ma in attesa dell'ok del proprietario:
// una riga per funzione, con la data e cosa serve per accenderla. Finché
// sono spenti gli utenti non vedono nulla di diverso.

/// Avviso "Nuova versione disponibile" sul sito (14/12/2026).
/// Per accenderlo: ok del proprietario dopo una prova su un rilascio vero.
const bool amaterasuUpdateNoticeEnabled = false;

/// Accesso con Discord (decisione del 01/12/2026): il pulsante resta
/// nascosto in accesso e registrazione. Per accenderlo: serve un'app
/// Discord nuova per Amaterasu Trip e l'accesso funzionante.
const bool amaterasuDiscordEnabled = false;

/// Pulizia del dispositivo all'uscita e all'eliminazione dell'account
/// (14/12/2026, lib/core/storage/amaterasu_device_wipe.dart). Per
/// accenderla: ok del proprietario (dopo l'uscita si azzerano le viste
/// ricordate e le ricerche recenti sul dispositivo).
const bool amaterasuDeviceWipeEnabled = false;

/// Mascotte Hikari (ok del 10/12/2026) nei popup, negli errori, nelle
/// sezioni vuote, in Cerca, nelle Novità e nella Home del viaggio. Per
/// accenderla: ok del proprietario dopo averla vista.
const bool amaterasuMascotEnabled = false;

/// Collegamenti tra sezioni (prompt del 14/12/2026): gruppo "Dalla bucket
/// list" in Ristoranti e Luoghi salvati, "Già in…" / "Trasforma in…" sulla
/// card della bucket list, "Aggiungi a Shopping" nelle checklist. Per
/// accenderli: regole di Firestore pubblicate e ok del proprietario.
const bool amaterasuSectionLinksEnabled = false;
