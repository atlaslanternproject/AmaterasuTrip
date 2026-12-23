// Test della finestra "Info" delle card (1.85.0): il pulsante Info delle
// azioni rapide apre una card semplice con titolo, luogo, date e righe,
// senza entrare in Modifica e senza chiedere foto.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_entry.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_quick_actions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/fake_section_store.dart';

void main() {
  testWidgets('Info shows the important data of the card', (tester) async {
    var edited = false;
    await tester.pumpWidget(
      sectionsTestApp(
        Scaffold(
          body: TripSectionQuickActions(
            keyPrefix: 'reservation',
            entry: const TripSectionEntry(
              id: 'r1',
              icon: Icons.confirmation_number_rounded,
              title: 'Tenryū-ji',
              subtitle: 'Arashiyama',
              highlight: '11 apr · 09:00',
              lines: [TripSectionLine(Icons.qr_code, 'Codice AB12')],
            ),
            onEdit: () => edited = true,
          ),
        ),
        overrides: const [],
      ),
    );
    await tester.pumpAndSettle();
    // Blocco C: the arrow at the end of the row opens the same sheet.
    await tapKey(
      tester,
      amaterasuInfoSheetEnabled
          ? 'reservation-quick-detail-r1'
          : 'reservation-quick-info-r1',
    );
    // Blocco C: the sheet is the common TripSectionDetail.
    expect(
      find.byKey(
        Key(
          amaterasuInfoSheetEnabled
              ? 'reservation-detail-r1'
              : 'reservation-info-r1',
        ),
      ),
      findsOneWidget,
    );
    expect(find.text('Arashiyama'), findsOneWidget);
    expect(find.text('11 apr · 09:00'), findsOneWidget);
    expect(find.text('Codice AB12'), findsOneWidget);
    expect(edited, isFalse);
  });
}
