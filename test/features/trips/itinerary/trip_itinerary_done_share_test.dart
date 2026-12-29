// Test del passo 4 dell'Itinerario (1.90.0): "Fatto invece" con un elemento
// del viaggio (scelto, mostrato col suo nome, salvato con sezione e id) e
// "Condividi il giorno" con gli stessi numeri e titoli dell'elenco.

import 'package:amaterasutrip/features/trips/itinerary/data/trip_itinerary_repository.dart';
import 'package:amaterasutrip/features/trips/itinerary/models/trip_itinerary_item.dart';
import 'package:amaterasutrip/features/trips/itinerary/models/trip_itinerary_ref.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/itinerary/presentation/trip_itinerary_editor.dart';
import 'package:amaterasutrip/features/trips/itinerary/presentation/trip_itinerary_screen.dart';
import 'package:amaterasutrip/features/trips/itinerary/presentation/trip_itinerary_share.dart';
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

const market = TripItineraryRef(
  section: TripSearchSection.savedPlaces,
  refId: 'p1',
  title: 'Mercato Nishiki',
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
            catalog: const [market],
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
  // 2.0.0: the line lists the days; open the first one.
  await showDay(tester, 1);
  return store;
}

void main() {
  testWidgets('"Fatto invece" with an element of the trip', (tester) async {
    // Giro 20 (D27): "Com'è andata davvero" shows from the day of the
    // item, or when something is already written there.
    final minor = amaterasuPuntiMinoriEnabled;
    final store = await open(tester, [
      entry('a', 0, 'Pranzo da Shoraian', actual: minor ? 'Ramen' : null),
    ]);
    await tapKey(tester, 'itinerary-edit-a');
    await tester.tap(
      find.text(minor ? "Com'è andata davvero" : 'Previsto / fatto'),
    );
    await tester.pumpAndSettle();
    await tapKey(tester, 'itinerary-edit-actual-link');
    await tapKey(tester, 'itinerary-actual-pick-p1');
    expect(find.byKey(const Key('itinerary-edit-actual-ref')), findsOneWidget);
    await tapKey(tester, 'itinerary-edit-save');
    final saved = store.updated.single;
    expect(
      (saved.actualSection, saved.actualRefId),
      (TripSearchSection.savedPlaces, 'p1'),
    );
    expect(saved.actual, minor ? 'Ramen' : isNull);
  });

  testWidgets(
    'giro 20 (D27): not before the day of the item',
    (tester) async {
      await open(tester, [entry('a', 0, 'Pranzo')]);
      await tapKey(tester, 'itinerary-edit-a');
      final happened = tripItineraryHappened(itineraryDay(0), DateTime.now());
      expect(
        find
                .byKey(const Key('itinerary-edit-actual'))
                .hitTestable()
                .evaluate()
                .isNotEmpty ||
            find.text("Com'è andata davvero").evaluate().isNotEmpty,
        happened,
      );
      expect(
        tripItineraryHappened(DateTime(2027, 4, 10), DateTime(2027, 4, 9, 23)),
        isFalse,
      );
      expect(
        tripItineraryHappened(DateTime(2027, 4, 10), DateTime(2027, 4, 10, 8)),
        isTrue,
      );
    },
    skip: !amaterasuPuntiMinoriEnabled,
  );

  testWidgets('the row shows the name of the linked element', (tester) async {
    await open(tester, [
      TripItineraryItem(
        id: 'a',
        tripId: 't1',
        createdByUid: 'anna',
        day: itineraryDay(0),
        kind: TripItineraryKind.free,
        title: 'Pranzo',
        actualSection: TripSearchSection.savedPlaces,
        actualRefId: 'p1',
      ),
    ]);
    expect(find.text('Fatto invece: Mercato Nishiki'), findsOneWidget);
  });

  testWidgets('shared day: numbers and titles of the list', (tester) async {
    late String text;
    await tester.pumpWidget(
      sectionsTestApp(
        Builder(
          builder: (context) {
            text = tripItineraryDayText(context, itineraryDay(0), [
              entry('b', 0, 'Narita', time: '10:00').copyWithPart(),
              entry('a', 0, 'Gion', time: '09:00'),
            ]);
            return const SizedBox();
          },
        ),
        overrides: const [],
      ),
    );
    expect(text, contains('1. 09:00 Gion'));
    expect(text, contains('2. 10:00 Arrivo a Narita'));
  });
}

extension on TripItineraryItem {
  TripItineraryItem copyWithPart() => TripItineraryItem(
    id: id,
    tripId: tripId,
    createdByUid: createdByUid,
    day: day,
    kind: TripItineraryKind.ref,
    title: title,
    time: time,
    section: TripSearchSection.transports,
    refId: 'f1',
    part: TripItineraryPart.arrival,
  );
}
