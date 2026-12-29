// Interruttori delle funzioni pronte ma in attesa dell'ok del proprietario:
// una riga per funzione, con la data e cosa serve per accenderla. Finché
// sono spenti gli utenti non vedono nulla di diverso. Gli interruttori
// della grafica 2.0.0 stanno in amaterasu_flags_ui.dart (riesportato qui).

export 'amaterasu_flags_ui.dart';
export 'amaterasu_flags_201.dart';
export 'amaterasu_flags_210.dart';
export 'amaterasu_flags_giro20.dart';
export 'amaterasu_flags_visible.dart';

import 'amaterasu_flags_210.dart' show amaterasu210;

/// Interfaccia della 2.0.0: nata come anteprima (15/12/2026), accesa per
/// tutti con il lancio del 22/12/2026. Con
/// `--dart-define=AMATERASU_ANTEPRIMA=false` torna l'interfaccia di prima
/// (piano B di docs/v2.0.0/PIANO-LANCIO.md). Prima, con
/// `flutter run -d chrome --dart-define=AMATERASU_ANTEPRIMA=true` si
/// accendono insieme tutti gli interruttori nuovi della 2.0.0 (grafica,
/// Hikari, Spese v2, avviso di versione, pulizia del dispositivo). Non
/// accende i Collegamenti (servono le regole pubblicate) né Discord.
/// Elenco completo in docs/v2.0.0/ANTEPRIMA.md (file locale).
const bool amaterasuPreview = bool.fromEnvironment(
  'AMATERASU_ANTEPRIMA',
  defaultValue: true,
);

/// Avviso "Nuova versione disponibile" sul sito (14/12/2026).
/// Per accenderlo: ok del proprietario dopo una prova su un rilascio vero
/// (acceso in anteprima, prompt del 15/12 notte).
const bool amaterasuUpdateNoticeEnabled = amaterasuPreview;

/// Accesso con Discord (decisione del 01/12/2026): il pulsante resta
/// nascosto in accesso e registrazione. Per accenderlo: serve un'app
/// Discord nuova per Amaterasu Trip e l'accesso funzionante.
const bool amaterasuDiscordEnabled = false;

/// Pulizia del dispositivo all'uscita e all'eliminazione dell'account
/// (14/12/2026, lib/core/storage/amaterasu_device_wipe.dart). Per
/// accenderla: ok del proprietario (dopo l'uscita si azzerano le viste
/// ricordate e le ricerche recenti sul dispositivo; accesa in anteprima).
const bool amaterasuDeviceWipeEnabled = amaterasuPreview;

/// Mascotte Hikari (ok del 10/12/2026) nei popup, negli errori, nelle
/// sezioni vuote, in Cerca, nelle Novità e nella Home del viaggio. Per
/// accenderla: ok del proprietario dopo averla vista (accesa in anteprima).
const bool amaterasuMascotEnabled = amaterasuPreview;

/// Collegamenti tra sezioni (prompt del 14/12/2026): gruppo "Dalla bucket
/// list" in Ristoranti e Luoghi salvati, "Già in…" / "Trasforma in…" sulla
/// card della bucket list, "Aggiungi a Shopping" nelle checklist. Per
/// accenderli: regole di Firestore pubblicate e ok del proprietario. Giro
/// 11, I: le regole sono nella 2.0.0 pubblicata; acceso solo con le novità
/// 2.1.0 (anteprima), spento nel sito vero finché Yato non lo vede.
const bool amaterasuSectionLinksEnabled = amaterasu210;

/// Spese v2 (prompt del 11/12/2026): nuova sezione Spese costruita accanto
/// a quella attuale. Per accenderla: ok del proprietario (accesa in
/// anteprima).
const bool amaterasuSpeseV2Enabled = amaterasuPreview;
