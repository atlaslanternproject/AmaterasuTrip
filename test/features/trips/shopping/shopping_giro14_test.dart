// Giro 14, punti 12 e 13: Shopping vuoto con la stessa riga Filtri come
// la Bucket list; la riga della spesa collegata ha icona e testo insieme e
// "Vedi spesa" sotto, senza rientro (stesso componente in tutte le card).

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'trip_shopping_page_test.dart' show open;

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  for (final width in [360.0, 390.0, 1280.0]) {
    testWidgets('Shopping vuoto: c\'è la riga Filtri a $width px', (
      tester,
    ) async {
      await open(tester, width: width);
      expect(find.byKey(const Key('shopping-filters')), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  test('la riga della spesa usa TripSectionExpenseRow, non un Wrap', () {
    final s = File(
      'lib/features/trips/sections/widgets/trip_section_expense_widgets.dart',
    ).readAsStringSync();
    expect('TripSectionExpenseRow('.allMatches(s).length, 2);
    expect(s, isNot(contains('WrapCrossAlignment.center')));
  });
}
