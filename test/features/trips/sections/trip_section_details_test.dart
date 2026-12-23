// Test dell'editor "a step" (1.87.0): nel "Nuovo" i blocchi essenziali sono
// aperti e gli altri stanno sotto "Aggiungi dettagli" (chiuso); in Modifica
// l'editor è come prima, senza la tendina. Nella 2.0.0 (editor a passi)
// il primo passo ha l'essenziale e i dettagli sono nei passi dopo.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/transport/trip_transport_page.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/sections/models/trip_section_place.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport_type.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/transports/providers/trip_transports_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/fake_section_store.dart';

void main() {
  testWidgets('new: essentials open, details folded; edit: as before', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    bigWindow(tester);
    await tester.pumpWidget(
      sectionsTestApp(
        TripTransportPage(tripId: 't1', today: DateTime(2027, 4, 1)),
        overrides: [
          tripTransportsStoreProvider.overrideWithValue(
            FakeSectionStore<TripTransport>(
              items: [
                TripTransport(
                  id: 'f1',
                  tripId: 't1',
                  createdByUid: 'anna',
                  type: TripTransportType.flight,
                  departureDate: DateTime(2027, 4, 9),
                  from: const TripSectionPlace(name: 'Venezia'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
    await tester.pumpAndSettle();
    await reachKey(tester, 'transport-add');
    await tester.tap(find.byKey(const Key('transport-add')));
    await tester.pumpAndSettle();
    final steps = amaterasuStepperEditorsEnabled;
    expect(
      find.byKey(Key(steps ? 'transport-step-next' : 'transport-details')),
      findsOneWidget,
    );
    // Steps: type and status first, then the route (still essentials).
    if (steps) await reachKey(tester, 'transport-from-name');
    expect(find.byKey(const Key('transport-from-name')), findsOneWidget);
    expect(find.byKey(const Key('transport-carrier')), findsNothing);
    if (steps) {
      await reachKey(tester, 'transport-carrier');
    } else {
      await tester.tap(find.text('Aggiungi dettagli'));
      await tester.pumpAndSettle();
    }
    expect(find.byKey(const Key('transport-carrier')), findsOneWidget);
    // Close without saving (with steps: back to the first, then Annulla).
    for (var i = 0; i < 8 && find.text('Annulla').evaluate().isEmpty; i++) {
      await tester.tap(find.byKey(const Key('transport-step-back')));
      await tester.pumpAndSettle();
    }
    await tester.tap(find.text('Annulla'));
    await tester.pumpAndSettle();
    await tapKey(tester, 'transport-edit-f1');
    expect(find.byKey(const Key('transport-details')), findsNothing);
    expect(find.byKey(const Key('transport-step-next')), findsNothing);
    // 2.0.0: in Modifica the blocks start folded (opened by reachKey).
    await reachKey(tester, 'transport-carrier');
    expect(find.byKey(const Key('transport-carrier')), findsOneWidget);
  });
}
