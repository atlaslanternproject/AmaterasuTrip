// "Crea spesa" dalle card delle sezioni nei test: prima il pulsante sotto
// la card, nella 2.0.0 l'icona rapida con il menu. Poi chi partecipa nel
// popup di prima (BudgetTravelerTile) o nel modulo Spese v2 (caselle).

import 'package:amaterasutrip/features/trips/budget/presentation/budget_create_dialog.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_traveler_tile.dart';
import 'package:amaterasutrip/features/trips/budget/v2/spese_v2_expense_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'amaterasu_steps.dart';

/// Opens "Crea spesa" (or "Collega spesa esistente") for item [id] of the
/// section [prefix], as a person would.
Future<void> openSectionExpense(
  WidgetTester tester,
  String prefix,
  String id, {
  bool create = true,
}) async {
  final old = find.byKey(
    Key('$prefix-expense-${create ? 'create' : 'link'}-$id'),
  );
  if (old.evaluate().isNotEmpty) {
    await tester.ensureVisible(old);
    await tester.tap(old);
  } else {
    final quick = find.byKey(Key('$prefix-quick-expense-$id'));
    await tester.ensureVisible(quick);
    await tester.tap(quick);
    await tester.pumpAndSettle();
    await tester.tap(
      find.text(create ? 'Crea spesa' : 'Collega spesa esistente').last,
    );
  }
  await tester.pumpAndSettle();
}

/// The new expense may also be personal (not only shared).
Future<bool> expenseCanBePersonal(WidgetTester tester) async {
  final v2 = find.byType(SpeseV2ExpenseForm);
  if (v2.evaluate().isEmpty) {
    return !tester
        .widget<BudgetCreateDialog>(find.byType(BudgetCreateDialog))
        .sharedOnly;
  }
  // Spese v2: "Di gruppo" / "Solo mia" in the second step.
  await _amount(tester);
  await tester.tap(find.byKey(const Key('spese-v2-step-next')));
  await tester.pumpAndSettle();
  return find
      .descendant(of: v2, matching: find.text('Solo mia'))
      .evaluate()
      .isNotEmpty;
}

Future<void> _amount(WidgetTester tester) async {
  await reachKey(tester, 'spese-v2-amount');
  await tester.enterText(find.byKey(const Key('spese-v2-amount')), '10');
  await tester.pumpAndSettle();
}

/// Goes to the travelers of the new expense and returns how many can be
/// chosen and how many are chosen after touching the second one (old
/// popup) or with every traveler already in (Spese v2).
Future<({int shown, int chosen})> expenseTravelers(WidgetTester tester) async {
  final v2 = find.byType(SpeseV2ExpenseForm);
  if (v2.evaluate().isEmpty) {
    final next = find.byType(FilledButton).last;
    await tester.ensureVisible(next);
    await tester.tap(next);
    await tester.pumpAndSettle();
    final tiles = find.byType(BudgetTravelerTile);
    final shown = tiles.evaluate().length;
    if (shown > 1) {
      await tester.ensureVisible(tiles.at(1));
      await tester.tap(tiles.at(1));
      await tester.pumpAndSettle();
    }
    final chosen = tester
        .widgetList<BudgetTravelerTile>(tiles)
        .where((t) => t.selected)
        .length;
    return (shown: shown, chosen: chosen);
  }
  await _amount(tester);
  await reachKey(tester, 'spese-v2-split-equal');
  final boxes = find.descendant(of: v2, matching: find.byType(Checkbox));
  final all = tester.widgetList<Checkbox>(boxes);
  return (shown: all.length, chosen: all.where((b) => b.value!).length);
}
