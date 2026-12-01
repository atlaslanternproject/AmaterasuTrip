// Test dell'editor degli alloggi "a step" (1.89.0): nel nuovo alloggio
// luogo, tipo, date e stato in vista, il resto sotto "Aggiungi dettagli"
// (chiuso); in Modifica le sezioni come prima, senza la tendina.

import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/hotels/trip_hotels_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/fake_trip_stays.dart';

void main() {
  testWidgets('new stay: details folded; edit: no fold', (tester) async {
    tester.view.physicalSize = const Size(1000, 2400);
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
    await tester.tap(find.byKey(const Key('stays-add')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('stay-details')), findsOneWidget);
    await tester.tap(find.text('Annulla'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('stay-edit-s1')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('stay-details')), findsNothing);
  });
}
