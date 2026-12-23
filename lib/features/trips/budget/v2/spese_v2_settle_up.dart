// Spese v2, passo 3b: "Conti più corti" sui conti di oggi. Prende quello
// che resta da rimborsare di ogni spesa di gruppo (debiti meno i rimborsi
// confermati), per valuta, e propone il minor numero di rimborsi. Solo
// lettura, unità minime intere: i rimborsi si segnano come oggi.

import 'dart:math' as math;

import 'package:amaterasutrip/features/trips/budget/calculations/budget_min_transfers.dart';
import 'package:amaterasutrip/features/trips/budget/calculations/budget_snapshot_debts.dart';

Map<String, dynamic> _asMap(Object? value) =>
    value is Map ? Map<String, dynamic>.from(value) : <String, dynamic>{};

/// The shortest settle-up of the shared [expenses], by currency (sorted).
Map<String, List<BudgetTransfer>> speseV2SettleUp({
  required Map<String, Map<String, dynamic>> expenses,
  required Map<String, List<Map<String, dynamic>>> refunds,
}) {
  final debts = <String, List<(String, String, int)>>{};
  for (final expense in expenses.entries) {
    final snapshot = _asMap(expense.value['snapshot']);
    final currency = _asMap(snapshot['total'])['currency']?.toString() ?? 'EUR';
    final list = refunds[expense.key] ?? const [];
    for (final debt in BudgetSnapshotDebts.allocate(snapshot)) {
      final confirmed = BudgetSnapshotDebts.sumFor(
        list,
        debt.debtorUid,
        debt.creditorUid,
        BudgetSnapshotDebts.settledStatuses,
      );
      final remaining = math.max(0, debt.minorUnits - confirmed);
      if (remaining == 0) continue;
      debts.putIfAbsent(currency, () => []).add((
        debt.debtorUid,
        debt.creditorUid,
        remaining,
      ));
    }
  }
  final currencies = debts.keys.toList()..sort();
  return {
    for (final currency in currencies)
      currency: budgetMinTransfers(budgetNetBalances(debts[currency]!)),
  };
}
