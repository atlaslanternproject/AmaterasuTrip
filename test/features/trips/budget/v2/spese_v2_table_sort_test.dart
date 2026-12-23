// Spese v2, blocco H: l'ordine della tabella quando si tocca
// un'intestazione (importo per valuta, al contrario al secondo tocco).

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/features/trips/budget/presentation/budget_expense_filters.dart';
import 'package:amaterasutrip/features/trips/budget/v2/spese_v2_expense_table.dart';
import 'package:amaterasutrip/features/trips/budget/v2/spese_v2_table_sort.dart';

import '../support/fake_budget_api.dart';

Map<String, dynamic> _data(String title, String currency, int? units) => {
  'title': title,
  'snapshot': {
    if (units != null) 'total': {'currency': currency, 'minorUnits': units},
  },
};

FakeDoc _expense(String id, String title, int units) => FakeDoc(id, {
  'title': title,
  'category': 'food',
  'participantUids': ['A'],
  'createdByUid': 'A',
  'visibility': 'shared',
  'version': 1,
  'createdAt': Timestamp.fromDate(DateTime(2026, 3, 2)),
  'snapshot': {
    'total': eur(units),
    'status': 'paid',
    'shares': {'A': eur(units)},
    'advances': {'A': eur(units)},
  },
});

void main() {
  String label(SpeseV2Column c, Map<String, dynamic> d) => d['title'] as String;

  test('pagato da: username di chi ha anticipato', () {
    final data = {
      'snapshot': {
        'advances': {
          'A': {'currency': 'EUR', 'minorUnits': 500},
          'B': {'currency': 'EUR', 'minorUnits': 0},
        },
      },
    };
    expect(speseV2PayersOf(data, const {'A': 'anna', 'B': 'leo'}), 'anna');
    expect(speseV2PayersOf(const {}, const {}), '');
  });

  test('importi: prima la valuta, poi il valore; vuoti in fondo', () {
    final rows = [
      _data('a', 'JPY', 100),
      _data('b', 'EUR', 900),
      _data('c', 'EUR', 100),
      _data('d', 'EUR', null),
    ];
    List<String> sorted(bool asc) =>
        ([...rows]..sort(
              (x, y) => speseV2CompareBy(
                SpeseV2Column.amount,
                x,
                y,
                labelOf: label,
                ascending: asc,
              ),
            ))
            .map((r) => r['title'] as String)
            .toList();
    expect(sorted(true), ['c', 'b', 'a', 'd']);
    expect(sorted(false), ['b', 'c', 'a', 'd']);
  });

  testWidgets('tocco su Importo: ordina; secondo tocco: al contrario', (
    tester,
  ) async {
    final api = FakeBudgetApi(
      uid: 'A',
      members: [
        {'uid': 'A', 'name': 'anna'},
      ],
      shared: [
        _expense('e1', 'Ramen', 1250),
        _expense('e2', 'Museo', 900),
        _expense('e3', 'Treno', 3000),
      ],
    );
    await tester.pumpWidget(
      budgetTestApp(
        SpeseV2ExpenseTable(
          api: api,
          private: false,
          filters: const BudgetExpenseFilters(),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Pagato da'), findsOneWidget);
    expect(find.text('anna'), findsNWidgets(3));
    double y(String t) => tester.getTopLeft(find.text(t)).dy;
    await tester.tap(find.byKey(const Key('spese-v2-sort-amount')));
    await tester.pumpAndSettle();
    expect(y('Museo') < y('Ramen') && y('Ramen') < y('Treno'), isTrue);
    await tester.tap(find.byKey(const Key('spese-v2-sort-amount')));
    await tester.pumpAndSettle();
    expect(y('Treno') < y('Ramen') && y('Ramen') < y('Museo'), isTrue);
    await tester.tap(find.byKey(const Key('spese-v2-sort-title')));
    await tester.pumpAndSettle();
    expect(y('Museo') < y('Ramen') && y('Ramen') < y('Treno'), isTrue);
    expect(tester.takeException(), isNull);
  });
}
