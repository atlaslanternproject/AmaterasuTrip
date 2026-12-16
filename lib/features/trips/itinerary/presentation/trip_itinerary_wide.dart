// Itinerario sul computer (tavola ItinComputer, blocco E): elenco dei
// giorni a sinistra, il giorno scelto al centro e, se c'è spazio, la mappa
// di quel giorno a destra.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/features/trips/map/trip_map_point.dart';
import 'package:amaterasutrip/features/trips/map/trip_map_view.dart';
import '../models/trip_itinerary_day_memory.dart';
import '../models/trip_itinerary_item.dart';
import 'trip_itinerary_day_content.dart';
import 'trip_itinerary_day_map.dart';
import 'trip_itinerary_day_view.dart';
import 'trip_itinerary_line.dart';

/// Larghezza da cui il giorno ha accanto l'elenco dei giorni.
const double tripItineraryWideMin = 1100;

/// Larghezza da cui c'è anche la mappa del giorno.
const double tripItineraryMapColumnMin = 1400;

class TripItineraryWide extends StatelessWidget {
  const TripItineraryWide({
    super.key,
    required this.tripId,
    required this.all,
    required this.shown,
    required this.days,
    required this.points,
    required this.actions,
    required this.filtered,
    required this.onReorder,
    required this.onOpenDay,
  });

  final String tripId;
  final List<TripItineraryItem> all, shown;
  final List<DateTime> days;
  final List<TripMapPoint> points;
  final TripItineraryActions actions;
  final bool filtered;
  final ValueChanged<List<TripItineraryItem>> onReorder;
  final ValueChanged<DateTime> onOpenDay;

  @override
  Widget build(BuildContext context) {
    final day = TripItineraryDayMemory.pick(tripId, days, DateTime.now());
    final dayPoints = tripItineraryPointsOfDay(points, day);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 340,
          child: TripItineraryLine(
            all: all,
            days: days,
            sleepOf: actions.sleepOf ?? (_) => null,
            transitOf: actions.transitOf,
            onOpenDay: onOpenDay,
          ),
        ),
        Expanded(
          child: TripItineraryDayView(
            key: ValueKey(day),
            tripId: tripId,
            all: all,
            shown: shown,
            days: days,
            actions: actions,
            filtered: filtered,
            onReorder: onReorder,
          ),
        ),
        if (MediaQuery.sizeOf(context).width >= tripItineraryMapColumnMin)
          SizedBox(
            width: 380,
            child: TripMapView(
              key: const Key('itinerary-wide-map'),
              tripId: tripId,
              points: dayPoints,
              routes: tripMapRoutes(dayPoints),
            ),
          ),
      ],
    );
  }
}
