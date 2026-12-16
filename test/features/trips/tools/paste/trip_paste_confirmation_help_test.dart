// Test della parte d'aiuto di "Incolla una conferma" (blocco F): i cinque
// passi in ordine e l'esempio di cosa viene letto.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/features/trips/tools/paste/trip_confirmation_parser.dart';
import 'package:amaterasutrip/features/trips/tools/paste/trip_paste_confirmation_help.dart';
import 'package:amaterasutrip/l10n/app_localizations_it.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

void main() {
  testWidgets('cinque passi ed esempio', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        locale: Locale('it'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: TripPasteConfirmationHelp()),
      ),
    );
    for (var i = 1; i <= 5; i++) {
      expect(find.byKey(Key('paste-step-$i')), findsOneWidget);
    }
    expect(find.textContaining('Ctrl+A'), findsOneWidget);
    expect(find.byKey(const Key('paste-example')), findsOneWidget);
  });

  test("l'esempio mostrato si legge davvero", () {
    final found = parseTripConfirmation(
      AppLocalizationsIt().pasteExample,
      DateTime(2027, 4, 1),
    );
    expect(found.code, 'XK7P2Q');
    expect(found.legs, hasLength(2));
  });
}
