// Giro 20, gruppo E (punto 68): Trasporti. Sul telefono la card dice solo
// tratta, date e stato; posti, costo e il resto sono nel dettaglio, dove
// la spesa comune di andata e ritorno è detta una volta (S63, S66, S67).

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/sections/models/trip_booking_status.dart';
import 'package:amaterasutrip/features/trips/sections/models/trip_section_place.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport_type.dart';
import '../sections/support/fake_section_store.dart';
import '../transports/trip_transport_page_test.dart' show open;

TripTransport _t(String id, int day, {String? seats}) => TripTransport(
  id: id,
  tripId: 't1',
  createdByUid: 'anna',
  type: TripTransportType.flight,
  status: TripBookingStatus.booked,
  departureDate: DateTime(2027, 4, day),
  carrier: 'Linea $id',
  from: const TripSectionPlace(name: 'Venezia'),
  to: const TripSectionPlace(name: 'Tokyo'),
  seats: seats,
  expenseId: 'e1',
);

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));
  group(
    'giro 20 E (68)',
    () {
      for (final width in [360.0, 390.0, 1280.0]) {
        testWidgets('short card and shared expense at $width', (tester) async {
          await open(
            tester,
            width: width,
            items: [
              _t('a', 12, seats: '33-60'),
              _t('b', 20),
            ],
          );
          final card = find.byKey(const Key('transport-card-a'));
          expect(card, findsOneWidget);
          // S63: no seats or other lines in the card.
          expect(
            find.descendant(of: card, matching: find.textContaining('Posti')),
            findsNothing,
          );
          if (width < 600) {
            await tapKey(tester, 'transport-quick-detail-a');
          } else {
            await tester.tap(card);
            await tester.pumpAndSettle();
          }
          // S66 and S67 in the detail.
          expect(find.text('Posti: 33\u201160'), findsWidgets);
          expect(
            find.byKey(const Key('transport-shared-expense-a')),
            findsWidgets,
          );
        });
      }
    },
    skip: !(amaterasu210 && amaterasuPreview && amaterasuPuntiMinoriEnabled),
  );
}
