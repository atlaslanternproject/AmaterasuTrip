// Itinerario nuovo (2.0.0) nei test: la vista "Linea" mostra solo i giorni
// e il tocco apre il giorno; poi si cambia giorno dalla striscia. Con la
// linea del tempo di prima tutti i giorni sono già aperti: non fa niente.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// Opens day [n] (1 = first day of the trip), as a person would.
Future<void> showDay(WidgetTester tester, int n) async {
  for (final key in ['itinerary-line-$n', 'itinerary-strip-$n']) {
    final f = find.byKey(Key(key));
    if (f.evaluate().isEmpty) continue;
    await tester.ensureVisible(f.first);
    await tester.tap(f.first);
    await tester.pumpAndSettle();
    return;
  }
}
