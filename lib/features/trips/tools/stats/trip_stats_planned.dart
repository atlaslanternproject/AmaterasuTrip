// "Previsto e speso" per sezione (Budget 2, punto 7, 1.105.0): il costo
// previsto degli elementi (alloggi, trasporti, prenotazioni, ristoranti)
// contro l'importo delle spese collegate, nella valuta del budget. Solo
// lettura: tassi del budget per le spese, cambio del giorno per i previsti;
// gli importi senza tasso sono esclusi e segnati come "parziale".

import 'package:amaterasutrip/features/trips/budget/data/budget_fx_service.dart';
import 'trip_stats_data.dart';

/// One element of a section: its estimate and its linked expense.
typedef TripPlannedItem = ({
  int? estimate,
  String? currency,
  String? expenseId,
  bool active,
});

class TripPlannedRow {
  const TripPlannedRow({
    required this.section,
    required this.planned,
    required this.spent,
    required this.partial,
  });

  /// 'stays', 'transports', 'reservations', 'restaurants'.
  final String section;
  final int planned, spent;

  /// Some amount could not be converted (no rate).
  final bool partial;
}

abstract final class TripStatsPlanned {
  static Map<String, List<TripPlannedItem>> items(TripStatsData d) => {
    'stays': [
      for (final s in d.stays)
        (
          estimate: s.estimatedCostMinorUnits,
          currency: s.estimatedCostCurrency,
          expenseId: s.expenseId,
          active: s.status.name != 'cancelled',
        ),
    ],
    'transports': [
      for (final t in d.transports)
        (
          estimate: t.estimatedCostMinorUnits,
          currency: t.estimatedCostCurrency,
          expenseId: t.expenseId,
          active: t.isActive,
        ),
    ],
    'reservations': [
      for (final r in d.reservations)
        (
          estimate: r.estimatedCostMinorUnits,
          currency: r.estimatedCostCurrency,
          expenseId: r.expenseId,
          active: r.status.name != 'cancelled',
        ),
    ],
    'restaurants': [
      for (final r in d.restaurants)
        (
          estimate: r.estimatedCostMinorUnits,
          currency: r.estimatedCostCurrency,
          expenseId: r.expenseId,
          active: true,
        ),
    ],
  };

  /// Currencies of the estimates, to ask their rate once each.
  static Set<String> estimateCurrencies(TripStatsData d) => {
    for (final list in items(d).values)
      for (final i in list)
        if (i.active && i.estimate != null && i.currency != null) i.currency!,
  };

  /// Rows with at least an estimate or a linked expense.
  static List<TripPlannedRow> rows(TripStatsData d) {
    final e = d.expenses;
    if (e == null) return const [];
    final out = <TripPlannedRow>[];
    for (final entry in items(d).entries) {
      var planned = 0, spent = 0, partial = false, any = false;
      for (final i in entry.value.where((i) => i.active)) {
        if (i.estimate case final minor? when i.currency != null) {
          any = true;
          final v = BudgetFxService.convertMinor(
            minor,
            i.currency!,
            e.currency,
            d.estimateRates[i.currency],
          );
          v == null ? partial = true : planned += v;
        }
        if (i.expenseId case final id?) {
          any = true;
          final v = e.spentById[id];
          // A linked expense that is cancelled or not readable is skipped.
          if (v == null) {
            if (e.unconvertedIds.contains(id)) partial = true;
          } else {
            spent += v;
          }
        }
      }
      if (any) {
        out.add(
          TripPlannedRow(
            section: entry.key,
            planned: planned,
            spent: spent,
            partial: partial,
          ),
        );
      }
    }
    return out;
  }
}

extension TripStatsDataRates on TripStatsData {
  TripStatsData withEstimateRates(Map<String, BudgetFxQuote?> rates) =>
      TripStatsData(
        stays: stays,
        transports: transports,
        restaurants: restaurants,
        places: places,
        reservations: reservations,
        expenses: expenses,
        estimateRates: rates,
      );
}

/// Latest rate of each estimate currency, one request per currency.
Future<Map<String, BudgetFxQuote?>> tripStatsEstimateRates(
  TripStatsData data,
  BudgetFxService fx,
) async {
  final target = data.expenses?.currency;
  if (target == null) return const {};
  return {
    for (final c in TripStatsPlanned.estimateCurrencies(data))
      if (c != target)
        c: await fx
            .latest(c, target)
            .then<BudgetFxQuote?>((q) => q, onError: (_) => null),
  };
}
