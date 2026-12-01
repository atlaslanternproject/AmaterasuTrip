// Divisione per percentuali o per parti (Budget 2, punto 4, 1.110.0):
// trasforma pesi (es. 2 parti a Yato, 1 a Leo; oppure 50 % / 25 % / 25 %)
// in importi per persona PRIMA dell'invio, come "Per persona". Arrotonda
// come EqualSplitCalculator: a ognuno la parte intera, i centesimi che
// restano uno a testa ai primi nell'ordine dato. La somma torna sempre.

abstract final class WeightedSplitCalculator {
  /// Basis points of 100 % (two decimals: 33.33 % = 3333).
  static const fullPercent = 10000;

  /// Amounts in minor units for [weights] (same order), summing to [total].
  static Map<String, int> split(int total, Map<String, int> weights) {
    if (total < 0) throw ArgumentError('Expense amount cannot be negative.');
    if (weights.isEmpty) {
      throw ArgumentError('At least one participant is required.');
    }
    if (weights.values.any((w) => w < 0)) {
      throw ArgumentError('Weights cannot be negative.');
    }
    final sum = weights.values.fold<int>(0, (a, b) => a + b);
    if (sum <= 0) throw ArgumentError('At least one weight is required.');
    final big = BigInt.from(total);
    final out = <String, int>{
      for (final e in weights.entries)
        e.key: (big * BigInt.from(e.value) ~/ BigInt.from(sum)).toInt(),
    };
    var rest = total - out.values.fold<int>(0, (a, b) => a + b);
    // The remaining units, one each, to the first ones with a weight.
    for (final e in weights.entries) {
      if (rest == 0) break;
      if (e.value == 0) continue;
      out[e.key] = out[e.key]! + 1;
      rest--;
    }
    return out;
  }

  /// Percentages ("33,33") as basis points; they must make 100 %.
  static Map<String, int> fromPercent(int total, Map<String, int> points) {
    final sum = points.values.fold<int>(0, (a, b) => a + b);
    if (sum != fullPercent) {
      throw const FormatException('percent');
    }
    return split(total, points);
  }
}
