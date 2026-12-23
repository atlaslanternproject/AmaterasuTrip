// Giro 11, D2 (2.0.1): Card ed Elenco sono davvero diversi. Elenco = una
// riga compatta (nome, data o zona, stato, ›) senza foto né pulsanti; la
// riga si tocca tutta e apre la scheda. La vista scelta si ricorda.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/bookings/trip_bookings_page.dart';
import 'package:amaterasutrip/features/trips/reservations/models/trip_reservation.dart';
import 'package:amaterasutrip/features/trips/reservations/models/trip_reservation_category.dart';
import 'package:amaterasutrip/features/trips/reservations/providers/trip_reservations_provider.dart';
import 'package:amaterasutrip/features/trips/sections/models/trip_booking_status.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/fake_section_store.dart';

Future<void> _open(WidgetTester tester) async {
  bigWindow(tester, width: 390);
  final store = FakeSectionStore<TripReservation>(
    items: [
      TripReservation(
        id: 'r1',
        tripId: 't1',
        createdByUid: 'anna',
        name: 'Museo Ghibli',
        category: TripReservationCategory.entry,
        status: TripBookingStatus.booked,
        date: DateTime(2027, 4, 14),
      ),
    ],
  );
  await tester.pumpWidget(
    sectionsTestApp(
      TripBookingsPage(tripId: 't1', today: DateTime(2027, 4, 1)),
      overrides: [tripReservationsStoreProvider.overrideWithValue(store)],
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets(
    'Elenco: una riga compatta che apre la scheda',
    skip: !amaterasuFiltriRigaEnabled,
    (tester) async {
      await _open(tester);
      expect(find.byKey(const Key('reservation-card-r1')), findsOneWidget);
      await tapKey(tester, 'reservation-view-list');

      final row = find.byKey(const Key('reservation-listrow-r1'));
      expect(row, findsOneWidget);
      expect(find.byKey(const Key('reservation-card-r1')), findsNothing);
      // Name, when and status in the row; no edit button, only the ›.
      expect(
        find.descendant(of: row, matching: find.text('Museo Ghibli')),
        findsOneWidget,
      );
      expect(
        find.descendant(of: row, matching: find.textContaining('Prenotat')),
        findsOneWidget,
      );
      expect(find.byKey(const Key('reservation-quick-edit-r1')), findsNothing);
      expect(
        find.descendant(
          of: row,
          matching: find.byIcon(Icons.chevron_right_rounded),
        ),
        findsOneWidget,
      );
      // A compact row: much lower than a card.
      expect(tester.getSize(row).height, lessThan(80));

      await tester.tap(find.text('Museo Ghibli'));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('reservation-detail-page')), findsOneWidget);
    },
  );

  testWidgets('la vista Elenco si ricorda', skip: !amaterasuFiltriRigaEnabled, (
    tester,
  ) async {
    await _open(tester);
    await tapKey(tester, 'reservation-view-list');
    await tester.pumpWidget(const SizedBox());
    await _open(tester);
    expect(find.byKey(const Key('reservation-listrow-r1')), findsOneWidget);
  });
}
