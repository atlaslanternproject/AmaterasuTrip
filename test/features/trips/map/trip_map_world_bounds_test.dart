// 2.1.9: i limiti del mondo della Mappa. Con -180 a ovest Google Maps
// sposta il centro a longitudine 180 (Lisbona diventa mare nero, il
// Giappone esce dalla vista): i limiti devono essere simmetrici.

import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/features/trips/map/trip_map_zoom.dart';

bool _inside((double, double) p) =>
    p.$1 >= tripMapWorldSouthWest.$1 &&
    p.$1 <= tripMapWorldNorthEast.$1 &&
    p.$2 >= tripMapWorldSouthWest.$2 &&
    p.$2 <= tripMapWorldNorthEast.$2;

void main() {
  test('the world bounds are symmetric', () {
    expect(tripMapWorldSouthWest.$2, -tripMapWorldNorthEast.$2);
    expect(tripMapWorldSouthWest.$1, -tripMapWorldNorthEast.$1);
    // Never 180 to the east: Flutter's LatLng turns it into -180.
    expect(tripMapWorldNorthEast.$2, lessThan(180));
  });

  test('Lisbona, Venezia and Tokyo are inside', () {
    for (final place in [(38.72, -9.14), (45.44, 12.33), (35.68, 139.69)]) {
      expect(_inside(place), isTrue, reason: '$place');
    }
  });
}
