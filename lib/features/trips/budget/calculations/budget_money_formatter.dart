// Formatta gli importi (in centesimi o unità minime) senza usare
// numeri decimali, per evitare errori di arrotondamento. Quinto giro
// (blocco C): con amaterasuFormattatoriEnabled "6.120 €" come il glossario;
// senza valuta (campi da modificare) resta "6120,00".

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/format/amaterasu_format.dart';

import 'currency_minor_units.dart';

/// Formats accounting minor units without floating-point arithmetic.
///
/// It does not convert between currencies.
/// Unsupported currencies are rejected explicitly.
abstract final class BudgetMoneyFormatter {
  static String format(
    int minorUnits,
    String currency, {
    String decimalSeparator = ',',
    bool includeCurrency = true,
  }) {
    if (decimalSeparator != ',' && decimalSeparator != '.') {
      throw ArgumentError.value(
        decimalSeparator,
        'decimalSeparator',
        'Unsupported decimal separator',
      );
    }

    if (amaterasuFormattatoriEnabled && includeCurrency) {
      CurrencyMinorUnits.decimals(currency); // same rejection as before
      return amaterasuFormatSoldi(
        minorUnits,
        currency,
        decimalSeparator: decimalSeparator,
      );
    }
    final digits = CurrencyMinorUnits.decimals(currency);
    final factor = CurrencyMinorUnits.factor(currency);

    final sign = minorUnits < 0 ? '-' : '';
    final absolute = minorUnits.abs();
    final whole = absolute ~/ factor;
    final fraction = absolute % factor;

    final value = digits == 0
        ? '$sign$whole'
        : '$sign$whole$decimalSeparator${fraction.toString().padLeft(digits, '0')}';

    return includeCurrency ? '$value $currency' : value;
  }
}
