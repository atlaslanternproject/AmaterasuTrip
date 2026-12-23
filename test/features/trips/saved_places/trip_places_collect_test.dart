// Test del raccoglitore dei luoghi (blocco D): ogni luogo una volta sola
// con le sezioni dove compare, raggruppati per zona e "Altri luoghi" in
// fondo.

import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/features/trips/itinerary/models/trip_itinerary_item.dart';
import 'package:amaterasutrip/features/trips/itinerary/models/trip_itinerary_ref.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/saved_places/widgets/trip_places_collect.dart';
import 'package:amaterasutrip/features/trips/tools/search/trip_search_sources.dart';

TripItineraryRef _r(
  TripSearchSection s,
  String id,
  String name,
  String? zone,
) => TripItineraryRef(
  section: s,
  refId: id,
  title: name,
  place: TripItineraryPlace(name: name, zone: zone),
);

void main() {
  test('un luogo una volta sola, per zona', () {
    final places = tripCollectPlaces([
      _r(TripSearchSection.stays, 's1', 'Hotel Gracery', 'Shinjuku'),
      _r(TripSearchSection.restaurants, 'r1', 'Fuunji', 'Shinjuku'),
      _r(TripSearchSection.bucketList, 'b1', 'fuunji ', 'Shinjuku'),
      _r(TripSearchSection.shopping, 'h1', 'Tokyu Hands', null),
      _r(TripSearchSection.savedPlaces, 'p1', 'Arashiyama', 'Kyoto'),
    ]);
    expect(places, hasLength(4));
    final fuunji = places.firstWhere((p) => p.name == 'Fuunji');
    expect(fuunji.sections, [
      TripSearchSection.restaurants,
      TripSearchSection.bucketList,
    ]);
    final zones = tripPlacesByZone(places);
    expect(zones.map((z) => z.$1), ['Kyoto', 'Shinjuku', null]);
  });
}
