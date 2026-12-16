// Colonna "Costo" delle tabelle del report (terzo giro, blocco C): la
// cella di ogni riga e una riga "Totale" in fondo; la tabella resta la
// stessa, cambia solo il dato.

import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_pdf_costs.dart';

/// One row with a cost: what is planned and the linked expense.
typedef TripPdfCostOf = ({TripPdfMoney? planned, String? expenseId});

/// Adds the cost column to [header] and [rows] (same order as [costs]).
(List<String>, List<List<String>>) tripPdfWithCosts(
  TripPdfCosts? costs,
  AppLocalizations l10n,
  List<String> header,
  List<List<String>> rows,
  List<TripPdfCostOf> of,
) {
  if (costs == null || rows.isEmpty) return (header, rows);
  String planned(String a) => l10n.exportPdfPlanned(a);
  String spent(String a) => l10n.exportPdfSpent(a);
  final out = [
    for (var i = 0; i < rows.length; i++)
      [
        ...rows[i],
        costs.cell(
          planned: of[i].planned,
          expenseId: of[i].expenseId,
          plannedLabel: planned,
          spentLabel: spent,
        ),
      ],
  ];
  final total = costs.total(
    planned: of.map((c) => c.planned),
    expenseIds: of.map((c) => c.expenseId),
    plannedLabel: planned,
    spentLabel: spent,
  );
  if (total.isNotEmpty) {
    out.add([
      l10n.exportPdfTotal,
      for (var i = 1; i < header.length; i++) '',
      total,
    ]);
  }
  return ([...header, l10n.exportPdfCost], out);
}
