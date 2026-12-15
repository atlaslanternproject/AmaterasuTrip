// "Conti più corti" (Spese v2, passo 1b): il minor numero di rimborsi per
// chiudere i saldi, chi deve di più paga a chi deve ricevere di più. Solo
// calcolo, stessa regola dell'app (budget_min_transfers.dart).

export interface Transfer {
  fromUid: string;
  toUid: string;
  minorUnits: number;
}

/**
 * Net balance of each person from the debts.
 *
 * @param {Array} debts [debtor, creditor, minorUnits] triples.
 * @return {Map} Positive: to receive; negative: to give back.
 */
export function netBalances(
  debts: Array<[string, string, number]>,
): Map<string, number> {
  const net = new Map<string, number>();
  for (const [debtor, creditor, amount] of debts) {
    if (amount <= 0 || debtor === creditor) continue;
    net.set(debtor, (net.get(debtor) ?? 0) - amount);
    net.set(creditor, (net.get(creditor) ?? 0) + amount);
  }
  return net;
}

/**
 * The fewest transfers that settle the balances (ties by uid).
 *
 * @param {Map} net Net balances in minor units.
 * @return {Transfer[]} Proposed reimbursements.
 */
export function minTransfers(net: Map<string, number>): Transfer[] {
  const payers: Array<[string, number]> = [];
  const takers: Array<[string, number]> = [];
  for (const [uid, value] of net) {
    if (value < 0) payers.push([uid, -value]);
    if (value > 0) takers.push([uid, value]);
  }
  const order = (a: [string, number], b: [string, number]) =>
    b[1] - a[1] || (a[0] < b[0] ? -1 : a[0] > b[0] ? 1 : 0);
  const result: Transfer[] = [];
  while (payers.length > 0 && takers.length > 0) {
    payers.sort(order);
    takers.sort(order);
    const p = payers[0];
    const t = takers[0];
    const amount = Math.min(p[1], t[1]);
    result.push({fromUid: p[0], toUid: t[0], minorUnits: amount});
    p[1] -= amount;
    t[1] -= amount;
    if (p[1] === 0) payers.shift();
    if (t[1] === 0) takers.shift();
  }
  return result;
}
