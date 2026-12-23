// Test dell'"Info" degli alloggi (1.86.0): dalla card si apre la finestra
// comune con check-in, check-out, notti e codice, senza entrare in Modifica.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/hotels/trip_hotels_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/fake_trip_stays.dart';
import '../../../support/amaterasu_steps.dart';

void main() {
  // Solo interfaccia di prima (card grande degli Alloggi): con
  // amaterasuModuliAllineatiEnabled la card è quella corta. Il pulsante
  // Info è diventato la scheda (›): controllata in
  // trip_stays_v2_test.dart.
  testWidgets(
    'Info of a stay: dates, nights, no editor',
    (tester) async {
      tester.view.physicalSize = const Size(1000, 2000);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        staysTestApp(
          const TripHotelsPage(tripId: 't1'),
          stays: [testStay('s1')],
          repository: FakeTripStaysRepository(),
        ),
      );
      await tester.pumpAndSettle();
      await reachKey(tester, 'stay-info-button-s1');
      await tester.tap(find.byKey(const Key('stay-info-button-s1')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('stay-info-s1')), findsOneWidget);
      expect(find.textContaining('Check-in'), findsWidgets);
      expect(find.textContaining('nott'), findsWidgets);
      expect(find.byKey(const Key('stay-save')), findsNothing);
    },
    skip: amaterasuModuliAllineatiEnabled,
  );
}
