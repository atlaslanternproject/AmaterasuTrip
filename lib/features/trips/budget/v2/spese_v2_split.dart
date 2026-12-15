// Spese v2, passo 2a: come si divide una spesa (Uguale, Importi, %, Parti).
// Solo calcolo con i calcolatori di oggi, in unità minime intere: la parte
// di ognuno si vede già nel popup e va al server come quote.

import 'package:amaterasutrip/features/trips/budget/calculations/weighted_split_calculator.dart';

enum SpeseV2SplitMode { equal, amounts, percent, parts }

/// The share of each participant, or null for an equal split (the server
/// divides it as today). [values]: amounts (minor units), percent points
/// (100 = 1%) or parts, by uid.
Map<String, int>? speseV2Shares({
  required SpeseV2SplitMode mode,
  required int total,
  required List<String> participants,
  required Map<String, int> values,
}) {
  final picked = {for (final uid in participants) uid: values[uid] ?? 0};
  return switch (mode) {
    SpeseV2SplitMode.equal => null,
    SpeseV2SplitMode.amounts => _exact(total, picked),
    SpeseV2SplitMode.percent => WeightedSplitCalculator.fromPercent(
      total,
      picked,
    ),
    SpeseV2SplitMode.parts => WeightedSplitCalculator.split(total, picked),
  };
}

/// Equal split shown in the popup, the same rule as the server (the first
/// participants by uid get the cents left over).
Map<String, int> speseV2EqualPreview(int total, List<String> participants) {
  final sorted = [...participants]..sort();
  if (sorted.isEmpty) return {};
  final base = total ~/ sorted.length;
  final rest = total % sorted.length;
  return {
    for (var i = 0; i < sorted.length; i++)
      sorted[i]: base + (i < rest ? 1 : 0),
  };
}

/// Amounts typed by hand must make the whole expense, cent by cent.
Map<String, int> _exact(int total, Map<String, int> amounts) {
  final sum = amounts.values.fold<int>(0, (a, b) => a + b);
  if (sum != total || amounts.values.any((v) => v < 0)) {
    throw const FormatException('amounts');
  }
  return amounts;
}
