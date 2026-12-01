// Test di "Previsto e speso" (Budget 2, punto 7, 1.108.0) e della vista
// "Per giorno" oltre i 45 giorni (punto 8): somme per sezione nella valuta
// del budget, elementi annullati esclusi, "parziale" senza tasso.

import 'package:amaterasutrip/features/trips/budget/data/budget_fx_service.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_category_totals.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_charts.dart';
import 'package:amaterasutrip/features/trips/sections/models/trip_booking_status.dart';
import 'package:amaterasutrip/features/trips/stays/models/trip_stay.dart';
import 'package:amaterasutrip/features/trips/stays/models/trip_stay_status.dart';
import 'package:amaterasutrip/features/trips/tools/stats/trip_stats_data.dart';
import 'package:amaterasutrip/features/trips/tools/stats/trip_stats_planned.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport_type.dart';
import 'package:flutter_test/flutter_test.dart';

TripStay stay(String id, int cost, {String? expense, bool cancelled = false}) =>
    TripStay(
      id: id,
      tripId: 't1',
      name: id,
      checkInDate: DateTime(2027, 4, 10),
      checkOutDate: DateTime(2027, 4, 12),
      createdByUid: 'yato',
      estimatedCostMinorUnits: cost,
      estimatedCostCurrency: 'JPY',
      expenseId: expense,
      status: cancelled ? TripStayStatus.cancelled : TripStayStatus.booked,
    );

void main() {
  final jpy = BudgetFxQuote(
    base: 'JPY',
    quote: 'EUR',
    rate: 0.006,
    observedDate: DateTime(2026, 11, 30),
    requestedDate: null,
    source: 'test',
  );
  TripStatsExpenses expenses({Set<String> unconverted = const {}}) =>
      TripStatsExpenses(
        currency: 'EUR',
        totals: BudgetCategoryTotals.compute(const [], 'EUR', const {}, 'yato'),
        customCategories: const {},
        names: const {},
        spentById: const {'e1': 9500},
        unconvertedIds: unconverted,
      );

  test('planned and spent by section, cancelled out', () {
    final data = TripStatsData(
      stays: [
        stay('a', 1000000, expense: 'e1'),
        stay('b', 500000, cancelled: true),
      ],
      transports: [
        TripTransport(
          id: 't',
          tripId: 't1',
          createdByUid: 'yato',
          type: TripTransportType.train,
          departureDate: DateTime(2027, 4, 10),
          status: TripBookingStatus.booked,
        ),
      ],
      expenses: expenses(),
      estimateRates: {'JPY': jpy},
    );
    final rows = TripStatsPlanned.rows(data);
    expect(rows.single.section, 'stays');
    // 1 000 000 JPY x 0.006 = 6000 EUR (600000 cents).
    expect(rows.single.planned, 600000);
    expect(rows.single.spent, 9500);
    expect(rows.single.partial, isFalse);
  });

  test('no rate: partial', () {
    final data = TripStatsData(
      stays: [stay('a', 1000000, expense: 'x')],
      expenses: expenses(unconverted: {'x'}),
    );
    final row = TripStatsPlanned.rows(data).single;
    expect((row.planned, row.spent, row.partial), (0, 0, true));
  });

  test('point 8: one bar per day also beyond 45 days, on request', () {
    final amounts = {DateTime(2027, 1, 1): 100, DateTime(2027, 4, 1): 200};
    expect(BudgetTrend.from(amounts).monthly, isTrue);
    final daily = BudgetTrend.from(amounts, daily: true);
    expect(daily.monthly, isFalse);
    expect(daily.points.length, 91);
  });
}
