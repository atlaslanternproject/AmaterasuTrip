// Dati dei costi del report (terzo giro, blocco C), letti solo quando si
// preme "PDF": le spese condivise in UNA lettura e un cambio per ogni
// valuta diversa da quella del viaggio (cache comune, mai uno per riga).

import 'package:amaterasutrip/features/trips/budget/calculations/budget_money_formatter.dart';
import 'package:amaterasutrip/features/trips/budget/data/budget_fx_service.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_api.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_display_amount.dart';
import 'trip_export_data.dart';
import 'trip_pdf_costs.dart';

String _format(int minor, String currency) {
  try {
    return BudgetMoneyFormatter.format(minor, currency);
  } catch (_) {
    return '$minor $currency';
  }
}

/// Currencies of the planned costs (the expenses come later).
Set<String> _plannedCurrencies(TripExportData d) => {
  for (final s in d.stays) ?s.estimatedCostCurrency,
  for (final t in d.transports) ?t.estimatedCostCurrency,
  for (final r in d.reservations) ?r.estimatedCostCurrency,
  for (final r in d.restaurants) ?r.estimatedCostCurrency,
  for (final i in d.shopping) ?i.estimatedCostCurrency,
};

/// Expenses linked to the rows of the report.
Set<String> _linked(TripExportData d) => {
  for (final s in d.stays) ?s.expenseId,
  for (final t in d.transports) ?t.expenseId,
  for (final r in d.reservations) ?r.expenseId,
  for (final r in d.restaurants) ?r.expenseId,
  for (final i in d.shopping) ?i.expenseId,
};

/// Reads what the costs need; a missing rate only hides the equivalent.
Future<TripPdfCosts> loadTripPdfCosts({
  required BudgetApi api,
  required TripExportData data,
  required String tripCurrency,
  BudgetQuoteLoader? quote,
}) async {
  final expenses = <String, Map<String, dynamic>>{};
  try {
    final docs = (await api.sharedExpenses().first).docs;
    for (final doc in docs) {
      expenses[doc.id] = doc.data();
    }
  } catch (_) {
    // Without the expenses the report shows only what is planned.
  }
  final base = TripPdfCosts(
    tripCurrency: tripCurrency,
    format: _format,
    expenses: expenses,
  );
  final currencies = {
    ..._plannedCurrencies(data),
    for (final id in _linked(data)) ?base.spent(id)?.currency,
  }..removeWhere((c) => c.isEmpty || c == tripCurrency);
  final quotes = <String, BudgetFxQuote>{};
  if (tripCurrency.isNotEmpty) {
    for (final c in currencies) {
      final q = await budgetDisplayQuote(
        from: c,
        to: tripCurrency,
        loader: quote,
      );
      if (q != null) quotes[c] = q;
    }
  }
  return TripPdfCosts(
    tripCurrency: tripCurrency,
    format: _format,
    quotes: quotes,
    expenses: expenses,
  );
}
