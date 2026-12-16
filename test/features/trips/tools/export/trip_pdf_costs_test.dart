// Test dei costi del report (terzo giro, blocco C): previsto e spesa con
// l'equivalente nella valuta del viaggio, totali per valuta senza mai
// sommare valute diverse, spesa annullata o collegata due volte.

import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/features/trips/budget/data/budget_fx_service.dart';
import 'package:amaterasutrip/features/trips/tools/export/trip_pdf_costs.dart';

String _fmt(int minor, String c) => '$minor $c';
String _p(String a) => 'P $a';
String _s(String a) => 'S $a';

Map<String, dynamic> _expense(int minor, String c, {bool cancelled = false}) =>
    {
      if (cancelled) 'lifecycle': 'cancelled',
      'snapshot': {
        'total': {'minorUnits': minor, 'currency': c},
      },
    };

final _usd = BudgetFxQuote(
  base: 'USD',
  quote: 'EUR',
  rate: 0.5,
  observedDate: DateTime(2026, 12, 1),
  requestedDate: null,
  source: 'test',
);

void main() {
  final costs = TripPdfCosts(
    tripCurrency: 'EUR',
    format: _fmt,
    quotes: {'USD': _usd},
    expenses: {
      'e1': _expense(11388, 'EUR'),
      'e2': _expense(2000, 'USD'),
      'e3': _expense(500, 'EUR', cancelled: true),
    },
  );

  test('previsto e spesa nella stessa riga, con l\'equivalente', () {
    expect(
      costs.cell(
        planned: TripPdfCosts.planned(12000, 'EUR'),
        expenseId: 'e1',
        plannedLabel: _p,
        spentLabel: _s,
      ),
      'P 12000 EUR · S 11388 EUR',
    );
    expect(
      costs.cell(
        planned: TripPdfCosts.planned(1000, 'USD'),
        expenseId: 'e2',
        plannedLabel: _p,
        spentLabel: _s,
      ),
      'P 1000 USD (≈ 500 EUR) · S 2000 USD (≈ 1000 EUR)',
    );
  });

  test('senza cambio non si inventa l\'equivalente', () {
    expect(costs.amount((minor: 3000, currency: 'JPY')), '3000 JPY');
  });

  test('spesa annullata, mancante o senza costo: niente', () {
    expect(costs.spent('e3'), isNull);
    expect(costs.spent('nope'), isNull);
    expect(costs.spent(null), isNull);
    expect(TripPdfCosts.planned(null, 'EUR'), isNull);
    expect(
      costs.cell(
        planned: null,
        expenseId: 'e3',
        plannedLabel: _p,
        spentLabel: _s,
      ),
      '',
    );
  });

  test('totale per valuta, mai valute sommate, spesa contata una volta', () {
    expect(
      costs.total(
        planned: [
          TripPdfCosts.planned(12000, 'EUR'),
          TripPdfCosts.planned(1000, 'USD'),
          TripPdfCosts.planned(3000, 'EUR'),
          null,
        ],
        expenseIds: ['e1', 'e2', 'e1', 'e3', null],
        plannedLabel: _p,
        spentLabel: _s,
      ),
      'P 15000 EUR + 1000 USD · S 11388 EUR + 2000 USD',
    );
    expect(
      TripPdfCosts.sum([(minor: 1, currency: 'EUR'), null]),
      {'EUR': 1},
    );
  });
}
