// Test dei dati del viaggio v2 (blocco E): notti passate in volo, che non
// sono "senza alloggio", e andata/ritorno con lo stesso codice in blocchi
// separati nella vista Linea.

import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/features/trips/sections/models/trip_section_place.dart';
import 'package:amaterasutrip/features/trips/stays/models/trip_stays_gaps.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport_journeys.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport_nights.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport_type.dart';

TripTransport _t(
  String id,
  String from,
  String to,
  DateTime day,
  String time, {
  DateTime? arrival,
  String arrivalTime = '23:00',
}) => TripTransport(
  id: id,
  tripId: 't',
  createdByUid: 'u',
  type: TripTransportType.flight,
  departureDate: day,
  arrivalDate: arrival ?? day,
  from: TripSectionPlace(name: from),
  to: TripSectionPlace(name: to),
  bookingCode: 'EK1',
  departureTime: time,
  arrivalTime: arrivalTime,
);

void main() {
  final outbound = _t(
    'a',
    'FCO',
    'DXB',
    DateTime(2027, 8, 10),
    '21:00',
    arrival: DateTime(2027, 8, 11),
    arrivalTime: '05:00',
  );
  final connection = _t(
    'b',
    'DXB',
    'KIX',
    DateTime(2027, 8, 11),
    '08:00',
    arrivalTime: '22:00',
  );
  final back = _t('c', 'KIX', 'FCO', DateTime(2027, 8, 20), '10:00');

  test('la notte del volo notturno è "in viaggio"', () {
    expect(tripTransportNights([outbound, connection, back]), {
      DateTime(2027, 8, 10),
    });
  });

  test('le notti in volo non sono senza alloggio', () {
    final gaps = TripStaysGaps.uncoveredNights(
      const [],
      DateTime(2027, 8, 10),
      DateTime(2027, 8, 12),
      inTransit: tripTransportNights([outbound]),
    );
    expect(gaps, [DateTime(2027, 8, 11)]);
  });

  test('andata con scalo e ritorno sono due blocchi', () {
    final journeys = tripTransportJourneys([back, connection, outbound]);
    expect(journeys.map((j) => j.map((t) => t.id).toList()).toList(), [
      ['a', 'b'],
      ['c'],
    ]);
  });
}
