// Test della divisione per percentuali e parti (Budget 2, punto 4,
// 1.110.0): la somma torna sempre al centesimo, i centesimi in più vanno
// ai primi nell'ordine dato (come EqualSplitCalculator), casi dispari.

import 'package:amaterasutrip/features/trips/budget/calculations/equal_split_calculator.dart';
import 'package:amaterasutrip/features/trips/budget/calculations/weighted_split_calculator.dart';
import 'package:amaterasutrip/features/trips/budget/models/money_amount.dart';
import 'package:flutter_test/flutter_test.dart';

int sum(Map<String, int> m) => m.values.fold(0, (a, b) => a + b);

void main() {
  test('100 EUR in 3 equal parts: same as the equal split', () {
    final parts = WeightedSplitCalculator.split(10000, {
      'a': 1,
      'b': 1,
      'c': 1,
    });
    expect(parts, {'a': 3334, 'b': 3333, 'c': 3333});
    final equal = EqualSplitCalculator.split(
      amount: MoneyAmount(currency: 'EUR', minorUnits: 10000),
      participantUids: const ['a', 'b', 'c'],
    );
    expect(parts, {for (final e in equal.entries) e.key: e.value.minorUnits});
  });

  test('2 parts to Yato, 1 to Leo', () {
    expect(WeightedSplitCalculator.split(10000, {'yato': 2, 'leo': 1}), {
      'yato': 6667,
      'leo': 3333,
    });
  });

  test('33,33 % + 33,33 % + 33,34 % of 100 EUR', () {
    final out = WeightedSplitCalculator.fromPercent(10000, {
      'a': 3333,
      'b': 3333,
      'c': 3334,
    });
    expect(out, {'a': 3333, 'b': 3333, 'c': 3334});
    expect(sum(out), 10000);
  });

  test('odd amounts always add up, zero weights get nothing', () {
    for (final total in [1, 7, 999, 10001, 123457]) {
      final out = WeightedSplitCalculator.split(total, {
        'a': 3,
        'b': 0,
        'c': 5,
        'd': 1,
      });
      expect(sum(out), total);
      expect(out['b'], 0);
    }
  });

  test('percentages not making 100 % and bad weights are refused', () {
    expect(
      () => WeightedSplitCalculator.fromPercent(100, {'a': 5000, 'b': 4000}),
      throwsFormatException,
    );
    expect(
      () => WeightedSplitCalculator.split(100, {'a': 0, 'b': 0}),
      throwsArgumentError,
    );
    expect(
      () => WeightedSplitCalculator.split(100, {'a': -1}),
      throwsArgumentError,
    );
  });
}
