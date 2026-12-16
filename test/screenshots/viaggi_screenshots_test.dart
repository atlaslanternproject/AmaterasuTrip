// Fotografie dell'anteprima (sesto giro, blocco E): "I miei viaggi" con la
// card comune della Home e l'errore di caricamento con Hikari, a 390x844.
// Di serie è saltato; per rifarle (docs/v2.0.0/screenshot, fuori da Git):
// flutter test --update-goldens --dart-define=AMATERASU_ANTEPRIMA=true test/screenshots

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/trips_page.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/trips_v2/trips_v2_view.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../features/trips/overview/trip_home_phase_test.dart'
    as phase
    show trip;
import 'screenshot_kit.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));
  setUpAll(screenshotFonts);
  const size = Size(390, 844);

  testWidgets('viaggi card', (tester) async {
    await screenshot(
      tester,
      Scaffold(body: TripsV2View(trips: [phase.trip])),
      size,
      'viaggi_card_390x844',
    );
  }, skip: !amaterasuPreview);

  testWidgets('viaggi errore', (tester) async {
    await screenshot(
      tester,
      const TripsPage(),
      size,
      'viaggi_errore_390x844',
      noRetry: true,
      overrides: [
        userTripsProvider.overrideWith(
          (ref) => Stream.error(Exception('permission-denied')),
        ),
      ],
    );
  }, skip: !amaterasuPreview);
}
