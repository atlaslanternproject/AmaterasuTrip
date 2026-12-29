// Giro 14, punto 1: il riepilogo della Nuova spesa mostra quello che si è
// scritto (prima diceva "Parte: 0.00" e "· EUR / Altro"). Ogni dato su
// una riga sua, importi nel formato dell'app; a 360, 390 e 1280 px.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';

import 'package:amaterasutrip/features/trips/budget/calculations/budget_money_formatter.dart';
import 'package:amaterasutrip/features/trips/budget/v2/spese_v2_expense_form.dart';

import '../support/fake_budget_api.dart';

Widget _opener(FakeBudgetApi api) => budgetTestApp(
  Builder(
    builder: (context) => TextButton(
      onPressed: () => showDialog<bool>(
        context: context,
        builder: (_) => Dialog(
          child: SpeseV2ExpenseForm(api: api, currency: 'EUR'),
        ),
      ),
      child: const Text('open'),
    ),
  ),
);

void main() {
  for (final width in [360.0, 390.0, 1280.0]) {
    testWidgets('riepilogo con i dati scritti a $width px', (tester) async {
      tester.view.physicalSize = Size(width, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final api = FakeBudgetApi(
        members: const [
          {'uid': 'A', 'name': 'yato'},
          {'uid': 'B', 'name': 'leo'},
        ],
      );
      await tester.pumpWidget(_opener(api));
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byKey(const Key('spese-v2-amount')), '12,50');
      await tester.enterText(
        find.byKey(const Key('spese-v2-title')),
        'Cena di prova',
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('spese-v2-step-next')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('spese-v2-step-next')));
      await tester.pumpAndSettle();
      // Passo 3: la parte di ognuno è metà di 12,50.
      final half = BudgetMoneyFormatter.format(625, 'EUR');
      expect(find.textContaining(half), findsNWidgets(2));
      expect(find.textContaining('0.00'), findsNothing);
      await tester.tap(find.byKey(const Key('spese-v2-step-next')));
      await tester.pumpAndSettle();
      // Passo 4: una riga per dato.
      final summary = find.byKey(const Key('spese-v2-summary'));
      expect(summary, findsOneWidget);
      String line(String key) => tester
          .widget<Text>(
            find
                .descendant(
                  of: find.byKey(Key('spese-v2-summary-$key')),
                  matching: find.byType(Text),
                )
                .last,
          )
          .data!;
      expect(line('name'), 'Cena di prova');
      expect(line('amount'), BudgetMoneyFormatter.format(1250, 'EUR'));
      expect(line('amount'), isNot(contains('12.50')));
      expect(line('amount'), isNot(contains('EUR')));
      expect(line('category'), 'Altro');
      expect(line('kind'), 'Di gruppo');
      expect(line('people'), 'yato, leo');
      expect(line('status'), 'Già pagata');
      expect(tester.takeException(), isNull);
    }, skip: !amaterasuPreview);
  }
}
