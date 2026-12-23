// Spese v2, passo 4: media al giorno del budget "Il mio / Del gruppo"
// (giorni dal primo all'ultimo, estremi inclusi).

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/features/trips/budget/v2/spese_v2_daily_average.dart';

import '../support/fake_budget_api.dart';

void main() {
  final daily = {DateTime(2026, 3, 1): 3000, DateTime(2026, 3, 3): 3000};

  test('i giorni contano dal primo all ultimo, estremi inclusi', () {
    expect(speseV2DaySpan(const {}), 0);
    expect(speseV2DaySpan({DateTime(2026, 3, 1): 10}), 1);
    expect(speseV2DaySpan(daily), 3);
    // Attraverso il cambio dell'ora legale (29 marzo 2026).
    expect(
      speseV2DaySpan({DateTime(2026, 3, 28): 1, DateTime(2026, 3, 30): 1}),
      3,
    );
  });

  testWidgets('Del gruppo: media del gruppo e la tua', (tester) async {
    await tester.pumpWidget(
      budgetTestApp(
        SpeseV2DailyAverage(
          daily: daily,
          total: 6000,
          myShare: 3000,
          currency: 'EUR',
          personal: false,
        ),
      ),
    );
    expect(find.textContaining('Gruppo:'), findsOneWidget);
    expect(find.textContaining('Tu:'), findsOneWidget);
    expect(find.textContaining('su 3 giorni'), findsOneWidget);
  });

  testWidgets('Il mio: una sola media; vuoto senza spese', (tester) async {
    await tester.pumpWidget(
      budgetTestApp(
        SpeseV2DailyAverage(
          daily: daily,
          total: 6000,
          myShare: 0,
          currency: 'EUR',
          personal: true,
        ),
      ),
    );
    expect(find.textContaining('Gruppo:'), findsNothing);
    expect(find.textContaining('Tu:'), findsOneWidget);
    await tester.pumpWidget(
      budgetTestApp(
        const SpeseV2DailyAverage(
          daily: {},
          total: 0,
          myShare: 0,
          currency: 'EUR',
          personal: true,
        ),
      ),
    );
    expect(find.byKey(const Key('spese-v2-daily-average')), findsNothing);
  });
}
