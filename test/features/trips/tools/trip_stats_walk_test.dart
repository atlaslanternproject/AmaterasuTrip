// Test della distanza tra le tappe per le Statistiche (blocco F): somma in
// linea d'aria per giorno, zero senza posizioni.

import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/features/trips/itinerary/models/trip_itinerary_item.dart';
import 'package:amaterasutrip/features/trips/tools/stats/trip_stats_walk.dart';

TripItineraryItem _i(int day, String t, double? lat) => TripItineraryItem(
  day: DateTime(2027, 4, day),
  kind: TripItineraryKind.free,
  title: t,
  time: t,
  place: TripItineraryPlace(name: t, latitude: lat, longitude: 139.79),
);

void main() {
  test('distanza per giorno', () {
    final km = tripStatsKmPerDay(
      [_i(12, '09:00', 35.71), _i(12, '10:00', 35.72), _i(13, '09:00', null)],
      [DateTime(2027, 4, 12), DateTime(2027, 4, 13)],
    );
    expect(km[0], closeTo(1.11, 0.03));
    expect(km[1], 0);
  });
}
