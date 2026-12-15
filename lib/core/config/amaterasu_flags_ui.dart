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

/// Telefono e computer (passo 5a): barra laterale stretta sul tablet e
/// larga sul computer al posto della barra in basso.
const bool amaterasuAdaptiveNavigationEnabled = amaterasuPreview;

/// Cornice comune delle pagine (passo 5b): intestazione fissa e contenuto
/// centrato con la larghezza massima del formato.
const bool amaterasuPageFrameEnabled = amaterasuPreview;

/// Card in griglia da 1, 2 o 3 colonne secondo lo schermo (passo 5c).
const bool amaterasuCardGridEnabled = amaterasuPreview;

/// Editor delle sezioni: a tutto schermo sul telefono, pannello a destra
/// sul computer (passo 5e).
const bool amaterasuSidePanelEditorsEnabled = amaterasuPreview;

/// Popup comuni sempre al centro, anche sul telefono (passo 5f).
const bool amaterasuCentredPopupsEnabled = amaterasuPreview;

/// Mouse e tastiera sul computer (passo 5g): evidenza al passaggio del
/// mouse e scorciatoie (Ctrl/Cmd+K cerca, N aggiunge).
const bool amaterasuDesktopPointerEnabled = amaterasuPreview;

/// Pulsante "Aggiungi" (passo 5h): "+" rotondo sul telefono, pulsante con
/// la parola nell'intestazione sul computer.
const bool amaterasuAdaptiveAddButtonEnabled = amaterasuPreview;
