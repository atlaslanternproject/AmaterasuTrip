// Costi del report del viaggio (terzo giro, blocco C): costo previsto e
// spesa collegata nella valuta originale, con l'equivalente nella valuta
// del viaggio (solo da mostrare), e il totale della sezione diviso per
// valuta: valute diverse non si sommano mai (i calcoli restano sul server).

import 'package:amaterasutrip/features/trips/budget/data/budget_fx_service.dart';

/// An amount in minor units with its currency.
typedef TripPdfMoney = ({int minor, String currency});

class TripPdfCosts {
  const TripPdfCosts({
    required this.tripCurrency,
    required this.format,
    this.quotes = const {},
    this.expenses = const {},
  });

  /// Currency of the trip ('' when unknown: no equivalent shown).
  final String tripCurrency;

  /// Formats minor units, e.g. "120,00 EUR".
  final String Function(int minor, String currency) format;

  /// Currency -> latest quote to the trip currency (one per currency).
  final Map<String, BudgetFxQuote> quotes;

  /// Linked shared expense id -> its document.
  final Map<String, Map<String, dynamic>> expenses;

  static TripPdfMoney? planned(int? minor, String? currency) =>
      minor == null || currency == null || currency.isEmpty
      ? null
      : (minor: minor, currency: currency);

  /// Total of the linked expense (not cancelled), if visible.
  TripPdfMoney? spent(String? expenseId) {
    final doc = expenseId == null ? null : expenses[expenseId];
    if (doc == null || doc['lifecycle'] == 'cancelled') return null;
    final snapshot = doc['snapshot'];
    final total = snapshot is Map ? snapshot['total'] : null;
    final minor = total is Map ? total['minorUnits'] : null;
    final currency = total is Map ? total['currency'] : null;
    if (minor is! int || currency is! String) return null;
    return (minor: minor, currency: currency);
  }

  /// "120,00 USD (≈ 110,40 EUR)"; the equivalent only when it is known.
  String amount(TripPdfMoney m, {Map<String, dynamic>? expense}) {
    final text = format(m.minor, m.currency);
    if (tripCurrency.isEmpty || m.currency == tripCurrency) return text;
    final locked = BudgetFxQuote.fromLocked(expense?['fxHistorical']);
    final fx =
        locked != null &&
            locked.base == m.currency &&
            locked.quote == tripCurrency
        ? locked
        : quotes[m.currency];
    final converted = BudgetFxService.convertMinor(
      m.minor,
      m.currency,
      tripCurrency,
      fx,
    );
    return converted == null
        ? text
        : '$text (≈ ${format(converted, tripCurrency)})';
  }

  /// Cell of one row: planned and spent, each with its label.
  String cell({
    required TripPdfMoney? planned,
    required String? expenseId,
    required String Function(String amount) plannedLabel,
    required String Function(String amount) spentLabel,
  }) {
    final paid = spent(expenseId);
    return [
      if (planned != null) plannedLabel(amount(planned)),
      if (paid != null) spentLabel(amount(paid, expense: expenses[expenseId])),
    ].join(' · ');
  }

  /// Sums by currency, in the order the currencies first appear.
  static Map<String, int> sum(Iterable<TripPdfMoney?> values) {
    final out = <String, int>{};
    for (final v in values) {
      if (v == null) continue;
      out[v.currency] = (out[v.currency] ?? 0) + v.minor;
    }
    return out;
  }

  /// "300,00 EUR + 20.000 JPY" ('' when empty).
  String sumText(Map<String, int> sums) =>
      [for (final e in sums.entries) format(e.value, e.key)].join(' + ');

  /// Total cell of a section: planned and spent, by currency.
  String total({
    required Iterable<TripPdfMoney?> planned,
    required Iterable<String?> expenseIds,
    required String Function(String amount) plannedLabel,
    required String Function(String amount) spentLabel,
  }) {
    final p = sumText(sum(planned));
    // One expense linked twice counts once.
    final s = sumText(sum(expenseIds.whereType<String>().toSet().map(spent)));
    return [
      if (p.isNotEmpty) plannedLabel(p),
      if (s.isNotEmpty) spentLabel(s),
    ].join(' · ');
  }
}
