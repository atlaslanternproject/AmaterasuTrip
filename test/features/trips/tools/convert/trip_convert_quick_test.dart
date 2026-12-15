// Test del riquadro "Al volo" di Converti (blocco F): importi tondi per
// valuta e tre righe col tasso già letto (l'ultima al contrario).

import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/features/trips/budget/data/budget_fx_service.dart';
import 'package:amaterasutrip/features/trips/tools/convert/trip_convert_quick.dart';

void main() {
  test('importi tondi', () {
    expect(tripConvertRoundAmount('JPY'), 1000);
    expect(tripConvertRoundAmount('EUR'), 1000);
  });

  test('tre righe, senza tasso nessuna', () {
    final q = BudgetFxQuote(
      base: 'JPY',
      quote: 'EUR',
      rate: 1 / 163,
      observedDate: DateTime(2027, 4, 12),
      requestedDate: null,
      source: 'Frankfurter',
    );
    final rows = tripConvertQuickRows('JPY', 'EUR', q);
    expect(rows, hasLength(3));
    expect(rows.last.$2, contains('1630'.substring(0, 1)));
    expect(tripConvertQuickRows('JPY', 'EUR', null), isEmpty);
  });
}
