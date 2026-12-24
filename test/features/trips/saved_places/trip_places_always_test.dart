// Giro 11, A3 (2.0.1): Luoghi salvati raccoglie SEMPRE i luoghi del
// viaggio. Senza luoghi salvati a mano la pagina mostrava solo lo stato
// vuoto, anche con alloggi e prenotazioni. Hikari "vuoto" solo se il viaggio
// non ha nessun luogo da nessuna parte.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/itinerary/models/trip_itinerary_ref.dart';
import 'package:amaterasutrip/features/trips/map/trip_map_point.dart';
import 'package:amaterasutrip/features/trips/map/trip_map_sources.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/saved_places/trip_saved_places_page.dart';
import 'package:amaterasutrip/features/trips/saved_places/models/trip_saved_place.dart';
import 'package:amaterasutrip/features/trips/saved_places/providers/trip_saved_places_provider.dart';
import 'package:amaterasutrip/features/trips/tools/search/trip_search_sources.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../screenshots/screenshot_kit.dart';
import '../sections/support/fake_section_store.dart';

Future<void> _open(
  WidgetTester tester,
  List<TripItineraryRef> catalog, {
  double width = 390,
  double scale = 1,
}) async {
  tester.view.physicalSize = Size(width, 800);
  tester.view.devicePixelRatio = 1;
  tester.platformDispatcher.textScaleFactorTestValue = scale;
  addTearDown(tester.view.reset);
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
  final store = FakeSectionStore<TripSavedPlace>(items: const []);
  await tester.pumpWidget(
    sectionsTestApp(
      const TripSavedPlacesPage(tripId: 't1'),
      overrides: [
        tripSavedPlacesStoreProvider.overrideWithValue(store),
        tripMapLoaderProvider.overrideWithValue(
          (id) async => (
            points: const <TripMapPoint>[],
            withoutPosition: const <TripItineraryRef>[],
            catalog: catalog,
          ),
        ),
      ],
    ),
  );
  for (var i = 0; i < 10; i++) {
    await tester.pump(const Duration(milliseconds: 200));
  }
}

const _catalog = [
  TripItineraryRef(
    section: TripSearchSection.stays,
    refId: 's1',
    title: 'Ryokan Sakura',
    zone: 'Kyoto',
  ),
  TripItineraryRef(
    section: TripSearchSection.reservations,
    refId: 'r1',
    title: 'Tenryū-ji',
    zone: 'Kyoto',
  ),
];

void main() {
  setUpAll(screenshotFonts);
  setUp(() => SharedPreferences.setMockInitialValues({}));

  for (final (width, scale) in [(390.0, 1.0), (390.0, 1.3), (1280.0, 1.3)]) {
    testWidgets('no place saved by hand: the places of the trip are shown '
        '($width, $scale)', (tester) async {
      await _open(tester, _catalog, width: width, scale: scale);
      expect(find.byKey(const Key('saved-place-empty')), findsNothing);
      expect(find.byKey(const Key('places-intro')), findsOneWidget);
      expect(find.text('Ryokan Sakura'), findsOneWidget);
      expect(find.text('Tenryū-ji'), findsOneWidget);
    }, skip: !amaterasuDatiScorrimentoEnabled);
  }

  testWidgets(
    'no place anywhere: the empty state with Hikari',
    (tester) async {
      await _open(tester, const []);
      expect(find.byKey(const Key('saved-place-empty')), findsOneWidget);
      expect(find.byKey(const Key('places-intro')), findsNothing);
    },
    skip: !amaterasuDatiScorrimentoEnabled,
  );

  // Giro 14 (punto 20): the line sits on the same edge as the pills, with
  // the standard gap above them, at 360, 390 and 1280 px.
  for (final width in [360.0, 390.0, 1280.0]) {
    testWidgets('intro and pills aligned at $width px', (tester) async {
      await _open(tester, _catalog, width: width);
      final intro = tester.getRect(find.byKey(const Key('places-intro')));
      final pill = tester.getRect(find.byKey(const Key('places-pill-all')));
      final card = tester.getRect(find.text('Ryokan Sakura'));
      expect(pill.left, closeTo(intro.left, 1));
      expect(pill.top - intro.bottom, greaterThanOrEqualTo(10));
      expect(card.left, greaterThanOrEqualTo(intro.left));
      expect(card.left - intro.left, lessThan(60));
    }, skip: !amaterasuDatiScorrimentoEnabled);
  }
}
