// Itinerario: la conferma prima di eliminare una voce (con le parti dello
// stesso trasporto). Una sola, usata dalla riga, dalla scheda sul telefono
// e dal pannello sul computer (giro 20, S57: Elimina sta nel dettaglio).

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_confirm.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import '../models/trip_itinerary_item.dart';

Future<bool> confirmTripItineraryDelete(
  BuildContext context,
  TripItineraryItem item,
) {
  final l10n = AppLocalizations.of(context)!;
  return confirmAmaterasuAction(
    context,
    title: l10n.itineraryDeleteTitle,
    body: item.part == null
        ? l10n.itineraryDeleteBody(item.title)
        : l10n.itineraryDeleteLegsBody,
    confirmLabel: l10n.itineraryDelete,
    destructive: true,
    icon: Icons.delete_outline_rounded,
    keyPrefix: 'itinerary-delete',
  );
}
