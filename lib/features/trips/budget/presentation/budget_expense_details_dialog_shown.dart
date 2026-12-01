// Parte di budget_expense_details_dialog.dart (1.110.1): quote e pagamenti
// nella stessa valuta del totale mostrato, con lo stesso tasso
// (budgetDisplayQuote) e l'originale in piccolo; la somma torna al totale
// convertito (BudgetConvertedSplit). Senza tasso: importi originali.

part of 'budget_expense_details_dialog.dart';

extension _BudgetExpenseDetailsDialogShown on BudgetExpenseDetailsDialog {
  Widget _shownRows(Map<String, dynamic> amounts, bool it) {
    final total = _asMap(_asMap(expense['snapshot'])['total']);
    final from = total['currency']?.toString() ?? '';
    final to = displayCurrency ?? from;
    final entries = amounts.entries.toList()
      ..sort((a, b) => a.key.compareTo(b.key));
    final parts = <MapEntry<String, int>>[];
    for (final e in entries) {
      final m = _asMap(e.value);
      if (m['currency'] != from || m['minorUnits'] is! int) {
        return _amountRows(amounts, it);
      }
      parts.add(MapEntry(e.key, m['minorUnits'] as int));
    }
    if (from.isEmpty || to == from || parts.isEmpty) {
      return _amountRows(amounts, it);
    }
    return FutureBuilder<BudgetFxQuote?>(
      future: budgetDisplayQuote(from: from, to: to, expense: expense),
      builder: (context, snap) {
        if (snap.connectionState != ConnectionState.done) {
          return _amountRows(amounts, it);
        }
        final shown = BudgetConvertedSplit.convert(parts, from, to, snap.data);
        if (shown == null) return _amountRows(amounts, it);
        return _amountRows(
          amounts,
          it,
          shown: {
            for (final p in parts)
              p.key: (
                BudgetMoneyFormatter.format(shown[p.key]!, to),
                '${budgetL10n(it).btAmountOriginal}: '
                    '${BudgetMoneyFormatter.format(p.value, from)}',
              ),
          },
        );
      },
    );
  }
}
