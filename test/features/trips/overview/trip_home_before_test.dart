// Test della fase "Prima" della Home del viaggio (1.97.0, HOME-VIAGGIO
// passo 2): prontezza (notti senza alloggio, andata/ritorno, valigia,
// budget personale), prossime scadenze in ordine e riquadri a 130 %.

import 'package:amaterasutrip/features/trips/checklists/models/trip_checklist.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/overview/phases/trip_home_before_data.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/overview/trip_overview_page.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/features/trips/reservations/models/trip_reservation.dart';
import 'package:amaterasutrip/features/trips/reservations/models/trip_reservation_category.dart';
import 'package:amaterasutrip/features/trips/stays/models/trip_stay.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport_type.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'trip_home_phase_test.dart' show trip;

TripTransport leg(String id, DateTime day) => TripTransport(
  id: id,
  tripId: 't1',
  createdByUid: 'yato',
  type: TripTransportType.flight,
  departureDate: day,
);

final data = TripHomeBefore(
  stays: [
    TripStay(
      id: 's1',
      tripId: 't1',
      name: 'Ryokan',
      checkInDate: DateTime(2027, 4, 10),
      checkOutDate: DateTime(2027, 4, 17),
      createdByUid: 'yato',
      freeCancellationUntil: DateTime(2027, 4, 1),
    ),
  ],
  transports: [leg('a', DateTime(2027, 4, 9))],
  reservations: [
    TripReservation(
      id: 'r1',
      tripId: 't1',
      createdByUid: 'yato',
      name: 'Museo Ghibli',
      category: TripReservationCategory.entry,
      bookBy: DateTime(2027, 3, 20),
    ),
  ],
  checklists: [
    TripChecklist(
      tripId: 't1',
      createdByUid: 'yato',
      title: 'Valigia',
      template: 'packing',
      entries: {
        'a': const TripChecklistEntry(
          id: 'a',
          text: 'A',
          category: 'c',
          done: true,
        ),
        'b': const TripChecklistEntry(id: 'b', text: 'B', category: 'c'),
      },
    ),
  ],
  hasPersonalBudget: false,
);

void main() {
  test('readiness and deadlines', () {
    expect(data.uncoveredNights(trip), 2);
    expect(data.hasOutbound(trip), isTrue);
    expect(data.hasReturn(trip), isFalse);
    expect(data.packing, (1, 2));
    final next = data.deadlines(DateTime(2027, 3, 1));
    expect(next.map((d) => d.kind), [
      TripHomeDeadlineKind.bookBy,
      TripHomeDeadlineKind.freeCancellation,
    ]);
    // Past deadlines are gone.
    expect(data.deadlines(DateTime(2027, 3, 25)).length, 1);
  });

  testWidgets('before tiles at 130 %', (tester) async {
    tester.view.physicalSize = const Size(390, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    tester.platformDispatcher.textScaleFactorTestValue = 1.3;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          tripProvider('t1').overrideWith((ref) => Stream.value(trip)),
          tripHomeBeforeLoaderProvider.overrideWithValue((_) async => data),
        ],
        child: MaterialApp(
          locale: const Locale('it'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: TripOverviewPage(tripId: 't1', now: DateTime(2027, 3, 1)),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.byKey(const Key('trip-home-ready')), findsOneWidget);
    expect(find.text('2 notti senza alloggio'), findsOneWidget);
    expect(find.byKey(const Key('trip-home-deadlines')), findsOneWidget);
    expect(find.textContaining('Museo Ghibli'), findsOneWidget);
    expect(find.byKey(const Key('trip-home-packing')), findsOneWidget);
  });
}
