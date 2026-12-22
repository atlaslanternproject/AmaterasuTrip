// Fotografie del Nuovo viaggio dell'ottavo giro (blocco A): il popup al
// centro con Hikari, il primo passo con un solo campo per le date e la riga
// che dice cosa manca, a 390x844 e 1440x900. Di serie è saltato; per rifarle:
// flutter test --update-goldens --dart-define=AMATERASU_ANTEPRIMA=true test/screenshots

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/create_trip/create_trip_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'screenshot_kit.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));
  setUpAll(screenshotFonts);

  for (final size in const [Size(390, 844), Size(1440, 900)]) {
    testWidgets('nuovo viaggio ${size.width}', (tester) async {
      await screenshot(
        tester,
        const CreateTripPage(),
        size,
        'nuovo_viaggio_${size.width.toInt()}x${size.height.toInt()}',
      );
      expect(find.byKey(const Key('create-trip-missing')), findsOneWidget);
      expect(find.byKey(const Key('create-trip-dates')), findsOneWidget);
      expect(find.byKey(const Key('create-trip-popup-hikari')), findsOneWidget);
    }, skip: !amaterasuPreview);
  }

  // Nono giro, blocco G: il calendario a intervallo in un popup al centro.
  testWidgets('calendario 1440', (tester) async {
    await screenshot(
      tester,
      const CreateTripPage(),
      const Size(1440, 900),
      'nuovo_viaggio_1440x900',
    );
    await tester.tap(find.byKey(const Key('create-trip-dates')));
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 200));
    }
    expect(find.byKey(const Key('create-trip-dates-popup')), findsOneWidget);
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('../../docs/v2.0.0/screenshot/calendario_1440x900.png'),
    );
  }, skip: !amaterasuPreview);
}
