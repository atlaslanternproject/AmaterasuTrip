// Test dei riquadri Meteo e Spese della Home del viaggio (1.99.0,
// HOME-VIAGGIO passo 4): stessi totali del budget (modulo condiviso),
// spese di oggi, meteo del giorno giusto; senza dati niente riquadri.

import 'package:amaterasutrip/features/trips/budget/presentation/budget_category_totals.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/overview/phases/trip_home_during_data.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/overview/trip_overview_page.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/features/trips/tools/stats/trip_stats_data.dart';
import 'package:amaterasutrip/features/trips/tools/weather/trip_weather_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../budget/support/fake_budget_api.dart';
import 'trip_home_phase_test.dart' show trip;

FakeDoc expense(String id, String day, int cents) => FakeDoc(id, {
  'title': id,
  'category': 'food',
  'expenseDate': day,
  'snapshot': {
    'total': {'currency': 'EUR', 'minorUnits': cents},
    'shares': {
      'yato': {'currency': 'EUR', 'minorUnits': cents},
    },
    'advances': const {},
  },
});

final expenses = TripStatsExpenses(
  currency: 'EUR',
  totals: BudgetCategoryTotals.compute(
    [expense('a', '2027-04-11', 2000), expense('b', '2027-04-12', 1550)],
    'EUR',
    const {},
    'yato',
  ),
  customCategories: const {},
  names: const {'yato': 'Yato'},
);

Future<void> open(
  WidgetTester tester, {
  required DateTime now,
  TripStatsExpenses? spent,
  Map<Object?, Object?> weather = const {},
}) async {
  tester.view.physicalSize = const Size(390, 2600);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  tester.platformDispatcher.textScaleFactorTestValue = 1.3;
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        tripProvider('t1').overrideWith((ref) => Stream.value(trip)),
        tripHomeDuringLoaderProvider.overrideWithValue(
          (_) async => const TripHomeDuring(),
        ),
        tripStatsExpensesLoaderProvider.overrideWithValue((_) async => spent),
        tripWeatherLoaderProvider.overrideWithValue((_) async => weather),
      ],
      child: MaterialApp(
        locale: const Locale('it'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: TripOverviewPage(tripId: 't1', now: now),
      ),
    ),
  );
  await tester.pumpAndSettle();
  expect(tester.takeException(), isNull);
}

void main() {
  testWidgets('during: weather of today, spent so far and today', (
    tester,
  ) async {
    await open(
      tester,
      now: DateTime(2027, 4, 12, 9),
      spent: expenses,
      weather: const {
        'forecast': {
          'days': [
            {'date': '2027-04-11', 'code': 61, 'max': 12, 'min': 6},
            {'date': '2027-04-12', 'code': 0, 'max': 21.4, 'min': 9.6},
          ],
        },
      },
    );
    expect(find.text('Meteo di oggi'), findsOneWidget);
    expect(find.textContaining('21° / 10°'), findsOneWidget);
    expect(find.byKey(const Key('trip-home-spent-total')), findsOneWidget);
    expect(find.textContaining('35,50'), findsOneWidget);
    expect(find.textContaining('15,50'), findsOneWidget);
  });

  testWidgets('before: no forecast and no budget, no tiles', (tester) async {
    await open(tester, now: DateTime(2027, 3, 1));
    expect(find.byKey(const Key('trip-home-weather')), findsNothing);
    expect(find.byKey(const Key('trip-home-spent')), findsNothing);
  });
}
