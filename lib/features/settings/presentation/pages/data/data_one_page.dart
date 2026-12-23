// "Dati e offline" in una sola pagina come la tavola DatiOffline (sesto
// giro, blocco D): frase d'apertura, viaggi senza rete, connessione,
// sincronizzazione e "Sul dispositivo" con Elimina cache, tutti in vista.
// Riusa le stesse parti delle tre card di prima: nessuna funzione nuova.
// Giro 11 (E2): via Connessione e Sincronizzazione, che non facevano niente.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/widgets/settings/amaterasu_group_label.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

import 'data_connection_page.dart';
import 'data_storage_page.dart';
import 'data_sync_settings_page.dart';

/// The children of the one-page "Dati e offline".
List<Widget> dataOnePageChildren(AppLocalizations l10n) => [
  Text(
    l10n.dataPageIntro,
    key: const Key('data-page-intro'),
    style: const TextStyle(
      color: AmaterasuColors.textMuted,
      fontSize: AmaterasuTextSize.body,
      height: 1.5,
    ),
  ),
  if (amaterasuOfflineEnabled) ...[
    AmaterasuGroupLabel(l10n.dataGroupOffline),
    const DataOfflineTrips(inGroup: true),
  ],
  // Giro 11 (E2): gone with the switch. Wi-Fi only, mobile data, automatic
  // downloads and the sync switch saved a choice nobody read (a browser
  // cannot tell Wi-Fi from mobile data); "sync now", "last sync" and
  // "status" were always off. Firestore keeps the trips in sync by itself.
  if (!amaterasuImpostazioniUnicheEnabled) ...[
    AmaterasuGroupLabel(l10n.dataConnectionSection),
    const DataConnectionPage(),
    AmaterasuGroupLabel(l10n.dataSyncSection),
    const DataSyncSettingsPage(),
  ],
  const DataStoragePage(withTrips: false),
];
