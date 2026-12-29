// Lancio 2.0.0: il percorso intero della divisione "Parti" nel modulo nuovo
// (SpeseV2ExpenseForm), come faceva il test del dialogo di prima: 100 € con
// 2 parti ad Anna e 1 a Bruno e Carla si salvano come 50 / 25 / 25 €, in
// unità minime intere.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/features/trips/budget/v2/spese_v2_expense_form.dart';

import '../support/fake_budget_api.dart';

Finder _valueOf(String name) => find.descendant(
  of: find.ancestor(of: find.text(name), matching: find.byType(Row)).first,
  matching: find.byType(TextField),
);

Future<void> _next(WidgetTester tester) async {
  await tester.tap(find.byKey(const Key('spese-v2-step-next')));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('parti: 2 ad Anna, 1 a Bruno e Carla diventano importi', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1000, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final api = FakeBudgetApi(
      members: const [
        {'uid': 'A', 'name': 'Anna'},
        {'uid': 'B', 'name': 'Bruno'},
        {'uid': 'C', 'name': 'Carla'},
      ],
    );
    await tester.pumpWidget(
      budgetTestApp(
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
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('spese-v2-amount')), '100');
    await tester.enterText(find.byKey(const Key('spese-v2-title')), 'Cena');
    await tester.pumpAndSettle();
    await _next(tester);
    await _next(tester);
    await tester.tap(find.byKey(const Key('spese-v2-split-parts')));
    await tester.pumpAndSettle();
    for (final (name, parts) in [
      ('Anna', '2'),
      ('Bruno', '1'),
      ('Carla', '1'),
    ]) {
      await tester.enterText(_valueOf(name), parts);
    }
    await tester.pumpAndSettle();
    await _next(tester);
    await tester.tap(find.byKey(const Key('spese-v2-save')));
    await tester.pumpAndSettle();
    final saved = api.createdExpenses.single;
    expect(saved['minorUnits'], 10000);
    expect(saved['participants'], unorderedEquals(['A', 'B', 'C']));
    expect(saved['customShares'], {'A': 5000, 'B': 2500, 'C': 2500});
  });
}
