// Saldi personali dei conti (quanto devi e quanto ti devono, per valuta e
// persona, con la parte in attesa di conferma), estratti senza cambiamenti
// dal riepilogo dei conti del budget (BudgetUserSettlementSummary) per
// usarli anche nella Home del viaggio: stessi calcolatori, sola lettura.

import 'dart:math' as math;

import 'budget_snapshot_debts.dart';

/// Amounts by currency, then by person (minor units).
typedef BudgetPersonAmounts = Map<String, Map<String, int>>;

class BudgetUserBalances {
  BudgetUserBalances._();

  final BudgetPersonAmounts incoming = {};
  final BudgetPersonAmounts outgoing = {};
  final BudgetPersonAmounts incomingPending = {};
  final BudgetPersonAmounts outgoingPending = {};

  static Map<String, dynamic> _asMap(dynamic value) =>
      value is Map ? Map<String, dynamic>.from(value) : <String, dynamic>{};

  static void _add(
    BudgetPersonAmounts target,
    String currency,
    String person,
    int amount,
  ) {
    if (amount <= 0) return;
    final map = target.putIfAbsent(currency, () => {});
    map[person] = (map[person] ?? 0) + amount;
  }

  /// Balances of [uid] over the shared [expenses] (not cancelled) and the
  /// reimbursements of each expense, by expense ID.
  static BudgetUserBalances compute({
    required Map<String, Map<String, dynamic>> expenses,
    required Map<String, List<Map<String, dynamic>>> refunds,
    required String? uid,
  }) {
    final r = BudgetUserBalances._();
    for (final expense in expenses.entries) {
      final snapshot = _asMap(expense.value['snapshot']);
      final currency =
          _asMap(snapshot['total'])['currency']?.toString() ?? 'EUR';
      final list = refunds[expense.key] ?? [];
      for (final debt in BudgetSnapshotDebts.allocate(snapshot)) {
        final confirmed = BudgetSnapshotDebts.sumFor(
          list,
          debt.debtorUid,
          debt.creditorUid,
          BudgetSnapshotDebts.settledStatuses,
        );
        final pending = BudgetSnapshotDebts.sumFor(
          list,
          debt.debtorUid,
          debt.creditorUid,
          const {'pending'},
        );
        final remaining = math.max(0, debt.minorUnits - confirmed);
        final waiting = math.min(remaining, pending);
        if (debt.creditorUid == uid) {
          _add(r.incoming, currency, debt.debtorUid, remaining);
          _add(r.incomingPending, currency, debt.debtorUid, waiting);
        }
        if (debt.debtorUid == uid) {
          _add(r.outgoing, currency, debt.creditorUid, remaining);
          _add(r.outgoingPending, currency, debt.creditorUid, waiting);
        }
      }
    }
    return r;
  }

  /// Rows sorted by currency, then person, only positive amounts.
  static List<({String currency, String person, int value})> rows(
    BudgetPersonAmounts amounts,
  ) {
    final out = <({String currency, String person, int value})>[
      for (final entry in amounts.entries)
        for (final person in entry.value.entries)
          if (person.value > 0)
            (currency: entry.key, person: person.key, value: person.value),
    ];
    out.sort((a, b) {
      final currency = a.currency.compareTo(b.currency);
      return currency != 0 ? currency : a.person.compareTo(b.person);
    });
    return out;
  }
}
