// Giro 20 (punto 2): Nuova spesa ha di nuovo il campo Data nel passo 1,
// già su oggi; la data scelta si vede nel riepilogo e va al server.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';

import 'package:amaterasutrip/features/trips/budget/v2/spese_v2_expense_form.dart';

import '../budget/support/fake_budget_api.dart';

void main() {
  // The giro 20 changes are behind the 2.1.0 and preview switches: with
  // them off (check_all) these tests have nothing to check.
  group('giro 20', () {
    for (final width in [360.0, 390.0, 1280.0]) {
      testWidgets('date on step 1, in the summary, saved ($width px)', (
        tester,
      ) async {
        tester.view.physicalSize = Size(width, 900);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        final api = FakeBudgetApi(
          members: const [
            {'uid': 'A', 'name': 'yato'},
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
        final now = DateTime.now();
        expect(find.byKey(const Key('spese-v2-date')), findsOneWidget);
        await tester.enterText(find.byKey(const Key('spese-v2-amount')), '10');
        await tester.enterText(find.byKey(const Key('spese-v2-title')), 'Bus');
        await tester.tap(find.byKey(const Key('spese-v2-date')));
        await tester.pumpAndSettle();
        final day = now.day == 15 ? '16' : '15';
        await tester.tap(find.text(day).last);
        await tester.tap(find.text('OK'));
        await tester.pumpAndSettle();
        for (var i = 0; i < 3; i++) {
          await tester.tap(find.byKey(const Key('spese-v2-step-next')));
          await tester.pumpAndSettle();
        }
        expect(find.byKey(const Key('spese-v2-summary-date')), findsOneWidget);
        await tester.tap(find.byKey(const Key('spese-v2-save')));
        await tester.pumpAndSettle();
        final saved = api.createdExpenses.single['expenseDate'] as DateTime;
        expect(saved, DateTime(now.year, now.month, int.parse(day)));
      });
    }
  }, skip: !(amaterasu210 && amaterasuPreview));
}
