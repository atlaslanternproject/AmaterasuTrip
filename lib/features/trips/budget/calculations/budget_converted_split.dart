// Quote di una spesa nella valuta di visualizzazione (1.110.1): ogni quota
// con lo stesso tasso del totale; la somma delle quote convertite torna
// esattamente al totale convertito e la differenza di arrotondamento va
// sulla prima quota (come EqualSplitCalculator). Solo per mostrarle: i
// saldi e i calcoli sul server restano nella valuta originale.

import '../data/budget_fx_service.dart';

abstract final class BudgetConvertedSplit {
  /// [parts] in the order shown, all in [from]; null when a rate is missing.
  static Map<String, int>? convert(
    List<MapEntry<String, int>> parts,
    String from,
    String to,
    BudgetFxQuote? fx,
  ) {
    if (parts.isEmpty) return const {};
    final out = <String, int>{};
    for (final p in parts) {
      final v = BudgetFxService.convertMinor(p.value, from, to, fx);
      if (v == null) return null;
      out[p.key] = v;
    }
    final whole = BudgetFxService.convertMinor(
      parts.fold<int>(0, (a, p) => a + p.value),
      from,
      to,
      fx,
    );
    if (whole == null) return null;
    final rest = whole - out.values.fold<int>(0, (a, b) => a + b);
    final first = parts.first.key;
    out[first] = out[first]! + rest;
    return out;
  }
}
