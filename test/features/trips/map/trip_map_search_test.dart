// Test della ricerca locale nella Mappa del viaggio (blocco E): titolo,
// nome del posto o zona, senza distinguere maiuscole.

import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/features/trips/itinerary/models/trip_itinerary_item.dart';
import 'package:amaterasutrip/features/trips/map/trip_map_point.dart';

void main() {
  test('cerca un posto del viaggio', () {
    const p = TripMapPoint(
      id: 'a',
      title: 'Fuunji',
      place: TripItineraryPlace(name: 'Ramen Fuunji', zone: 'Shinjuku'),
    );
    expect(tripMapPointMatches(p, ''), isTrue);
    expect(tripMapPointMatches(p, 'fuun'), isTrue);
    expect(tripMapPointMatches(p, 'SHINJ'), isTrue);
    expect(tripMapPointMatches(p, 'Kyoto'), isFalse);
  });
}
