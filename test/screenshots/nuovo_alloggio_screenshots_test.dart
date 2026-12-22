// Fotografie del Nuovo alloggio dell'ottavo giro (blocco D): a passi con
// Hikari sul primo, e le date proposte dalla prima notte senza alloggio,
// a 390x844 e 1440x900. Di serie è saltato; per rifarle:
// flutter test --update-goldens --dart-define=AMATERASU_ANTEPRIMA=true test/screenshots

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/places/amaterasu_place_providers.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/hotels/trip_hotels_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../features/trips/stays/support/fake_places.dart';
import '../features/trips/stays/support/fake_trip_stays.dart';
import 'screenshot_kit.dart';

/// Hikari moves forever: a fixed wait instead of pumpAndSettle.
Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 10; i++) {
    await tester.pump(const Duration(milliseconds: 200));
  }
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));
  setUpAll(screenshotFonts);

  for (final size in const [Size(390, 844), Size(1440, 900)]) {
    testWidgets('nuovo alloggio ${size.width}', (tester) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        staysTestApp(
          const TripHotelsPage(tripId: 't1'),
          // testStay: nights from 12 to 14 April 2027 are covered.
          stays: [testStay('s1')],
          repository: FakeTripStaysRepository(),
          tripInfo: (
            currency: 'EUR',
            start: DateTime(2027, 4, 12),
            end: DateTime(2027, 4, 18),
          ),
          extra: [amaterasuPlaceSearchProvider.overrideWithValue(FakePlaces())],
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('stays-add')).first);
      await settle(tester);
      expect(find.byKey(const Key('hikari-note')), findsOneWidget);
      expect(find.byKey(const Key('stay-steps-missing')), findsOneWidget);
      expect(find.text('0/200'), findsNothing);
      await tester.enterText(find.byKey(const Key('stay-name')), 'Ryokan');
      await settle(tester);
      await tester.tap(find.byKey(const Key('stay-steps-step-next')));
      await settle(tester);
      // The first night without a stay: 15 April.
      expect(find.textContaining('Arrivo: 15'), findsOneWidget);
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile(
          '../../docs/v2.0.0/screenshot/nuovo_alloggio_${size.width.toInt()}x${size.height.toInt()}.png',
        ),
      );
    }, skip: !amaterasuPreview);
  }
}
