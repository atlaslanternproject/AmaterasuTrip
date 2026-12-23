// Test dei tempi a piedi dell'Itinerario (blocco E): stima dei minuti,
// tempo tra le tappe e alloggio della notte ("Dormi a").

import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/features/trips/itinerary/models/trip_itinerary_item.dart';
import 'package:amaterasutrip/features/trips/itinerary/models/trip_itinerary_ref.dart';
import 'package:amaterasutrip/features/trips/itinerary/models/trip_itinerary_walk.dart';
import 'package:amaterasutrip/features/trips/tools/search/trip_search_sources.dart';

TripItineraryItem _i(String? time, [String? end]) => TripItineraryItem(
  day: DateTime(2027, 4, 14),
  kind: TripItineraryKind.free,
  title: 'x',
  time: time,
  endTime: end,
);

void main() {
  test('minuti a piedi', () {
    expect(tripItineraryWalkMinutes(1.0), 17);
    expect(tripItineraryWalkMinutes(0.01), 1);
  });

  test('tempo tra le tappe', () {
    expect(tripItineraryGapMinutes(_i('11:00', '12:30'), _i('12:40')), 10);
    expect(tripItineraryGapMinutes(_i('11:00'), _i('11:20')), 20);
    expect(tripItineraryGapMinutes(_i(null), _i('11:20')), isNull);
    expect(tripItineraryGapMinutes(_i('13:00'), _i('11:20')), isNull);
  });

  test('dormi a', () {
    final catalog = [
      TripItineraryRef(
        section: TripSearchSection.stays,
        refId: 's',
        title: 'Ryokan Sawanoya',
        day: DateTime(2027, 4, 13),
        endDay: DateTime(2027, 4, 16),
      ),
    ];
    expect(
      tripItinerarySleepAt(catalog, DateTime(2027, 4, 14)),
      'Ryokan Sawanoya',
    );
    expect(tripItinerarySleepAt(catalog, DateTime(2027, 4, 16)), isNull);
  });
}
