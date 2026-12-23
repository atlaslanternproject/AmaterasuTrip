// Test della mappa per giorno dell'Itinerario (blocco E): chilometri lungo
// le tappe del giorno, nel loro ordine.

import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/features/trips/itinerary/models/trip_itinerary_item.dart';
import 'package:amaterasutrip/features/trips/itinerary/presentation/trip_itinerary_day_map.dart';
import 'package:amaterasutrip/features/trips/map/trip_map_point.dart';

TripMapPoint _p(String id, double lat, double lng) => TripMapPoint(
  id: id,
  title: id,
  place: TripItineraryPlace(name: id, latitude: lat, longitude: lng),
);

void main() {
  test('chilometri del giorno', () {
    expect(tripItineraryRouteKm(const []), 0);
    expect(tripItineraryRouteKm([_p('a', 35.71, 139.79)]), 0);
    final km = tripItineraryRouteKm([
      _p('a', 35.71, 139.79),
      _p('b', 35.72, 139.79),
      _p('c', 35.71, 139.79),
    ]);
    expect(km, closeTo(2.22, 0.05));
  });
}
