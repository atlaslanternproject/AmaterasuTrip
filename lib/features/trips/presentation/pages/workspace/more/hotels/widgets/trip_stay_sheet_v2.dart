// Scheda di un alloggio sul telefono (settimo giro, blocco A): la finestra
// comune delle sezioni con la riga d'azioni comune in fondo, dove sta
// anche Elimina (solo per chi può eliminare). Sulla card non c'è cestino.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/links/amaterasu_link_opener.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_detail_actions.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_info.dart';
import 'package:amaterasutrip/features/trips/stays/models/trip_stay.dart';
import 'trip_stay_info.dart';

Future<void> showTripStaySheetV2(
  BuildContext context,
  TripStay stay, {
  VoidCallback? onEdit,
  VoidCallback? onDelete,
  AmaterasuLaunch? launch,
  List<String> guestNames = const [],
}) {
  final entry = tripStayInfoEntry(context, stay, guestNames: guestNames);
  return showTripSectionInfo(
    context,
    keyPrefix: 'stay',
    entry: entry,
    actions: [
      tripSectionDetailActions(
        context,
        keyPrefix: 'stay',
        entry: entry,
        onEdit: onEdit,
        onDelete: onDelete,
        itinerary: tripStayItineraryButton(stay),
        launch: launch,
      ),
    ],
  );
}
