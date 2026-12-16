// Fotografie dell'anteprima (quinto giro, blocco M): Altro a riquadri e
// Home del viaggio (Prima, copertina compatta) a 390x844 e 1440x900. Di
// serie è saltato; per rifarle (docs/v2.0.0/screenshot, fuori da Git):
// flutter test --update-goldens --dart-define=AMATERASU_ANTEPRIMA=true test/screenshots

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/trip_more_page.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/overview/phases/trip_home_before_data.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/overview/trip_overview_page.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../features/trips/overview/trip_home_before_test.dart'
    as before
    show data;
import '../features/trips/overview/trip_home_phase_test.dart'
    as phase
    show trip;
import 'screenshot_kit.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));
  setUpAll(screenshotFonts);

  for (final (size, tag) in [
    (const Size(390, 844), '390x844'),
    (const Size(1440, 900), '1440x900'),
  ]) {
    testWidgets('altro $tag', (tester) async {
      await screenshot(
        tester,
        const TripMorePage(tripId: 't1'),
        size,
        'altro_$tag',
      );
    }, skip: !amaterasuPreview);

    testWidgets('home viaggio $tag', (tester) async {
      await screenshot(
        tester,
        TripOverviewPage(tripId: 't1', now: DateTime(2027, 3, 1)),
        size,
        'home_viaggio_$tag',
        overrides: [
          tripProvider('t1').overrideWith((ref) => Stream.value(phase.trip)),
          tripHomeBeforeLoaderProvider.overrideWithValue(
            (_) async => before.data,
          ),
        ],
      );
    }, skip: !amaterasuPreview);
  }
}
