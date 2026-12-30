// Mappa di un giorno dell'Itinerario (2.1.9): se il giorno non ha luoghi ma
// il viaggio sì, al posto della mappa vuota (che direbbe "Sulla mappa non
// c'è ancora nessun luogo") compare "Nessun luogo in questo giorno".

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/features/trips/map/trip_map_point.dart';
import 'package:amaterasutrip/features/trips/map/trip_map_view.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

class TripItineraryDayMapBox extends StatelessWidget {
  const TripItineraryDayMapBox({
    super.key,
    required this.tripId,
    required this.points,
    required this.tripHasPoints,
    this.mapKey,
  });

  final String tripId;

  /// The pins of the day.
  final List<TripMapPoint> points;

  /// The trip has places on other days.
  final bool tripHasPoints;
  final Key? mapKey;

  @override
  Widget build(BuildContext context) {
    if (points.isEmpty && tripHasPoints) {
      return Center(
        key: const Key('itinerary-map-day-none'),
        child: Padding(
          padding: const EdgeInsets.all(AmaterasuSpacing.lg),
          child: Text(
            AppLocalizations.of(context)!.itineraryMapDayNone,
            textAlign: TextAlign.center,
            style: const TextStyle(color: AmaterasuColors.textSecondary),
          ),
        ),
      );
    }
    return TripMapView(
      key: mapKey,
      tripId: tripId,
      points: points,
      routes: tripMapRoutes(points),
    );
  }
}
