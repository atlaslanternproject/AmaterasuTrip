// Test automatici di budget_money_formatter (trips/budget/calculations).
// Casi, ad esempio: "EUR uses two decimal places", "JPY uses no decimal places".

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:amaterasutrip/features/trips/budget/calculations/budget_money_formatter.dart';

/// Lancio 2.0.0: with the 2.0.0 interface (formattatori) the same amounts
/// read with the symbol, thousands and a space that never breaks; the old
/// text stays checked with AMATERASU_ANTEPRIMA=false.
String _m(String old, String v2) => amaterasuFormattatoriEnabled ? v2 : old;
const _nb = '\u00A0';

void main() {
  test('EUR uses two decimal places', () {
    expect(
      BudgetMoneyFormatter.format(12345, 'EUR'),
      _m('123,45 EUR', '123,45$_nb€'),
    );
  });

  test('JPY uses no decimal places', () {
    expect(
      BudgetMoneyFormatter.format(12345, 'JPY'),
      _m('12345 JPY', '12.345$_nb¥'),
    );
  });

  test('KWD uses three decimal places', () {
    expect(
      BudgetMoneyFormatter.format(12345, 'KWD'),
      _m('12,345 KWD', '12,345${_nb}KWD'),
    );
  });

  test('negative values and zero', () {
    expect(
      BudgetMoneyFormatter.format(-125, 'EUR'),
      _m('-1,25 EUR', '-1,25$_nb€'),
    );
    expect(BudgetMoneyFormatter.format(0, 'JPY'), _m('0 JPY', '0$_nb¥'));
  });

  test('dot separator preserves existing presentation', () {
    expect(
      BudgetMoneyFormatter.format(125, 'EUR', decimalSeparator: '.'),
      _m('1.25 EUR', '1.25$_nb€'),
    );
  });

  test('editable amount excludes currency', () {
    expect(
      BudgetMoneyFormatter.format(125, 'EUR', includeCurrency: false),
      '1,25',
    );
  });

  test('negative editable amount', () {
    expect(
      BudgetMoneyFormatter.format(-125, 'EUR', includeCurrency: false),
      '-1,25',
    );
  });

  test('unsupported currency fails explicitly', () {
    expect(() => BudgetMoneyFormatter.format(100, 'XYZ'), throwsArgumentError);
  });

  test('unsupported separator fails explicitly', () {
    expect(
      () => BudgetMoneyFormatter.format(100, 'EUR', decimalSeparator: ';'),
      throwsArgumentError,
    );
  });
}
