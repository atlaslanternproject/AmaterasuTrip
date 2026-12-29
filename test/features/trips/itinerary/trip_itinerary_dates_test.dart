// Test delle date automatiche dell'Itinerario (1.76.0): un trasporto con
// date diventa una voce per parte (partenza, scalo, arrivo) senza chiedere
// giorno e ora, le parti leggono i dati aggiornati, toglierne una le toglie
// tutte; alloggio su più notti con "fino al"; voci nuove in fondo al giorno.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/itinerary/data/trip_itinerary_repository.dart';
import 'package:amaterasutrip/features/trips/itinerary/models/trip_itinerary_item.dart';
import 'package:amaterasutrip/features/trips/itinerary/models/trip_itinerary_logic.dart';
import 'package:amaterasutrip/features/trips/itinerary/models/trip_itinerary_ref.dart';
import 'package:amaterasutrip/features/trips/itinerary/presentation/trip_itinerary_screen.dart';
import 'package:amaterasutrip/features/trips/map/trip_map_canvas.dart';
import 'package:amaterasutrip/features/trips/map/trip_map_point.dart';
import 'package:amaterasutrip/features/trips/map/trip_map_sources.dart';
import 'package:amaterasutrip/features/trips/models/trip.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/features/trips/tools/search/trip_search_recent.dart';
import 'package:amaterasutrip/features/trips/tools/search/trip_search_sources.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../sections/support/fake_section_store.dart';
import 'support/itinerary_days.dart';
import 'support/itinerary_fixtures.dart';

final flight = TripItineraryRef(
  section: TripSearchSection.transports,
  refId: 'f1',
  title: 'Venezia - Narita',
  day: itineraryDay(0),
  legs: [
    TripItineraryLeg(
      part: TripItineraryPart.departure,
      placeName: 'Venezia',
      day: itineraryDay(0),
      time: '10:00',
    ),
    TripItineraryLeg(
      part: TripItineraryPart.stop,
      stopIndex: 0,
      placeName: 'Doha',
      day: itineraryDay(0),
      time: '18:00',
    ),
    TripItineraryLeg(
      part: TripItineraryPart.arrival,
      placeName: 'Narita',
      day: itineraryDay(1),
      time: '09:30',
    ),
  ],
);

final ryokan = TripItineraryRef(
  section: TripSearchSection.stays,
  refId: 'h1',
  title: 'Ryokan',
  day: itineraryDay(1),
  time: '15:00',
  endDay: itineraryDay(2),
);

