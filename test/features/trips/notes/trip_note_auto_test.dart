// Test delle note automatiche (blocco D): "Indirizzi per il taxi" prende
// solo gli alloggi attivi con indirizzo, senza doppioni.

import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/notes/widgets/trip_note_auto_cards.dart';
import 'package:amaterasutrip/features/trips/stays/models/trip_stay.dart';
import 'package:amaterasutrip/features/trips/stays/models/trip_stay_status.dart';

TripStay _s(String name, String? address, [TripStayStatus? status]) =>
    TripStay(
      tripId: 't',
      name: name,
      address: address,
      checkInDate: DateTime(2027, 4, 12),
      checkOutDate: DateTime(2027, 4, 16),
      createdByUid: 'u',
      status: status ?? TripStayStatus.booked,
    );

void main() {
  test('indirizzi per il taxi', () {
    final text = tripNoteTaxiText([
      _s('Hotel Gracery', '1-19-1 Kabukicho'),
      _s('Hotel Gracery', '1-19-1 Kabukicho'),
      _s('Senza indirizzo', null),
      _s('Annullato', 'via Roma 1', TripStayStatus.cancelled),
      _s('Ryokan Sawanoya', '2-3-11 Yanaka'),
    ]);
    expect(
      text,
      'Hotel Gracery: 1-19-1 Kabukicho\nRyokan Sawanoya: 2-3-11 Yanaka',
    );
  });
}
