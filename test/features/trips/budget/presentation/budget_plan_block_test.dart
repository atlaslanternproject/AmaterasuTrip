// Test del budget per categoria (Budget 2, punti 1-3, 1.109.0): previsto e
// speso per categoria, avviso nella pagina quando si supera il previsto,
// "Imposta" solo per l'organizzatore nel budget di gruppo.

import 'package:amaterasutrip/features/trips/budget/models/budget_plan.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_plan_block.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/fake_budget_api.dart';

Future<void> open(WidgetTester tester, FakeBudgetApi api) async {
  await tester.pumpWidget(
    MaterialApp(
      locale: const Locale('it'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(
        body: SingleChildScrollView(
          child: BudgetPlanBlock(
            api: api,
            personal: false,
            spent: const {'food': 62000, 'transport': 10000},
            target: 'EUR',
            partial: false,
            labelOf: (c) => c,
            categories: const ['food', 'transport'],
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  test('row: over the plan', () {
    const row = BudgetPlanRow('food', 50000, 62000);
    expect((row.exceeded, row.over), (true, 12000));
  });

  testWidgets('spent vs planned, alert, owner can set', (tester) async {
    final api = FakeBudgetApi()
      ..groupPlan = const BudgetPlan(
        currency: 'EUR',
        categories: {'food': 50000, 'transport': 30000},
      );
    await open(tester, api);
    expect(find.byKey(const Key('budget-plan-alert')), findsOneWidget);
    expect(find.text('1 categoria oltre il previsto'), findsOneWidget);
    expect(find.textContaining('Oltre il previsto di'), findsOneWidget);
    expect(find.byKey(const Key('budget-plan-edit')), findsOneWidget);
    await tester.tap(find.byKey(const Key('budget-plan-edit')));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const Key('budget-plan-field-transport')),
      '5',
    );
    await tester.tap(find.byKey(const Key('budget-plan-save')));
    await tester.pumpAndSettle();
    expect(api.groupPlan!.categories, {'food': 50000, 'transport': 500});
  });

  testWidgets('a member sees the plan but cannot set it', (tester) async {
    final api = FakeBudgetApi()
      ..owner = false
      ..groupPlan = const BudgetPlan(
        currency: 'EUR',
        categories: {'food': 90000},
      );
    await open(tester, api);
    expect(find.byKey(const Key('budget-plan')), findsOneWidget);
    expect(find.byKey(const Key('budget-plan-edit')), findsNothing);
    expect(find.byKey(const Key('budget-plan-alert')), findsNothing);
  });
}
