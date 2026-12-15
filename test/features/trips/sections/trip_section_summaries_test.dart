// Test dei riepiloghi delle sezioni (blocco D): "in scadenza" conta solo
// le prenotazioni da fare con scadenza entro 7 giorni (anche passata).

import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/features/trips/reservations/models/trip_reservation.dart';
import 'package:amaterasutrip/features/trips/reservations/models/trip_reservation_category.dart';
import 'package:amaterasutrip/features/trips/sections/models/trip_booking_status.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_summaries.dart';
import 'package:amaterasutrip/l10n/app_localizations_it.dart';

TripReservation _r(
  DateTime? by, [
  TripBookingStatus s = TripBookingStatus.toBook,
]) => TripReservation(
  tripId: 't',
  createdByUid: 'u',
  name: 'x',
  category: TripReservationCategory.values.first,
  status: s,
  bookBy: by,
);

void main() {
  final today = DateTime(2027, 4, 1, 15);

  test('in scadenza: da prenotare entro 7 giorni', () {
    expect(tripReservationDueSoon(_r(DateTime(2027, 4, 8)), today), isTrue);
    expect(tripReservationDueSoon(_r(DateTime(2027, 3, 20)), today), isTrue);
    expect(tripReservationDueSoon(_r(DateTime(2027, 4, 9)), today), isFalse);
    expect(tripReservationDueSoon(_r(null), today), isFalse);
    expect(
      tripReservationDueSoon(
        _r(DateTime(2027, 4, 2), TripBookingStatus.booked),
        today,
      ),
      isFalse,
    );
  });

  test('riepilogo delle prenotazioni', () {
    final l10n = AppLocalizationsIt();
    final list = [_r(DateTime(2027, 4, 3)), _r(null)];
    expect(
      TripSectionSummaries.bookings(l10n, list, today),
      '2 prenotazioni · 1 in scadenza',
    );
    expect(
      TripSectionSummaries.bookings(l10n, [_r(null)], today),
      '1 prenotazione',
    );
  });
}
