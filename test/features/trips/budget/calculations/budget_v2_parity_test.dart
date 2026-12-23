// Spese v2, passo 1d: "Conti più corti" e regola dei 3 giorni contro gli
// stessi casi del server (test/fixtures/budget_v2_parity.json, letti anche
// da functions/test/budget-v2-parity.test.cjs).

import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/features/trips/budget/calculations/budget_min_transfers.dart';
import 'package:amaterasutrip/features/trips/budget/policies/expense_revision_auto_apply_policy.dart';

void main() {
  final fixture =
      jsonDecode(File('test/fixtures/budget_v2_parity.json').readAsStringSync())
          as Map<String, dynamic>;

  for (final c in fixture['transferCases'] as List) {
    test('transfers: ${c['name']}', () {
      final debts = [
        for (final d in c['debts'] as List)
          (d[0] as String, d[1] as String, d[2] as int),
      ];
      final expected = [
        for (final t in c['transfers'] as List)
          BudgetTransfer(t[0] as String, t[1] as String, t[2] as int),
      ];
      final transfers = budgetMinTransfers(budgetNetBalances(debts));
      expect(transfers, expected);
      // Never more transfers than the debts themselves.
      expect(transfers.length, lessThanOrEqualTo(debts.length));
    });
  }

  for (final c in fixture['revisionCases'] as List) {
    test('revision: ${c['name']}', () {
      final start = DateTime.utc(2026, 12, 1);
      final outcome = ExpenseRevisionAutoApplyPolicy.outcome(
        proposedAt: start,
        now: start.add(Duration(hours: c['hours'] as int)),
        rejectedBy: c['rejected'] as bool,
        ownerDecision: c['owner'] as bool?,
      );
      expect(outcome.name, c['outcome']);
    });
  }
}
