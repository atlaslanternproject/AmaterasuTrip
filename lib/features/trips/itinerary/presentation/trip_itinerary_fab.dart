// "+" dell'Itinerario sul telefono (settimo giro, blocco B): lo stesso "+"
// 60x60 in basso a destra delle altre pagine, al posto di quello in alto.
// Senza date del viaggio non c'è (prima si impostano le date).

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_add_button.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

Widget? tripItineraryFab(
  BuildContext context,
  List<DateTime> days,
  Future<void> Function() onAdd,
) {
  if (!amaterasuPiuFiltriEnabled || days.isEmpty) return null;
  return amaterasuFloatingAdd(
    context,
    keyPrefix: 'itinerary',
    label: AppLocalizations.of(context)!.itineraryAdd,
    onAdd: onAdd,
    adaptive: true,
  );
}
