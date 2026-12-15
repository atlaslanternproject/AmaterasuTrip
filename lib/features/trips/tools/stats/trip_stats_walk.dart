// Distanze per le Statistiche (tavola Statistiche, blocco F): somma in
// linea d'aria tra le tappe dell'Itinerario, giorno per giorno. Una sola
// lettura dell'Itinerario all'apertura della pagina.

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/features/trips/itinerary/data/trip_itinerary_repository.dart';
import 'package:amaterasutrip/features/trips/itinerary/models/trip_itinerary_item.dart';
import 'package:amaterasutrip/features/trips/itinerary/models/trip_itinerary_logic.dart';

/// Kilometres between the stops of each of [days], in the day order.
List<double> tripStatsKmPerDay(
  List<TripItineraryItem> items,
  List<DateTime> days,
) => [
  for (final d in days)
    () {
      final stops = [
        for (final i in TripItineraryLogic.ofDay(items, d))
          if (i.place?.latitude != null && i.place?.longitude != null) i,
      ];
      var km = 0.0;
      for (var n = 1; n < stops.length; n++) {
        km +=
            TripItineraryLogic.distanceKm(stops[n - 1].place, stops[n].place) ??
            0;
      }
      return km;
    }(),
];

/// The Itinerary items, read once when Statistics opens.
final tripStatsItineraryProvider = FutureProvider.autoDispose
    .family<List<TripItineraryItem>, String>(
      (ref, tripId) =>
          ref.read(tripItineraryRepositoryProvider).watch(tripId).first,
    );
