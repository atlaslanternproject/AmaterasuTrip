// Fotografia del ripiego della mappa dell'ottavo giro (blocco B): quando
// Google rifiuta la chiave, al posto della mappa compare lo stato con
// Hikari e un testo solo, a 390x844. Di serie è saltato; per rifarla:
// flutter test --update-goldens --dart-define=AMATERASU_ANTEPRIMA=true test/screenshots

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/maps/amaterasu_map_problem.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'screenshot_kit.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));
  setUpAll(screenshotFonts);

  testWidgets('mappa ripiego', (tester) async {
    await screenshot(
      tester,
      Scaffold(body: AmaterasuMapProblem(authFailed: () => true)),
      const Size(390, 844),
      'mappa_ripiego_390x844',
    );
    expect(find.byKey(const Key('map-problem-maps-auth')), findsOneWidget);
    expect(find.byKey(const Key('error-hikari')), findsOneWidget);
    expect(
      find.textContaining('Indicazioni apre comunque Google Maps'),
      findsOneWidget,
    );
  }, skip: !amaterasuPreview);
}
