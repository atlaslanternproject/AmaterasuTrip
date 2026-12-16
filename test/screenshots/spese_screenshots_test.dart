// Fotografie della pagina Spese con l'anteprima accesa (quinto giro, blocco
// G), a 390x844 (telefono) e 1440x900 (computer), con i font veri. Di serie
// è saltato; per rifarle (immagini in docs/v2.0.0/screenshot, fuori da Git):
// flutter test --update-goldens --dart-define=AMATERASU_ANTEPRIMA=true test/screenshots

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/expenses/trip_expenses_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../features/trips/budget/presentation/b87_screens_test.dart'
    show legacyApi;
import 'screenshot_kit.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));
  setUpAll(screenshotFonts);

  for (final (size, name) in [
    (const Size(390, 844), 'spese_390x844'),
    (const Size(1440, 900), 'spese_1440x900'),
  ]) {
    testWidgets(name, (tester) async {
      await screenshot(
        tester,
        TripExpensesPage(tripId: 'trip1', api: legacyApi()),
        size,
        name,
      );
    }, skip: !amaterasuPreview);
  }
}
