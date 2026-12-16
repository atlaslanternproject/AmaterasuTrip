// Spese v2, passo 3: "Conti più corti" sui debiti rimasti (meno i rimborsi
// confermati) e la card "La tua situazione" con l'interruttore, ricordato
// per viaggio (blocco H).

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:amaterasutrip/features/trips/budget/calculations/budget_min_transfers.dart';
import 'package:amaterasutrip/features/trips/budget/calculations/budget_user_balances.dart';
import 'package:amaterasutrip/features/trips/budget/v2/spese_v2_settle_up.dart';
import 'package:amaterasutrip/features/trips/budget/v2/spese_v2_situation.dart';

import '../support/fake_budget_api.dart';

Map<String, dynamic> _paid(String payer, Map<String, int> shares) {
  final total = shares.values.fold(0, (a, b) => a + b);
  return {
    'snapshot': {
      'status': 'paid',
      'total': eur(total),
      'shares': {for (final s in shares.entries) s.key: eur(s.value)},
      'advances': {payer: eur(total)},
    },
  };
}

void main() {
  // A paid 30 for A,B,C; B paid 30 for A,B,C: C owes 10 to A and 10 to B,
  // A and B are even with each other.
  final expenses = {
    'e1': _paid('A', {'A': 1000, 'B': 1000, 'C': 1000}),
    'e2': _paid('B', {'A': 1000, 'B': 1000, 'C': 1000}),
  };

  test('settle-up nets the debts of all expenses', () {
    final out = speseV2SettleUp(expenses: expenses, refunds: const {});
    expect(out['EUR'], const [
      BudgetTransfer('C', 'A', 1000),
      BudgetTransfer('C', 'B', 1000),
    ]);
  });

  test('confirmed reimbursements are left out, pending ones are not', () {
    final out = speseV2SettleUp(
      expenses: expenses,
      refunds: {
        'e1': [
          {
            'debtorUid': 'C',
            'creditorUid': 'A',
            'minorUnits': 1000,
            'status': 'confirmed',
          },
        ],
        'e2': [
          {
            'debtorUid': 'C',
            'creditorUid': 'B',
            'minorUnits': 1000,
            'status': 'pending',
          },
        ],
      },
    );
    expect(out['EUR'], const [BudgetTransfer('C', 'B', 1000)]);
  });

  testWidgets('situation shows what you owe and the shortest settle-up', (
    tester,
  ) async {
    final balances = BudgetUserBalances.compute(
      expenses: expenses,
      refunds: const {},
      uid: 'C',
    );
    await tester.pumpWidget(
      budgetTestApp(
        SpeseV2Situation(
          balances: balances,
          transfers: speseV2SettleUp(expenses: expenses, refunds: const {}),
          names: const {'A': 'yato', 'B': 'leo', 'C': 'mio'},
        ),
      ),
    );
    expect(find.textContaining('Devi restituire'), findsOneWidget);
    expect(find.textContaining('Bastano 2 rimborsi'), findsOneWidget);
    expect(
      find.textContaining('Con 2 rimborsi siete tutti pari'),
      findsOneWidget,
    );
    expect(find.textContaining('mio → yato'), findsOneWidget);
    await tester.tap(find.byKey(const Key('spese-v2-shortest')));
    await tester.pump();
    expect(find.textContaining('mio → yato'), findsNothing);
  });

  testWidgets('Conti più corti spento resta spento per lo stesso viaggio', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final balances = BudgetUserBalances.compute(
      expenses: expenses,
      refunds: const {},
      uid: 'C',
    );
    Widget app(String trip) => budgetTestApp(
      SpeseV2Situation(
        key: ValueKey(trip),
        balances: balances,
        transfers: speseV2SettleUp(expenses: expenses, refunds: const {}),
        names: const {'A': 'yato', 'B': 'leo', 'C': 'mio'},
        tripId: trip,
      ),
    );
    await tester.pumpWidget(app('t1'));
    await tester.tap(find.byKey(const Key('spese-v2-shortest')));
    await tester.pumpAndSettle();
    await tester.pumpWidget(app('t2'));
    await tester.pumpAndSettle();
    expect(find.textContaining('mio → yato'), findsOneWidget);
    await tester.pumpWidget(app('t1'));
    await tester.pumpAndSettle();
    expect(find.textContaining('mio → yato'), findsNothing);
  });
}
