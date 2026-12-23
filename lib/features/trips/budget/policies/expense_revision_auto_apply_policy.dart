// Modifiche alle spese di gruppo (Spese v2, passo 1c, decisione dell'11/12/
// 2026): se nessuno rifiuta entro 3 giorni la modifica vale da sola;
// l'organizzatore del viaggio può approvarla o rifiutarla prima. Controllo
// "alla lettura": solo calcolo, stessa regola sul server
// (budget-revision-auto-apply.ts).

enum ExpenseRevisionOutcome { pending, applied, rejected }

abstract final class ExpenseRevisionAutoApplyPolicy {
  /// Days after which a modification nobody rejected applies by itself.
  static const days = 3;

  /// The state of a proposal made at [proposedAt], seen at [now].
  /// [rejectedBy]: an affected traveler said no; [ownerDecision]: the
  /// organiser approved (true) or rejected (false) it, null if not yet.
  static ExpenseRevisionOutcome outcome({
    required DateTime proposedAt,
    required DateTime now,
    required bool rejectedBy,
    bool? ownerDecision,
  }) {
    if (ownerDecision == false || rejectedBy) {
      return ExpenseRevisionOutcome.rejected;
    }
    if (ownerDecision == true) return ExpenseRevisionOutcome.applied;
    return now.difference(proposedAt) >= const Duration(days: days)
        ? ExpenseRevisionOutcome.applied
        : ExpenseRevisionOutcome.pending;
  }
}
