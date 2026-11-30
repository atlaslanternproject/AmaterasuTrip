// Test di "Aggiungi all'itinerario" dalle card (1.84.0): un elemento con le
// sue date entra subito in fondo al giorno, senza editor; se è già
// nell'itinerario si avvisa e non si duplica.

import 'package:amaterasutrip/features/trips/itinerary/data/trip_itinerary_repository.dart';
import 'package:amaterasutrip/features/trips/itinerary/models/trip_itinerary_item.dart';
import 'package:amaterasutrip/features/trips/itinerary/models/trip_itinerary_ref.dart';
import 'package:amaterasutrip/features/trips/itinerary/presentation/trip_itinerary_add_element.dart';
import 'package:amaterasutrip/features/trips/map/trip_map_point.dart';
import 'package:amaterasutrip/features/trips/map/trip_map_sources.dart';
import 'package:amaterasutrip/features/trips/models/trip.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/features/trips/tools/search/trip_search_recent.dart';
import 'package:amaterasutrip/features/trips/tools/search/trip_search_sources.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../sections/support/fake_section_store.dart';
import 'support/itinerary_fixtures.dart';

Future<FakeSectionStore<TripItineraryItem>> open(
  WidgetTester tester,
  List<TripItineraryItem> items,
) async {
  final store = FakeSectionStore<TripItineraryItem>(items: items);
  await tester.pumpWidget(
    sectionsTestApp(
      Scaffold(
        body: Builder(
          builder: (context) => TextButton(
            onPressed: () => addElementToTripItinerary(
              context,
              tripId: 't1',
              section: TripSearchSection.reservations,
              refId: 'ref-i7',
            ),
            child: const Text('add'),
          ),
        ),
      ),
      overrides: [
        tripItineraryStoreProvider.overrideWithValue(store),
        tripSearchUidProvider.overrideWithValue('anna'),
        tripMapLoaderProvider.overrideWithValue(
          (id) async => (
            points: const <TripMapPoint>[],
            withoutPosition: const <TripItineraryRef>[],
            catalog: [
              TripItineraryRef(
                section: TripSearchSection.reservations,
                refId: 'ref-i7',
                title: 'Tenryū-ji',
                day: itineraryDay(1),
                time: '09:00',
              ),
            ],
          ),
        ),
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
  await tester.tap(find.text('add'));
  await tester.pumpAndSettle();
  return store;
}

void main() {
  testWidgets('a dated element goes in at once, at the end of its day', (
    tester,
  ) async {
    final store = await open(tester, [entry('x', 1, 'X').copyWith(order: 3)]);
    final added = store.created.single;
    expect(
      (added.refId, added.day, added.time),
      ('ref-i7', itineraryDay(1), '09:00'),
    );
    expect(added.order, 4);
    expect(find.text("Aggiunto all'itinerario."), findsOneWidget);
  });

  testWidgets('already in the itinerary: no copy', (tester) async {
    final store = await open(tester, itineraryItems);
    expect(store.created, isEmpty);
    expect(find.text("Già nell'itinerario"), findsOneWidget);
  });
}
