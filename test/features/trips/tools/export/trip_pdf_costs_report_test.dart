// Test dei costi nel report del viaggio (terzo giro, blocco C): colonna
// "Costo" con previsto e spesa, riga "Totale" e tabella Shopping solo con i
// costi; senza costi il report resta quello di prima.

import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/features/trips/shopping/models/trip_shopping_item.dart';
import 'package:amaterasutrip/features/trips/tools/export/trip_export_data.dart';
import 'package:amaterasutrip/features/trips/tools/export/trip_pdf_costs.dart';
import 'package:amaterasutrip/features/trips/tools/export/trip_pdf_summary.dart';
import 'package:amaterasutrip/l10n/app_localizations_it.dart';

import '../../stays/support/fake_trip_stays.dart' show testStay;

final _data = TripExportData(
  stays: [testStay('s1', name: 'Ryokan', expenseId: 'e1')],
  shopping: const [
    TripShoppingItem(
      tripId: 't1',
      createdByUid: 'anna',
      name: 'Tè verde',
      where: 'Kyoto',
      estimatedCostMinorUnits: 2400,
      estimatedCostCurrency: 'EUR',
    ),
    TripShoppingItem(tripId: 't1', createdByUid: 'anna', name: 'Senza costo'),
  ],
);

String _html(TripPdfCosts? costs) => TripPdfSummary.html(
  trip: TripPdfTrip(
    name: 'Giappone',
    destination: 'Tokyo',
    start: DateTime(2027, 4, 10),
    end: DateTime(2027, 4, 20),
  ),
  data: _data,
  l10n: AppLocalizationsIt(),
  dayOf: (d) => '${d.day}/${d.month}',
  timeOf: (t) => t,
  now: DateTime(2027, 1, 1),
  costs: costs,
);

void main() {
  test('con i costi: colonna, totale e shopping', () {
    final html = _html(
      TripPdfCosts(
        tripCurrency: 'EUR',
        format: (m, c) => '$m $c',
        expenses: {
          'e1': {
            'snapshot': {
              'total': {'minorUnits': 11388, 'currency': 'EUR'},
            },
          },
        },
      ),
    );
    expect(html, contains('Costo'));
    expect(html, contains('Spesa 11388 EUR'));
    expect(html, contains('Totale'));
    expect(html, contains('Shopping'));
    expect(html, contains('Previsto 2400 EUR'));
    expect(html, isNot(contains('Senza costo')));
  });

  test('senza costi il report non cambia', () {
    final html = _html(null);
    expect(html, isNot(contains('Costo')));
    expect(html, isNot(contains('Totale')));
    expect(html, isNot(contains('Tè verde')));
  });
}
