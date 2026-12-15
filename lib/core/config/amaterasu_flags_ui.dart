// Interruttori della grafica 2.0.0 (giro del 15/12/2026): tutti spenti di
// serie e accesi insieme dall'anteprima (amaterasuPreview). Spenti, l'app
// resta identica a oggi (lo controllano i test golden in test/golden/).
// Importare sempre amaterasu_flags.dart, che riesporta questo file.

import 'amaterasu_flags.dart' show amaterasuPreview;

/// Tema completo (passo 1e): pulsanti, campi, card, popup, menu e messaggi
/// presi dai token, con l'arancio unico dei pulsanti principali e i valori
/// dei token dove oggi c'è un numero diverso.
const bool amaterasuNewThemeEnabled = amaterasuPreview;

/// Messaggi brevi come avviso al centro (AmaterasuToast) invece della barra
/// in basso (decisione 2 del 15/12/2026).
const bool amaterasuToastMessagesEnabled = amaterasuPreview;

/// Focus da tastiera visibile (contorno arancio) e ordine di tabulazione
/// (passo 4).
const bool amaterasuKeyboardFocusEnabled = amaterasuPreview;
