// Test di "Vicino a te" (tavola DuranteMappa): distanze, minuti a piedi,
// prima le idee della bucket list.

import 'package:amaterasutrip/features/trips/itinerary/models/trip_itinerary_item.dart';
import 'package:amaterasutrip/features/trips/map/trip_map_near.dart';
import 'package:amaterasutrip/features/trips/map/trip_map_point.dart';
import 'package:amaterasutrip/features/trips/tools/search/trip_search_sources.dart';
import 'package:flutter_test/flutter_test.dart';

TripMapPoint _p(String id, double lat, double lon, TripSearchSection s) =>
    TripMapPoint(
      id: id,
      title: id,
      place: TripItineraryPlace(name: id, latitude: lat, longitude: lon),
      section: s,
    );

void main() {
  test('metres and minutes on foot', () {
    // About 1.1 km between two points 0.01 degrees of latitude apart.
    final m = tripMapMetres(35.71, 139.79, 35.72, 139.79);
    expect(m, closeTo(1112, 5));
    expect(tripMapWalkMinutes(m), 14);
    expect(tripMapWalkMinutes(10), 1);
  });

  test('bucket ideas first, nearest first', () {
    final points = [
      _p('ristorante', 35.7101, 139.79, TripSearchSection.restaurants),
      _p('lontana', 35.80, 139.79, TripSearchSection.bucketList),
      _p('vicina', 35.715, 139.79, TripSearchSection.bucketList),
    ];
    final near = tripMapNearest(points, 35.71, 139.79);
    expect(near.map((e) => e.$1.id), ['vicina', 'lontana']);
  });
}
