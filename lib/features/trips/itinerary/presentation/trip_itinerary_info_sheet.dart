// Scheda di una voce dell'Itinerario nel pannello info sul computer (giro
// 2 del 16/12): la scheda comune dei luoghi (TripMapPointSheet) con
// giorno e ora, luogo, stato, la nota intera, il viaggio in corso quella
// notte e il tempo a piedi dalla voce prima (solo tra luoghi vicini).

import 'package:flutter/material.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/itinerary/presentation/trip_itinerary_distance.dart';

import 'package:amaterasutrip/features/trips/map/trip_map_point.dart';
import 'package:amaterasutrip/features/trips/map/trip_map_point_sheet.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_entry.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import '../models/trip_itinerary_item.dart';
import '../models/trip_itinerary_logic.dart';
import '../models/trip_itinerary_walk.dart';
import 'trip_itinerary_actions.dart';
import 'trip_itinerary_delete_confirm.dart';
import 'trip_itinerary_leg.dart';

class TripItineraryInfoSheet extends StatelessWidget {
  const TripItineraryInfoSheet({
    super.key,
    required this.tripId,
    required this.item,
    required this.actions,
    this.previous,
  });

  final String tripId;
  final TripItineraryItem item;
  final TripItineraryActions actions;

  /// The item before on the same day (for the time to get there).
  final TripItineraryItem? previous;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final i = item;
    final before = previous;
    final transit = actions.transitOf?.call(i.day);
    final km = before == null || !tripItineraryShowsLeg(before, i)
        ? null
        : TripItineraryLogic.distanceKm(before.place, i.place);
    return TripMapPointSheet(
      key: Key('itinerary-info-${i.id}'),
      tripId: tripId,
      point: TripMapPoint(
        id: i.id,
        title: i.title,
        place: i.place ?? TripItineraryPlace(name: i.title),
        section: i.section,
        refId: i.refId,
        day: i.day,
        time: i.time,
        status: i.status,
      ),
      note: i.note,
      lines: [
        if (transit != null)
          TripSectionLine(
            Icons.flight_rounded,
            l10n.itineraryLineInTransit(transit),
          ),
        if (km != null)
          TripSectionLine(
            Icons.directions_walk_rounded,
            l10n.itineraryWalkMinutes(
              tripItineraryWalkMinutes(km),
              tripItineraryDistance(context, km, actions.units),
            ),
          ),
      ],
      onEdit: () => actions.onEdit(i),
      onDelete: !actions.canDelete(i)
          ? null
          : () async {
              // Giro 20 (S57): never deleted with one tap.
              if (!amaterasuPuntiMinoriEnabled ||
                  await confirmTripItineraryDelete(context, i)) {
                actions.onDelete(i);
              }
            },
      launch: actions.launch,
    );
  }
}
