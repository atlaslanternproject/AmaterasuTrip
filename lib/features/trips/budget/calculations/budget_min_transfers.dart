// "Conti più corti" (Spese v2, passo 1b): dal saldo di ognuno (quanto deve
// ricevere, positivo, o restituire, negativo) propone il minor numero di
// rimborsi: chi deve di più paga a chi deve ricevere di più. Solo lettura,
// unità minime intere; stessa regola sul server (budget-min-transfers.ts).

/// One proposed reimbursement (minor units of one currency).
class BudgetTransfer {
  const BudgetTransfer(this.fromUid, this.toUid, this.minorUnits);

  final String fromUid;
  final String toUid;
  final int minorUnits;

  @override
  bool operator ==(Object other) =>
      other is BudgetTransfer &&
      other.fromUid == fromUid &&
      other.toUid == toUid &&
      other.minorUnits == minorUnits;

  @override
  int get hashCode => Object.hash(fromUid, toUid, minorUnits);

  @override
  String toString() => '$fromUid->$toUid:$minorUnits';
}

/// Net balance of each person from the debts (debtor, creditor, amount).
Map<String, int> budgetNetBalances(Iterable<(String, String, int)> debts) {
  final net = <String, int>{};
  for (final (debtor, creditor, amount) in debts) {
    if (amount <= 0 || debtor == creditor) continue;
    net[debtor] = (net[debtor] ?? 0) - amount;
    net[creditor] = (net[creditor] ?? 0) + amount;
  }
  return net;
}

/// The fewest transfers that settle [net] (greedy, ties by uid).
List<BudgetTransfer> budgetMinTransfers(Map<String, int> net) {
  final payers = [
    for (final e in net.entries)
      if (e.value < 0) [e.key, -e.value],
  ];
  final takers = [
    for (final e in net.entries)
      if (e.value > 0) [e.key, e.value],
  ];
  int order(List<Object> a, List<Object> b) {
    final byAmount = (b[1] as int).compareTo(a[1] as int);
    return byAmount != 0
        ? byAmount
        : (a[0] as String).compareTo(b[0] as String);
  }

  final result = <BudgetTransfer>[];
  while (payers.isNotEmpty && takers.isNotEmpty) {
    payers.sort(order);
    takers.sort(order);
    final p = payers.first;
    final t = takers.first;
    final amount = (p[1] as int) < (t[1] as int) ? p[1] as int : t[1] as int;
    result.add(BudgetTransfer(p[0] as String, t[0] as String, amount));
    p[1] = (p[1] as int) - amount;
    t[1] = (t[1] as int) - amount;
    if (p[1] == 0) payers.removeAt(0);
    if (t[1] == 0) takers.removeAt(0);
  }
  return result;
}
