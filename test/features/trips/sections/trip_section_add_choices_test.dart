// Pannello "Aggiungi" a strade (passo 6d del 15/12/2026): "Cerca su Google
// Maps" apre l'editor col focus sulla ricerca, "Inserisci a mano" senza.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/core/places/widgets/amaterasu_place_search_first.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_add_choices.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

Future<List<bool>> _open(WidgetTester tester, String choice) async {
  final added = <bool>[];
  await tester.pumpWidget(
    MaterialApp(
      locale: const Locale('it'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Builder(
        builder: (context) => TextButton(
          onPressed: () => tripSectionAddWithChoices(
            context,
            () => added.add(amaterasuTakePlaceSearchFirst()),
          ),
          child: const Text('+'),
        ),
      ),
    ),
  );
  await tester.tap(find.text('+'));
  await tester.pumpAndSettle();
  expect(find.text('Cerca su Google Maps'), findsOneWidget);
  await tester.tap(find.byKey(Key(choice)));
  await tester.pumpAndSettle();
  return added;
}

void main() {
  testWidgets('search: the editor starts with the search', (tester) async {
    expect(await _open(tester, 'add-choice-search'), [true]);
  });

  testWidgets('manual: the editor of today', (tester) async {
    expect(await _open(tester, 'add-choice-manual'), [false]);
  });
}
