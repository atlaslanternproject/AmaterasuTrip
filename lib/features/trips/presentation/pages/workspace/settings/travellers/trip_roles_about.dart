// I tre ruoli spiegati in parole semplici (giro 14, punto 4): le stesse
// frasi nella pagina Ruoli e in Impostazioni viaggio > Privacy. Seguono la
// tabella unica shared/trip-permissions.json.

import 'package:amaterasutrip/l10n/app_localizations.dart';

/// Organizzatore, Può modificare, Solo lettura: una frase per ruolo.
List<String> tripRolesAbout(AppLocalizations l10n) => [
  l10n.tripRolesAboutOrganizer,
  l10n.tripRolesAboutEditor,
  l10n.tripRolesAboutViewer,
];
