// Spese v2, passo 2: la divisione (Uguale, Importi, %, Parti) in unità
// minime intere e il popup "Nuova spesa" a passi / "Spesa veloce", che
// salvano con BudgetApi.create come il dialogo di oggi.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';

import 'package:amaterasutrip/features/trips/budget/v2/spese_v2_expense_form.dart';
import 'package:amaterasutrip/features/trips/budget/v2/spese_v2_split.dart';

import '../support/fake_budget_api.dart';

Widget _opener(FakeBudgetApi api, {bool quick = false}) => budgetTestApp(
  Builder(
    builder: (context) => TextButton(
      onPressed: () => showDialog<bool>(
        context: context,
        builder: (_) => Dialog(
          child: SpeseV2ExpenseForm(api: api, currency: 'EUR', quick: quick),
        ),
      ),
      child: const Text('open'),
    ),
  ),
);

void main() {
  group('speseV2Shares', () {
    test('equal: null, the server divides as today', () {
      expect(
        speseV2Shares(
          mode: SpeseV2SplitMode.equal,
          total: 1000,
          participants: ['A', 'B'],
          values: const {},
        ),
        isNull,
      );
    });

    test('amounts must make the whole expense', () {
      expect(
        speseV2Shares(
          mode: SpeseV2SplitMode.amounts,
          total: 1000,
          participants: ['A', 'B'],
          values: {'A': 700, 'B': 300},
        ),
        {'A': 700, 'B': 300},
      );
      expect(
        () => speseV2Shares(
          mode: SpeseV2SplitMode.amounts,
          total: 1000,
          participants: ['A', 'B'],
          values: {'A': 700, 'B': 299},
        ),
        throwsFormatException,
      );
    });

    test('percent and parts sum back to the total', () {
      final percent = speseV2Shares(
        mode: SpeseV2SplitMode.percent,
        total: 1000,
        participants: ['A', 'B', 'C'],
        values: {'A': 3334, 'B': 3333, 'C': 3333},
      )!;
      expect(percent.values.reduce((a, b) => a + b), 1000);
      final parts = speseV2Shares(
        mode: SpeseV2SplitMode.parts,
        total: 1001,
        participants: ['A', 'B'],
        values: {'A': 2, 'B': 1},
      )!;
      expect(parts, {'A': 668, 'B': 333});
    });

    test('equal preview gives the leftover cents in uid order', () {
      expect(speseV2EqualPreview(1000, ['B', 'A', 'C']), {
        'A': 334,
        'B': 333,
        'C': 333,
      });
    });
  });

  testWidgets('quick expense saves the amount, split among everyone', (
    tester,
  ) async {
    final api = FakeBudgetApi(
      members: const [
        {'uid': 'A', 'name': 'yato'},
        {'uid': 'B', 'name': 'leo'},
      ],
    );
    await tester.pumpWidget(_opener(api, quick: true));
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('spese-v2-amount')), '12,50');
    await tester.enterText(find.byKey(const Key('spese-v2-title')), 'Gelato');
    await tester.tap(find.byKey(const Key('spese-v2-save')));
    await tester.pumpAndSettle();
    final saved = api.createdExpenses.single;
    expect(saved['minorUnits'], 1250);
    expect(saved['title'], 'Gelato');
    expect(saved['shared'], isTrue);
    expect(saved['participants'], ['A', 'B']);
    expect(saved['customShares'], isNull);
    expect(saved['status'], 'paid');
    expect(find.byType(SpeseV2ExpenseForm), findsNothing);
  });

  testWidgets('new expense goes step by step and stops on a missing amount', (
    tester,
  ) async {
    final api = FakeBudgetApi(
      members: const [
        {'uid': 'A', 'name': 'yato'},
      ],
    );
    await tester.pumpWidget(_opener(api));
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('spese-v2-amount')), findsOneWidget);
    await tester.tap(find.byKey(const Key('spese-v2-step-next')));
    await tester.pumpAndSettle();
    // Giro 20 (punto 28): Avanti now stops on the step with the amount.
    if (amaterasuModuliChiariEnabled) {
      expect(find.byKey(const Key('spese-v2-amount')), findsOneWidget);
      expect(api.createdExpenses, isEmpty);
      return;
    }
    expect(find.byKey(const Key('spese-v2-status-paid')), findsOneWidget);
    await tester.tap(find.byKey(const Key('spese-v2-status-planned')));
    await tester.tap(find.byKey(const Key('spese-v2-step-next')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('spese-v2-split-equal')), findsOneWidget);
    await tester.tap(find.byKey(const Key('spese-v2-step-next')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('spese-v2-receipt')), findsOneWidget);
    await tester.tap(find.byKey(const Key('spese-v2-save')));
    await tester.pumpAndSettle();
    expect(api.createdExpenses, isEmpty);
    expect(find.byKey(const Key('spese-v2-editor-error')), findsWidgets);
  });
}
