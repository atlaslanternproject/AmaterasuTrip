// Test della fase Prima come la tavola TripHome: prontezza "N di 5" e i tre
// numeri (giorni mancanti, idee in bucket, prontezza %).

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/overview/phases/trip_home_before_data.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/overview/phases/trip_home_before_numbers.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/overview/phases/trip_home_before_ready.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'trip_home_before_test.dart' show data;
import 'trip_home_phase_test.dart' show trip;

void main() {
  test('readiness counts the checks that are done', () {
    // Outbound only: stays miss 2 nights, no return, packing half, no budget.
    expect(data.readyCount(trip), 1);
  });

  testWidgets('three numbers', (tester) async {
    tester.view.physicalSize = const Size(390, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final now = DateTime(trip.startDate.year, trip.startDate.month, 1);
    final days = DateTime.utc(
      trip.startDate.year,
      trip.startDate.month,
      trip.startDate.day,
    ).difference(DateTime.utc(now.year, now.month, now.day)).inDays;
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          tripHomeBucketCountProvider('t1').overrideWith((ref) async => 37),
          tripHomeBeforeLoaderProvider.overrideWithValue((_) async => data),
        ],
        child: MaterialApp(
          locale: const Locale('it'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: TripHomeBeforeNumbers(trip: trip, now: now),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('$days'), findsOneWidget);
    expect(find.text('37'), findsOneWidget);
    // Ottavo giro, blocco H (amaterasuUnaVoltaEnabled): the readiness is
    // in its own card below, not a third number.
    expect(
      find.text('20%'),
      amaterasuUnaVoltaEnabled ? findsNothing : findsOneWidget,
    );
    expect(
      find.text(amaterasuIdeeBucketEnabled ? 'idee salvate' : 'idee in bucket'),
      findsOneWidget,
    );
  });
}
