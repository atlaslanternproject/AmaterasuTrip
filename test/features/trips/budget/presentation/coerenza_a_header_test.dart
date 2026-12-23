// Test dell'intestazione della pagina spese (gruppo A, 1.104.0): tre
// icone (filtri comuni con il conteggio, aggiungi, menu "⋮" con Aggiorna
// ed Esporta) (A7, A11).

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/expenses/trip_expenses_page.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/fake_budget_api.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets('A7/A11: filters, add and the ⋮ menu', (tester) async {
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('it'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: TripExpensesPage(tripId: 'trip1', api: FakeBudgetApi()),
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.byKey(const Key('expenses-filters')), findsOneWidget);
    expect(find.byKey(const Key('expenses-filters-count')), findsNothing);
    expect(find.byIcon(Icons.refresh_rounded), findsNothing);
    await tester.tap(find.byKey(const Key('expenses-export')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('expenses-refresh')), findsOneWidget);
    // Lancio 2.0.0: with Spese v2 the CSV is in Esporta (tested in
    // trip_export_expenses_block_test), the menu keeps only Aggiorna.
    expect(
      find.byKey(const Key('expenses-export-csv')),
      amaterasuSpeseV2Enabled ? findsNothing : findsOneWidget,
    );
    await tester.tap(find.byKey(const Key('expenses-refresh')));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
}
