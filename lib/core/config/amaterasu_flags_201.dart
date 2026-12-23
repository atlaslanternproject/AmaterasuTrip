// Interruttori delle correzioni 2.0.1 (giro 11, 23/12/2026): uno per
// blocco del prompt, accesi con la build normale e spenti con
// --dart-define=AMATERASU_ANTEPRIMA=false (il ritorno alla grafica di prima).
// Importare sempre amaterasu_flags.dart, che riesporta questo file.

import 'amaterasu_flags.dart' show amaterasuPreview;

/// A: "Comprato" è solo il dato salvato; Note e Luoghi salvati scorrono
/// in un'unica area; Luoghi salvati raccoglie sempre i luoghi del viaggio.
const bool amaterasuDatiScorrimentoEnabled = amaterasuPreview;

/// B: un popup alla volta, barra in alto dello stesso colore, azioni del
/// dettaglio su una riga.
const bool amaterasuPopupBarraEnabled = amaterasuPreview;

/// C: Nuovo e Modifica sempre in un popup al centro; spazio comune tra i
/// riquadri.
const bool amaterasuEditorCentraleEnabled = amaterasuPreview;

/// D: Filtri e viste su una riga; l'ordine solo nel pannello Filtri;
/// Elenco davvero compatto.
const bool amaterasuFiltriRigaEnabled = amaterasuPreview;

/// E: una sola card per le impostazioni, voci finte tolte, una sola strada
/// per i Viaggiatori.
const bool amaterasuImpostazioniUnicheEnabled = amaterasuPreview;

/// F: gli ultimi 6 punti del lancio 2.0.0.
const bool amaterasuUltimiSeiEnabled = amaterasuPreview;
