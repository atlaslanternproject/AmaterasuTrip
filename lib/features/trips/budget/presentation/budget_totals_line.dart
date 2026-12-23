// Una spesa dentro i totali del cruscotto, già convertita (quinto giro,
// blocco A): serve a "come si arriva a questo numero". Solo lettura.

/// One expense inside the totals, already converted to [target].
class BudgetTotalsLine {
  const BudgetTotalsLine({
    required this.title,
    required this.total,
    required this.myShare,
    required this.myAdvance,
    required this.advances,
  });

  final String title;
  final int total;
  final int myShare;
  final int myAdvance;

  /// Paid to the suppliers for this expense (all advances).
  final int advances;
}
