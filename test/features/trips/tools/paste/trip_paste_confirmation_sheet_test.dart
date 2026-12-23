// Test del pannello "Incolla una conferma" (blocco D): la riga "Trovato"
// si aggiorna mentre si scrive e "Controlla e salva" restituisce i voli,
// che diventano trasporti nuovi (id vuoto) già compilati.

import 'package:amaterasutrip/features/trips/tools/paste/trip_confirmation_parser.dart';
import 'package:amaterasutrip/features/trips/tools/paste/trip_paste_confirmation_flow.dart';
import 'package:amaterasutrip/features/trips/tools/paste/trip_paste_confirmation_sheet.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import '../../../../support/amaterasu_steps.dart';

void main() {
  testWidgets('trova i voli e li restituisce', (tester) async {
    tester.view.physicalSize = const Size(390, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    TripConfirmation? result;
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('it'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () async => result = await showTripPasteConfirmation(
              context,
              today: DateTime(2027, 1, 1),
            ),
            child: const Text('apri'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('apri'));
    await tester.pumpAndSettle();
    await reachKey(tester, 'paste-field');
    await tester.enterText(
      find.byKey(const Key('paste-field')),
      'Booking ref: XK7P2Q 12 aprile\nAY1772 VCE 10:40 → HEL 14:45',
    );
    await tester.pump();
    expect(find.textContaining('1 volo, codice XK7P2Q'), findsOneWidget);
    expect(find.textContaining('Va in Trasporti.'), findsOneWidget);
    await reachKey(tester, 'paste-save');
    // 2.0.0: the sheet is taller; scroll to the button, as a person would.
    await tester.ensureVisible(find.byKey(const Key('paste-save')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('paste-save')));
    await tester.pumpAndSettle();
    expect(result?.legs, hasLength(1));
    final legs = tripTransportsFromConfirmation(
      result!,
      tripId: 't',
      uid: 'u',
      today: DateTime(2027, 1, 1),
    );
    expect(legs.single.id, isEmpty);
    expect(legs.single.from.name, 'VCE');
    expect(legs.single.departureDate, DateTime(2027, 4, 12));
    expect(legs.single.bookingCode, 'XK7P2Q');
  });
}
