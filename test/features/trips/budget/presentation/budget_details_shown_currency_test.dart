// Test delle quote nella valuta di visualizzazione (1.110.1): nel dettaglio
// spesa "Come si divide la spesa" usa la stessa valuta e lo stesso tasso
// del totale, con l'originale in piccolo; la somma delle quote convertite
// torna al totale convertito, la differenza sulla prima quota.

import 'package:amaterasutrip/features/trips/budget/calculations/budget_converted_split.dart';
import 'package:amaterasutrip/features/trips/budget/data/budget_fx_service.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_expense_details_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/fake_budget_api.dart';
import '../../../../support/soldi_v2.dart';

final rate = BudgetFxQuote(
  base: 'JPY',
  quote: 'EUR',
  rate: 0.0057329,
  observedDate: DateTime(2026, 11, 30),
  requestedDate: null,
  source: 'test',
);

void main() {
  test('converted shares add up to the converted total', () {
    // 52 925 JPY in 4: 13 232 + 3 x 13 231.
    final shares = const [
      MapEntry('a', 13232),
      MapEntry('b', 13231),
      MapEntry('c', 13231),
      MapEntry('d', 13231),
    ];
    final out = BudgetConvertedSplit.convert(shares, 'JPY', 'EUR', rate)!;
    final total = BudgetFxService.convertMinor(52925, 'JPY', 'EUR', rate);
    expect(total, 30341);
    expect(out.values.fold<int>(0, (a, b) => a + b), total);
  });

  test('rounding difference goes on the first share', () {
    final half = BudgetFxQuote(
      base: 'JPY',
      quote: 'EUR',
      rate: 0.015,
      observedDate: DateTime(2026, 11, 30),
      requestedDate: null,
      source: 'test',
    );
    // Each 1 JPY = 1.5 cents -> 2 when alone; together 3 JPY = 4.5 -> 5.
    final out = BudgetConvertedSplit.convert(
      const [MapEntry('a', 1), MapEntry('b', 1), MapEntry('c', 1)],
      'JPY',
      'EUR',
      half,
    )!;
    expect(out, {'a': 1, 'b': 2, 'c': 2});
    expect(
      BudgetConvertedSplit.convert(
        const [MapEntry('a', 1)],
        'JPY',
        'EUR',
        null,
      ),
      isNull,
    );
  });

  testWidgets('details: shares in EUR with the original in small', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(900, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final api = FakeBudgetApi(
      members: const [
        {'uid': 'a', 'name': 'Yato'},
        {'uid': 'b', 'name': 'Hiyori'},
        {'uid': 'c', 'name': 'Yukine'},
        {'uid': 'd', 'name': 'Kofuku'},
      ],
    );
    Map<String, dynamic> jpy(int v) => {'currency': 'JPY', 'minorUnits': v};
    await tester.pumpWidget(
      budgetTestApp(
        BudgetExpenseDetailsDialog(
          expense: {
            'title': 'The Bridge Hotel Shinsaibashi',
            'category': 'accommodation',
            'expenseDate': '2026-11-20',
            'fxHistorical': {
              'base': 'JPY',
              'quote': 'EUR',
              'rate': 0.0057329,
              'date': '2026-11-20',
              'source': 'test',
            },
            'snapshot': {
              'status': 'planned',
              'total': jpy(52925),
              'shares': {
                'a': jpy(13232),
                'b': jpy(13231),
                'c': jpy(13231),
                'd': jpy(13231),
              },
              'advances': const {},
            },
          },
          expenseId: 'e1',
          api: api,
          isPrivate: false,
          displayCurrency: 'EUR',
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.textContaining('303,41'), findsWidgets);
    await tester.tap(find.text('Come si divide la spesa'));
    await tester.pumpAndSettle();
    expect(find.textContaining('75,86'), findsOneWidget);
    expect(find.textContaining('75,85'), findsNWidgets(3));
    expect(
      find.textContaining(
        soldi('Originale: 13232 JPY', 'Originale: 13.232$nb¥'),
      ),
      findsOneWidget,
    );
  });
}
