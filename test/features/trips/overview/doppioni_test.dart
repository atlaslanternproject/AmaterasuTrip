// Nono giro, blocco E: Durante una sola card "Oggi" (con "Giorno 3 di 10"
// dentro) e la card dei conti chiamata "Conti". Gira solo con l'anteprima.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/overview/phases/trip_home_during_data.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/overview/trip_overview_page.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/features/trips/tools/stats/trip_stats_data.dart';
import 'package:amaterasutrip/features/trips/tools/weather/trip_weather_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'trip_home_phase_test.dart' show trip;

void main() {
  testWidgets('during: one card "Oggi" with the day of the trip', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 2600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          tripProvider('t1').overrideWith((ref) => Stream.value(trip)),
          tripHomeDuringLoaderProvider.overrideWithValue(
            (_) async => const TripHomeDuring(),
          ),
          tripStatsExpensesLoaderProvider.overrideWithValue((_) async => null),
          tripWeatherLoaderProvider.overrideWithValue((_) async => const {}),
        ],
        child: MaterialApp(
          locale: const Locale('it'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: TripOverviewPage(tripId: 't1', now: DateTime(2027, 4, 12, 10)),
        ),
      ),
    );
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 200));
    }
    expect(find.byKey(const Key('trip-home-countdown')), findsNothing);
    expect(find.byKey(const Key('trip-home-today')), findsOneWidget);
    expect(find.byKey(const Key('trip-home-day')), findsOneWidget);
    expect(find.text('Oggi'), findsOneWidget);
  }, skip: !amaterasuPreview);
}
