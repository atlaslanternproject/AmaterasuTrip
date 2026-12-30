// Segnaposto dell'Itinerario: nell'ordine vero di ogni giorno, numerati
// come le card. 2.1.9: un alloggio ha un segnaposto per ogni giorno in cui
// compare (anche il giorno del check-out); nella vista "Tutti" uno solo.

import 'package:amaterasutrip/features/trips/map/trip_map_point.dart';
import '../models/trip_itinerary_item.dart';
import '../models/trip_itinerary_logic.dart';
import 'trip_itinerary_day_content.dart';

/// The pins of [shown] over [days]. [perDay]: one pin per stay and per day
/// (day maps); false: one per stay in the whole trip ("Tutti").
List<TripMapPoint> tripItineraryPins(
  List<TripItineraryItem> shown,
  List<DateTime> days, {
  bool perDay = true,
}) {
  final stayPins = <String>{};
  bool pinned(TripItineraryItem i, DateTime d) =>
      (i.part != TripItineraryPart.checkIn &&
          i.part != TripItineraryPart.checkOut) ||
      stayPins.add(
        '${perDay ? '${d.toIso8601String()}/' : ''}'
        '${i.section?.name}/${i.refId}',
      );
  return [
    for (final d in days)
      if (TripItineraryLogic.ofDay(shown, d) case final day when day.isNotEmpty)
        for (final (n, i) in tripItineraryNumbered(day).indexed)
          if (pinned(i, d)) ?TripMapPoint.ofItem(i, number: n + 1),
  ];
}
