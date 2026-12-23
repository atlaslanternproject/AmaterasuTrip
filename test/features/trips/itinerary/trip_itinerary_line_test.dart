// Test della vista "Linea" compatta dell'Itinerario (blocco E): giorni
// raggruppati per alloggio e zone del giorno una volta sola.

import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/features/trips/itinerary/models/trip_itinerary_item.dart';
import 'package:amaterasutrip/features/trips/itinerary/presentation/trip_itinerary_line.dart';

TripItineraryItem _i(int day, String zone) => TripItineraryItem(
  day: DateTime(2027, 4, day),
  kind: TripItineraryKind.free,
  title: 'x',
  place: TripItineraryPlace(name: 'x', zone: zone),
);

void main() {
  test('gruppi per alloggio', () {
    final days = [for (var d = 12; d <= 16; d++) DateTime(2027, 4, d)];
    String? sleep(DateTime d) => d.day < 14
        ? 'Ryokan'
        : d.day < 16
        ? 'Hotel'
        : null;
    final g = tripItineraryLineGroups(days, sleep);
    expect(g.map((e) => (e.$1, e.$2.length)).toList(), [
      ('Ryokan', 2),
      ('Hotel', 2),
      (null, 1),
    ]);
  });

  test('zone del giorno una volta sola', () {
    final all = [_i(12, 'Asakusa'), _i(12, 'Ueno'), _i(12, 'Asakusa')];
    expect(tripItineraryDayZones(all, DateTime(2027, 4, 12)), [
      'Asakusa',
      'Ueno',
    ]);
    expect(tripItineraryDayZones(all, DateTime(2027, 4, 13)), isEmpty);
  });
}
