// Giro 16 (punto 3): nell'Itinerario "Filtri" sta a sinistra e Giorni /
// Linea / Mappa a destra, sulla stessa riga, come nella Bucket list. A 360
// px il selettore perde le icone ma tiene le parole; mai a capo.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../screenshots/screenshot_kit.dart' show screenshotFonts;
import 'trip_itinerary_screen_test.dart' show open;

void main() {
  setUpAll(screenshotFonts);
  for (final w in [360.0, 390.0, 1280.0]) {
    testWidgets('Filtri on the left, the views on the right, one row ($w)', (
      tester,
    ) async {
      await open(tester, width: w);
      final filters = find.byKey(const Key('itinerary-filters'));
      final views = find.byKey(const Key('itinerary-view'));
      final f = tester.getRect(filters), v = tester.getRect(views);
      expect(f.left, lessThan(v.left));
      expect(f.right, lessThanOrEqualTo(v.left));
      expect((f.center.dy - v.center.dy).abs(), lessThan(4));
      // The words stay; the selector is all inside the screen.
      for (final word in ['Giorni', 'Linea', 'Mappa']) {
        expect(
          find.descendant(of: views, matching: find.text(word)),
          findsOneWidget,
          reason: word,
        );
      }
      expect(v.right, lessThanOrEqualTo(w));
      expect(tester.takeException(), isNull);
    }, skip: !amaterasuPreview);
  }
}
