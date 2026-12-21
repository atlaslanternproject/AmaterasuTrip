// Bordo sinistro uguale (settimo giro, blocco C): in ogni pagina la freccia
// indietro (o il titolo, se non c'è), il pulsante Filtri e la prima card
// partono dallo stesso punto, sul telefono e sul computer. Una foto per
// pagina; di serie è saltato (vedi test/screenshots).

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/places/amaterasu_place_providers.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/widgets/cards/amaterasu_card_surface.dart';
import 'package:amaterasutrip/core/widgets/filters/amaterasu_filter_bar.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/expenses/trip_expenses_page.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/hotels/trip_hotels_page.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/trip_more_page.dart';
import 'package:amaterasutrip/features/trips/itinerary/data/trip_itinerary_repository.dart';
import 'package:amaterasutrip/features/trips/itinerary/models/trip_itinerary_item.dart';
import 'package:amaterasutrip/features/trips/itinerary/models/trip_itinerary_ref.dart';
import 'package:amaterasutrip/features/trips/itinerary/presentation/trip_itinerary_screen.dart';
import 'package:amaterasutrip/features/trips/map/trip_map_canvas.dart';
import 'package:amaterasutrip/features/trips/map/trip_map_point.dart';
import 'package:amaterasutrip/features/trips/map/trip_map_sources.dart';
import 'package:amaterasutrip/features/trips/models/trip.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/features/trips/tools/search/trip_search_recent.dart';
import 'package:amaterasutrip/features/trips/stays/providers/trip_stays_context_provider.dart';
import 'package:amaterasutrip/features/trips/stays/providers/trip_stays_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../features/trips/budget/presentation/b87_screens_test.dart'
    show legacyApi;
import '../features/trips/itinerary/support/itinerary_fixtures.dart';
import '../features/trips/sections/support/fake_section_store.dart';
import '../features/trips/stays/support/fake_trip_stays.dart';
import 'screenshot_kit.dart';

/// Left edge of the first widget found by [finder], null when there is none.
double? _left(WidgetTester tester, Finder finder) =>
    finder.evaluate().isEmpty ? null : tester.getTopLeft(finder.first).dx;

/// The left edges of the back arrow or title, Filtri and the first card.
Map<String, double> pageEdges(WidgetTester tester) {
  final back = find.byIcon(Icons.arrow_back_rounded);
  final title = find.byWidgetPredicate(
    (w) => w is Text && w.style?.fontSize == AmaterasuTextSize.display,
  );
  // Only the common Filtri button of the row (not an icon in the header).
  final filters = find.byType(AmaterasuFilterBar);
  final card = find.byType(AmaterasuCardSurface);
  return {
    'inizio': ?(_left(tester, back) ?? _left(tester, title)),
    'filtri': ?_left(tester, filters),
    'card': ?_left(tester, card),
  };
}

List<Override> _stays() => [
  tripStaysProvider('t1').overrideWith(
    (ref) => Stream.value([testStay('a', name: 'Hotel Gracery', day: 12)]),
  ),
  tripStaysRepositoryProvider.overrideWithValue(FakeTripStaysRepository()),
  tripStaysOwnerUidProvider('t1').overrideWith((ref) => 'anna'),
  tripStaysMemberNamesProvider(
    't1',
  ).overrideWith((ref) => const {'anna': 'Anna'}),
  tripStaysTripInfoProvider('t1').overrideWith((ref) => null),
  tripStaysBudgetApiProvider(
    't1',
  ).overrideWith((ref) => FakeBudgetApi(uid: 'anna')),
  amaterasuPlaceInfoProvider.overrideWithValue(FakePlaceInfo()),
];

List<Override> _itinerary() => sectionsTestOverrides(
  overrides: [
    tripItineraryStoreProvider.overrideWithValue(
      FakeSectionStore<TripItineraryItem>(items: itineraryItems),
    ),
    tripMapLoaderProvider.overrideWithValue(
      (id) async => (
        points: const <TripMapPoint>[],
        withoutPosition: const <TripItineraryRef>[],
        catalog: itineraryCatalog,
      ),
    ),
    tripMapCanvasProvider.overrideWithValue(
      (points, routes, onSelect, dimmed) => const SizedBox.expand(),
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
          ownerUid: 'owner',
          status: TripStatus.active,
          createdAt: null,
          updatedAt: null,
        ),
      ),
    ),
  ],
);

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));
  setUpAll(screenshotFonts);

  final pages = <String, (Widget Function(), List<Override> Function())>{
    'alloggi': (() => const TripHotelsPage(tripId: 't1'), _stays),
    'spese': (
      () => TripExpensesPage(tripId: 'trip1', api: legacyApi()),
      () => const [],
    ),
    'altro': (() => const TripMorePage(tripId: 't1'), () => const []),
    'itinerario': (() => const TripItineraryScreen(tripId: 't1'), _itinerary),
  };

  for (final (size, tag) in [
    (const Size(390, 844), '390x844'),
    (const Size(1440, 900), '1440x900'),
  ]) {
    pages.forEach((name, page) {
      testWidgets('margini $name $tag', (tester) async {
        await screenshot(
          tester,
          page.$1(),
          size,
          'margini_${name}_$tag',
          overrides: page.$2(),
        );
        final edges = pageEdges(tester);
        expect(edges.values.toSet(), hasLength(1), reason: '$edges');
      }, skip: !amaterasuPreview);
    });
  }
}
