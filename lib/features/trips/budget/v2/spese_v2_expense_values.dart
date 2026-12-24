// Parte di SpeseV2ExpenseForm: legge i valori scritti (importo totale e
// valore di ogni persona nel modo scelto) in unità minime intere; 0 o
// null quando il testo è vuoto o sbagliato.

part of 'spese_v2_expense_form.dart';

extension _Values on _FormState {
  TextEditingController _valueOf(String uid) =>
      _values.putIfAbsent(uid, TextEditingController.new);

  int? get _total {
    try {
      return BudgetMoneyInput.parse(_amount.text, widget.currency);
    } catch (_) {
      return null;
    }
  }

  /// Value typed for [uid] in the chosen mode (minor units, basis points
  /// or parts); 0 when empty or wrong.
  int _typed(String uid) {
    final text = _valueOf(uid).text.trim();
    if (text.isEmpty) return 0;
    try {
      return switch (_mode) {
        SpeseV2SplitMode.parts => int.parse(text),
        SpeseV2SplitMode.percent => BudgetMoneyInput.parse(text, 'EUR'),
        _ => BudgetMoneyInput.parse(text, widget.currency, allowZero: true),
      };
    } catch (_) {
      return 0;
    }
  }
}
