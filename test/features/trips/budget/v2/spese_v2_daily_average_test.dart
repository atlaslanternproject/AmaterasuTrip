// Spese v2, passo 4: media al giorno del budget "Il mio / Del gruppo"
// (giorni dal primo all'ultimo, estremi inclusi).

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/format/amaterasu_format.dart';
import 'package:amaterasutrip/core/widgets/common/amaterasu_status_pill.dart';
import 'package:amaterasutrip/features/trips/budget/v2/spese_v2_table_sort.dart';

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

  testWidgets(
    'giro 20 D29, S37: alone only "Tu", the days are plain text',
    (tester) async {
      await tester.pumpWidget(
        budgetTestApp(
          SpeseV2DailyAverage(
            daily: daily,
            total: 6000,
            myShare: 6000,
            currency: 'EUR',
            personal: false,
            alone: true,
          ),
        ),
      );
      expect(find.textContaining('Gruppo:'), findsNothing);
      expect(find.textContaining('Tu:'), findsOneWidget);
      expect(find.byKey(const Key('spese-v2-daily-days')), findsOneWidget);
      expect(find.byType(AmaterasuStatusPill), findsOneWidget);
    },
    skip: !amaterasuPuntiMinoriEnabled,
  );

  testWidgets(
    'giro 20 S42, S35: "Non ancora pagata", the € symbol',
    (tester) async {
      late String payer;
      await tester.pumpWidget(
        budgetTestApp(
          Builder(
            builder: (context) {
              payer = speseV2Shown(
                context,
                SpeseV2Column.payer,
                const {},
                '',
                true,
              );
              return const SizedBox();
            },
          ),
        ),
      );
      expect(payer, 'Non ancora pagata');
      expect(amaterasuCurrencySymbol('EUR'), '€');
    },
    skip: !amaterasuPuntiMinoriEnabled,
  );
}
