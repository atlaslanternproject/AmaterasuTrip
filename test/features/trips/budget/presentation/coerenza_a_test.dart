// Test della coerenza delle spese (gruppo A, 1.102.0): "Sei in pari" al
// posto dei due riquadri vuoti (A2) e i due riquadri quando c'è un saldo;
// nomi dei totali con spiegazione (A4); stato vuoto comune (A14).

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_expense_filters.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_expense_list.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_info_label.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_user_settlement_summary.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../overview/trip_home_debts_test.dart' show api;
import '../support/fake_budget_api.dart';

Widget app(Widget child) => MaterialApp(
  locale: const Locale('it'),
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: Scaffold(body: SingleChildScrollView(child: child)),
);

void main() {
  emptyStateTests();
  testWidgets('A2: even when nothing to give or receive', (tester) async {
    await tester.pumpWidget(
      app(
        BudgetUserSettlementSummary(
          api: FakeBudgetApi(
            members: const [
              {'uid': 'A', 'name': 'Yato'},
            ],
          ),
          displayCurrency: 'EUR',
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('budget-even')), findsOneWidget);
    expect(find.text('Ti devono'), findsNothing);
  });

  testWidgets('A2: the two boxes when there is a balance', (tester) async {
    tester.view.physicalSize = const Size(1200, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      app(BudgetUserSettlementSummary(api: api(), displayCurrency: 'EUR')),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('budget-even')), findsNothing);
    expect(find.text('Ti devono'), findsOneWidget);
    expect(find.text('Devi restituire'), findsOneWidget);
  });

  testWidgets('A4: explanation on tap', (tester) async {
    await tester.pumpWidget(
      app(budgetInfoLabel('La mia parte', 'Spiegazione', const TextStyle())),
    );
    await tester.tap(find.text('La mia parte'));
    await tester.pumpAndSettle();
    expect(find.text('Spiegazione'), findsOneWidget);
  });
}

// A14 (1.103.0): the common empty state with "Aggiungi spesa".
void emptyStateTests() {
  testWidgets('A14: empty list with add button', (tester) async {
    var added = 0;
    tester.view.physicalSize = const Size(600, 1200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      app(
        BudgetExpenseList(
          api: FakeBudgetApi(),
          private: false,
          filters: const BudgetExpenseFilters(),
          displayCurrency: 'EUR',
          onAdd: () => added++,
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('budget-empty')), findsOneWidget);
    if (amaterasuPiuFiltriEnabled) {
      // Lancio 2.0.0 (settimo giro, P39): one way to add, the page "+"
      // (tested in spese_v2_aggiungi_test); no second button here.
      expect(find.text('Aggiungi spesa'), findsNothing);
      return;
    }
    await tester.tap(find.text('Aggiungi spesa'));
    expect(added, 1);
  });
}
