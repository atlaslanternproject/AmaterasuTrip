// Spese v2, blocco H: la riga della card di una spesa con "pagato da" e
// "tua parte" (solo mostrata, calcolata dal server).

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/features/trips/budget/v2/spese_v2_card_line.dart';

import '../support/fake_budget_api.dart';
import '../../../../support/soldi_v2.dart';

final _data = <String, dynamic>{
  'snapshot': {
    'total': eur(4200),
    'shares': {'A': eur(1400), 'B': eur(1400), 'C': eur(1400)},
    'advances': {'B': eur(4200)},
  },
};

void main() {
  test('tua parte: solo se partecipi', () {
    expect(speseV2YourShare(_data, 'A'), (1400, 'EUR'));
    expect(speseV2YourShare(_data, 'Z'), isNull);
  });

  testWidgets('Cibo · pagato da yato e tua parte', (tester) async {
    final api = FakeBudgetApi(
      uid: 'A',
      members: [
        {'uid': 'A', 'name': 'anna'},
        {'uid': 'B', 'name': 'yato'},
      ],
    );
    await tester.pumpWidget(
      budgetTestApp(
        SpeseV2CardLine(
          api: api,
          data: _data,
          category: 'Cibo',
          private: false,
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Cibo · pagato da yato'), findsOneWidget);
    expect(
      find.textContaining(soldi('tua parte 14,00', 'tua parte 14$nb€')),
      findsOneWidget,
    );
  });

  testWidgets('spesa personale: solo la categoria', (tester) async {
    final api = FakeBudgetApi(uid: 'A', members: const []);
    await tester.pumpWidget(
      budgetTestApp(
        SpeseV2CardLine(api: api, data: _data, category: 'Cibo', private: true),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Cibo'), findsOneWidget);
    expect(find.byKey(const Key('spese-v2-your-share')), findsNothing);
  });
}
