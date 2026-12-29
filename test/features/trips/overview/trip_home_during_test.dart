// Test della fase "Durante" della Home del viaggio (1.98.0, HOME-VIAGGIO
// passo 3): "Oggi" in ordine di orario (con e senza ora), prossimo evento,
// fuso dai trasporti, riquadri pieni e vuoti al 130 %.

import 'package:amaterasutrip/features/trips/itinerary/models/trip_itinerary_item.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/overview/phases/trip_home_during_data.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/overview/trip_overview_page.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/features/trips/reservations/models/trip_reservation.dart';
import 'package:amaterasutrip/features/trips/reservations/models/trip_reservation_category.dart';
import 'package:amaterasutrip/features/trips/sections/models/trip_booking_status.dart';
import 'package:amaterasutrip/features/trips/stays/models/trip_stay.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport_extras.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport_type.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';

import 'trip_home_phase_test.dart' show trip;

final day = DateTime(2027, 4, 12);

final data = TripHomeDuring(
  stays: [
    TripStay(
      id: 's1',
      tripId: 't1',
      name: 'Ryokan',
      checkInDate: DateTime(2027, 4, 10),
      checkOutDate: day,
      checkOutTime: '10:00',
      createdByUid: 'yato',
    ),
  ],
  transports: [
    TripTransport(
      id: 'tr',
      tripId: 't1',
      createdByUid: 'yato',
      type: TripTransportType.train,
      departureDate: day,
      departureTime: '14:30',
      carrier: 'JR',
      extras: const TripTransportExtras(arrivalZone: 'Etc/GMT-9'),
    ),
  ],
  reservations: [
    TripReservation(
      id: 'r1',
      tripId: 't1',
      createdByUid: 'yato',
      name: 'Museo Ghibli',
      category: TripReservationCategory.entry,
      status: TripBookingStatus.booked,
      date: day,
      time: '11:00',
    ),
    TripReservation(
      id: 'r2',
      tripId: 't1',
      createdByUid: 'yato',
      name: 'Annullata',
      category: TripReservationCategory.entry,
      status: TripBookingStatus.cancelled,
      date: day,
    ),
  ],
  itinerary: [
    TripItineraryItem(day: day, kind: TripItineraryKind.free, title: 'Onsen'),
  ],
);

void main() {
  test('today in time order, next event, zone', () {
    final today = data.today(DateTime(2027, 4, 12, 10, 30));
    expect(today.map((e) => e.name), ['Ryokan', 'Museo Ghibli', 'JR', 'Onsen']);
    expect(
      TripHomeDuring.next(today, DateTime(2027, 4, 12, 10, 30))?.name,
      'Museo Ghibli',
    );
    expect(TripHomeDuring.next(today, DateTime(2027, 4, 12, 20)), isNull);
    expect(data.zone, 'Etc/GMT-9');
    expect(const TripHomeDuring().today(day), isEmpty);
  });

  Future<void> open(WidgetTester tester, TripHomeDuring value) async {
    tester.view.physicalSize = const Size(390, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    tester.platformDispatcher.textScaleFactorTestValue = 1.3;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          tripProvider('t1').overrideWith((ref) => Stream.value(trip)),
          tripHomeDuringLoaderProvider.overrideWithValue((_) async => value),
        ],
        child: MaterialApp(
          locale: const Locale('it'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: TripOverviewPage(
            tripId: 't1',
            now: DateTime(2027, 4, 12, 10, 30),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  }

  testWidgets('during tiles, full', (tester) async {
    await open(tester, data);
    expect(find.byKey(const Key('trip-home-today')), findsOneWidget);
    expect(find.text('Prossimo alle 11:00: Museo Ghibli'), findsOneWidget);
    expect(find.text('Check-out: Ryokan'), findsOneWidget);
    expect(find.text('Annullata'), findsNothing);
    expect(find.byKey(const Key('trip-home-local-time')), findsOneWidget);
    // Giro 20 (D13): Spesa and Nota are in Al volo, not repeated here.
    final quick = amaterasuPuntiMinoriEnabled ? findsNothing : findsOneWidget;
    expect(find.byKey(const Key('trip-home-add-expense')), quick);
    expect(find.byKey(const Key('trip-home-add-note')), quick);
  });

  testWidgets('during tiles, empty', (tester) async {
    await open(tester, const TripHomeDuring());
    expect(find.text('Niente in programma per oggi.'), findsOneWidget);
    expect(find.byKey(const Key('trip-home-next')), findsNothing);
  });
}
