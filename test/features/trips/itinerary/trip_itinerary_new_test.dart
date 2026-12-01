// Test di "Nuovo" dal "+" dell'Itinerario (1.78.0): per una sezione si apre
// l'editor vero (qui i ristoranti), salvato l'elemento nasce la voce che lo
// richiama; dalla 1.106.0 anche la bucket list ha "Nuovo" (apre la sua
// pagina con il suo editor).

import 'package:amaterasutrip/features/trips/itinerary/data/trip_itinerary_repository.dart';
import 'package:amaterasutrip/features/trips/itinerary/models/trip_itinerary_item.dart';
import 'package:amaterasutrip/features/trips/itinerary/models/trip_itinerary_ref.dart';
import 'package:amaterasutrip/features/trips/itinerary/presentation/trip_itinerary_screen.dart';
import 'package:amaterasutrip/features/trips/map/trip_map_canvas.dart';
import 'package:amaterasutrip/features/trips/map/trip_map_point.dart';
import 'package:amaterasutrip/features/trips/map/trip_map_sources.dart';
import 'package:amaterasutrip/features/trips/models/trip.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/features/trips/restaurants/models/trip_restaurant.dart';
import 'package:amaterasutrip/features/trips/restaurants/providers/trip_restaurants_provider.dart';
import 'package:amaterasutrip/features/trips/tools/search/trip_search_recent.dart';
import 'package:amaterasutrip/features/trips/tools/search/trip_search_sources.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../sections/support/fake_section_store.dart';
import 'support/itinerary_fixtures.dart';

void main() {
  testWidgets('"Nuovo": real editor of the section, then the item', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    bigWindow(tester);
    final itinerary = FakeSectionStore<TripItineraryItem>();
    final restaurants = FakeSectionStore<TripRestaurant>();
    var reads = 0;
    await tester.pumpWidget(
      sectionsTestApp(
        const TripItineraryScreen(tripId: 't1'),
        overrides: [
          tripItineraryStoreProvider.overrideWithValue(itinerary),
          tripRestaurantsStoreProvider.overrideWithValue(restaurants),
          // The second reading (after saving) has the new restaurant.
          tripMapLoaderProvider.overrideWithValue(
            (id) async => (
              points: const <TripMapPoint>[],
              withoutPosition: const <TripItineraryRef>[],
              catalog: [
                if (reads++ > 0)
                  const TripItineraryRef(
                    section: TripSearchSection.restaurants,
                    refId: 'new-1',
                    title: 'Gion Karyo',
                  ),
              ],
            ),
          ),
          tripMapCanvasProvider.overrideWithValue(
            (p, r, s, d) => const SizedBox(),
          ),
          tripSearchUidProvider.overrideWithValue('anna'),
          tripProvider('t1').overrideWith(
            (ref) => Stream.value(
              Trip(
                id: 't1',
                name: 'Giappone',
                destination: 'Kyoto',
                startDate: itineraryStart,
                endDate: itineraryDay(2),
                currency: 'EUR',
                ownerUid: 'anna',
                status: TripStatus.active,
                createdAt: null,
                updatedAt: null,
              ),
            ),
          ),
        ],
      ),
    );
    await tester.pumpAndSettle();
    await tapKey(tester, 'itinerary-add');
    await tapKey(tester, 'itinerary-add-section-bucketList');
    // 1.106.0: Nuovo also for the bucket list.
    expect(find.byKey(const Key('itinerary-add-new')), findsOneWidget);
    await tester.tapAt(const Offset(5, 5));
    await tester.pumpAndSettle();
    await tapKey(tester, 'itinerary-add');
    await tapKey(tester, 'itinerary-add-section-restaurants');
    await tapKey(tester, 'itinerary-add-new');
    await tester.enterText(
      find.byKey(const Key('restaurant-place-name')),
      'Gion Karyo',
    );
    await tapKey(tester, 'restaurant-save');
    expect(restaurants.created.single.name, 'Gion Karyo');
    // No date on the restaurant: day and time are asked, as before.
    await tapKey(tester, 'itinerary-edit-save');
    final item = itinerary.created.single;
    expect(
      (item.refId, item.section),
      ('new-1', TripSearchSection.restaurants),
    );
  });
}
