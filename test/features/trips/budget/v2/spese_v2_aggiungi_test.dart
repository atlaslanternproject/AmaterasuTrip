// Lancio 2.0.0: con l'interfaccia 2.0.0 le Spese si aggiungono solo dal "+"
// della pagina (settimo giro, P39): dalla pagina vuota, sul computer e sul
// telefono, il "+" apre il modulo della spesa nuova (SpeseV2ExpenseForm).

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/budget/v2/spese_v2_expense_form.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/expenses/trip_expenses_page.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/fake_budget_api.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  for (final size in [const Size(1280, 900), const Size(390, 844)]) {
    testWidgets(
      'il + apre la spesa nuova (${size.width.toInt()} px)',
      (tester) async {
        tester.view.physicalSize = size;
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
        expect(find.byType(SpeseV2ExpenseForm), findsNothing);
        await tester.tap(find.byKey(const Key('expenses-add')).first);
        await tester.pumpAndSettle();
        expect(find.byType(SpeseV2ExpenseForm), findsOneWidget);
      },
      skip: !amaterasuPiuFiltriEnabled || !amaterasuSpeseV2Enabled,
    );
  }
}
