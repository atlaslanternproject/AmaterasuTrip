// Test della Home del viaggio per fase (1.96.0, HOME-VIAGGIO passo 1): fase
// nei giorni limite (giorno prima, primo giorno, ultimo giorno, giorno
// dopo), riquadro del conto alla rovescia per fase, niente riquadri che
// ripetono la barra; 130 % su telefono senza errori.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/models/trip.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/overview/phases/trip_home_phase.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/overview/trip_overview_page.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

final trip = Trip(
  id: 't1',
  name: 'Giappone',
  destination: 'Kyoto',
  startDate: DateTime(2027, 4, 10),
  endDate: DateTime(2027, 4, 19),
  currency: 'EUR',
  ownerUid: 'yato',
  status: TripStatus.active,
  createdAt: null,
  updatedAt: null,
);

Future<void> open(WidgetTester tester, DateTime now) async {
  tester.view.physicalSize = const Size(390, 1600);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  tester.platformDispatcher.textScaleFactorTestValue = 1.3;
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [tripProvider('t1').overrideWith((ref) => Stream.value(trip))],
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
  test('phase on the edge days', () {
    expect(
      tripHomePhaseOf(trip, DateTime(2027, 4, 9, 23)),
      TripHomePhase.before,
    );
    expect(tripHomePhaseOf(trip, DateTime(2027, 4, 10)), TripHomePhase.during);
    expect(
      tripHomePhaseOf(trip, DateTime(2027, 4, 19, 22)),
      TripHomePhase.during,
    );
    expect(tripHomePhaseOf(trip, DateTime(2027, 4, 20)), TripHomePhase.after);
    expect(tripHomeDaysToStart(trip, DateTime(2027, 3, 29)), 12);
    expect(tripHomeDayOf(trip, DateTime(2027, 4, 12)), (3, 10));
  });

  testWidgets('before: countdown, no repeated tiles', (tester) async {
    await open(tester, DateTime(2027, 3, 29));
    expect(find.byKey(const Key('trip-home-phase-before')), findsOneWidget);
    // Phases v2: the countdown is the number "12 giorni mancanti".
    if (amaterasuPhasesV2Enabled) {
      expect(find.byKey(const Key('trip-home-number-days')), findsOneWidget);
      expect(find.text('12'), findsOneWidget);
      expect(find.text('giorni mancanti'), findsOneWidget);
    } else {
      expect(find.text('Mancano 12 giorni'), findsOneWidget);
    }
    expect(find.text('Bucket List'), findsNothing);
  });

  testWidgets('during: day of the trip', (tester) async {
    await open(tester, DateTime(2027, 4, 12));
    expect(find.byKey(const Key('trip-home-phase-during')), findsOneWidget);
    expect(find.textContaining('3'), findsWidgets);
  });

  testWidgets('after: trip over', (tester) async {
    await open(tester, DateTime(2027, 5, 1));
    expect(find.byKey(const Key('trip-home-phase-after')), findsOneWidget);
    expect(find.text('Viaggio concluso'), findsOneWidget);
  });
}
