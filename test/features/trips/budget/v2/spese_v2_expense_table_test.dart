// Spese v2, passo 4b: la tabella delle spese per il computer (stessi
// filtri dell'elenco a schede, una riga per spesa).

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/features/trips/budget/presentation/budget_expense_filters.dart';
import 'package:amaterasutrip/features/trips/budget/v2/spese_v2_expense_table.dart';

import '../support/fake_budget_api.dart';

FakeDoc _expense(String id, String title, String status, int units) =>
    FakeDoc(id, {
      'title': title,
      'category': 'food',
      'participantUids': ['A'],
      'createdByUid': 'A',
      'visibility': 'shared',
      'version': 1,
      'createdAt': Timestamp.fromDate(DateTime(2026, 3, 2)),
      'snapshot': {
        'total': eur(units),
        'status': status,
        'shares': {'A': eur(units)},
        'advances': {'A': eur(units)},
      },
    });

void main() {
  testWidgets('una riga per spesa con stato e importo', (tester) async {
    final api = FakeBudgetApi(
      uid: 'A',
      members: [
        {'uid': 'A', 'name': 'anna'},
      ],
      shared: [
        _expense('e1', 'Ramen', 'paid', 1250),
        _expense('e2', 'Museo', 'planned', 900),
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
    expect(find.byKey(const Key('spese-v2-table')), findsOneWidget);
    expect(find.text('Ramen'), findsOneWidget);
    expect(find.text('Museo'), findsOneWidget);
    expect(find.textContaining('12,50'), findsOneWidget);
    expect(find.text('Stato'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('senza spese: solo il messaggio, niente tabella', (tester) async {
    final api = FakeBudgetApi(
      uid: 'A',
      members: [
        {'uid': 'A', 'name': 'anna'},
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
    expect(find.byKey(const Key('spese-v2-table')), findsNothing);
  });
}