Future<FakeSectionStore<TripItineraryItem>> open(
  WidgetTester tester,
  List<TripItineraryItem> items,
) async {
  SharedPreferences.setMockInitialValues({});
  bigWindow(tester);
  final store = FakeSectionStore<TripItineraryItem>(items: items);
  await tester.pumpWidget(
    sectionsTestApp(
      const TripItineraryScreen(tripId: 't1'),
      overrides: [
        tripItineraryStoreProvider.overrideWithValue(store),
        tripMapLoaderProvider.overrideWithValue(
          (id) async => (
            points: const <TripMapPoint>[],
            withoutPosition: const <TripItineraryRef>[],
            catalog: [flight, ryokan],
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
              destination: 'Tokyo',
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
  // 2.0.0: the line lists the days; open the first one.
  await showDay(tester, 1);
  return store;
}

/// Parts of a transport (stays have check-in and check-out, 1.105.0).
const transportParts = [
  TripItineraryPart.departure,
  TripItineraryPart.stop,
  TripItineraryPart.arrival,
];

void main() {
  test('parts read the live data; new items at the end of the day', () {
    final items = flight.newItems(
      tripId: 't1',
      uid: 'anna',
      fallbackDay: itineraryDay(2),
    );
    expect(items.map((i) => i.part), transportParts);
    expect(items.map((i) => i.day), [
      itineraryDay(0),
      itineraryDay(0),
      itineraryDay(1),
    ]);
    // The stop moved in its transport: the item follows it.
    final moved = TripItineraryRef(
      section: flight.section,
      refId: 'f1',
      title: flight.title,
      legs: [
        TripItineraryLeg(
          part: TripItineraryPart.stop,
          stopIndex: 0,
          placeName: 'Dubai',
          day: itineraryDay(0),
          time: '19:15',
        ),
      ],
    );
    final live = moved.applyTo(items[1]);
    expect((live.title, live.time), ('Dubai', '19:15'));
    final placed = TripItineraryLogic.atEnd([
      entry('a', 0, 'A').copyWith(order: 4),
    ], items);
    expect(placed.map((i) => i.order), [5, 6, 0]);
    expect(
      TripItineraryLogic.emptyDays(
        ryokan.newItems(tripId: 't1', uid: 'a', fallbackDay: itineraryDay(0)),
        [itineraryDay(0), itineraryDay(1), itineraryDay(2)],
      ),
      [itineraryDay(0)],
    );
  });

  testWidgets('a dated transport becomes three items, removed together', (
    tester,
  ) async {
    final store = await open(tester, [entry('a', 0, 'A')]);
    await tapKey(tester, 'itinerary-add');
    await tapKey(tester, 'itinerary-add-section-transports');
    await tapKey(tester, 'itinerary-add-existing-f1');
    // No editor: the dates come from the transport.
    expect(find.byKey(const Key('itinerary-edit-save')), findsNothing);
    expect(store.created.map((i) => i.part), transportParts);
    expect(store.created.first.order, 1);
  });

  testWidgets('parts are shown with their names and removed together', (
    tester,
  ) async {
    final parts = [
      for (final (n, i)
          in flight
              .newItems(tripId: 't1', uid: 'anna', fallbackDay: itineraryDay(0))
              .indexed)
        TripItineraryItem(
          id: 'p$n',
          tripId: 't1',
          createdByUid: 'anna',
          day: i.day,
          kind: i.kind,
          title: i.title,
          time: i.time,
          section: i.section,
          refId: i.refId,
          part: i.part,
          stopIndex: i.stopIndex,
        ),
    ];
    final store = await open(tester, [entry('a', 0, 'A'), ...parts]);
    expect(find.text('Partenza da Venezia'), findsOneWidget);
    // 2.0.0 words of the Itinerario: "Scalo: Doha".
    expect(
      find.text(
        amaterasuParoleItinerarioEnabled ? 'Scalo: Doha' : 'Scalo a Doha',
      ),
      findsOneWidget,
    );
    // The arrival is on the next day (already open in the old timeline).
    await showDay(tester, 2);
    expect(find.text('Arrivo a Narita'), findsOneWidget);
    await showDay(tester, 1);
    // Giro 20 (S57): Elimina is in the info window, not on the row.
    if (amaterasuPuntiMinoriEnabled) {
      await tapKey(tester, 'itinerary-info-p0');
      await tapKey(tester, 'map-info-delete');
    } else {
      await tapKey(tester, 'itinerary-delete-p0');
    }
    expect(find.textContaining('tutte le parti'), findsOneWidget);
    await tapKey(tester, 'itinerary-delete-ok');
    await tapKey(tester, 'itinerary-delete-ok');
    expect(store.deleted.map((i) => i.id), ['p0', 'p1', 'p2']);
  });

  testWidgets('a stay over more nights shows "fino al"', (tester) async {
    await open(
      tester,
      ryokan.newItems(tripId: 't1', uid: 'anna', fallbackDay: itineraryDay(0)),
    );
    // The stay starts on the second day.
    await showDay(tester, 2);
    expect(find.textContaining('fino al'), findsOneWidget);
    expect(find.byKey(const Key('itinerary-empty-days')), findsOneWidget);
    // Giro 20 (S61): no Aggiorna, the data follow the sections.
    expect(
      find.byKey(const Key('itinerary-refresh')),
      amaterasuPuntiMinoriEnabled ? findsNothing : findsOneWidget,
    );
  });
}
