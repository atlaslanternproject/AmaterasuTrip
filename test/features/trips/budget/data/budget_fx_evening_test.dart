// Giro 20 (punto 1): di sera il fornitore del cambio dà già la data di
// domani. L'ultimo cambio (senza data) si accetta fino a domani; due giorni
// dopo no; per una data chiesta resta il controllo di prima.

import 'package:amaterasutrip/features/trips/budget/data/budget_fx_service.dart';
import 'package:flutter_test/flutter_test.dart';

BudgetFxService _at(String date) => BudgetFxService(
  now: () => DateTime(2026, 12, 26, 20, 42),
  load: (_) async => '{"date":"$date","base":"USD","quote":"JPY","rate":156.2}',
);

void main() {
  test('20:42, latest rate dated tomorrow: accepted', () async {
    final q = await _at('2026-12-27').latest('USD', 'JPY');
    expect(q.rate, 156.2);
    expect(BudgetFxService.isoDate(q.observedDate), '2026-12-27');
  });

  test('latest rate dated two days later: refused', () {
    expect(_at('2026-12-28').latest('USD', 'JPY'), throwsFormatException);
  });

  test('asked day: a rate dated tomorrow is still refused', () {
    expect(
      _at('2026-12-27').historical('USD', 'JPY', DateTime(2026, 12, 26)),
      throwsFormatException,
    );
  });
}
