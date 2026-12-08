// Test della regola di andata e ritorno della prontezza (1.118.1): andata
// = primo trasporto prima di metà viaggio (da 3 giorni prima); ritorno =
// ultimo dopo metà viaggio (fino a 3 giorni dopo) o in partenza dalla
// destinazione; il riepilogo mostra quale trasporto ha contato.

import 'package:amaterasutrip/features/trips/presentation/pages/workspace/overview/phases/trip_home_before_data.dart';
import 'package:amaterasutrip/features/trips/sections/models/trip_section_place.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport_type.dart';
import 'package:flutter_test/flutter_test.dart';

import 'trip_home_phase_test.dart' show trip;

// The trip: Kyoto, 10-19 April 2027 (middle: 15 April at 00:00).
TripTransport leg(String id, DateTime day, {String? time, String? from}) =>
    TripTransport(
      id: id,
      tripId: 't1',
      createdByUid: 'yato',
      type: TripTransportType.flight,
      departureDate: day,
      departureTime: time,
      from: TripSectionPlace(name: from),
    );

TripHomeBefore dataOf(List<TripTransport> t) => TripHomeBefore(
  stays: const [],
  transports: t,
  reservations: const [],
  checklists: const [],
  hasPersonalBudget: false,
);

void main() {
  test('return on the evening before the last day (was not counted)', () {
    final d = dataOf([
      leg('out', DateTime(2027, 4, 9), time: '21:00', from: 'Venezia'),
      leg('back', DateTime(2027, 4, 18), time: '22:30', from: 'Osaka'),
    ]);
    expect(d.outbound(trip)?.id, 'out');
    expect(d.returnLeg(trip)?.id, 'back');
  });

  test('a transport leaving from the destination is the return', () {
    final d = dataOf([
      leg('out', DateTime(2027, 4, 10), from: 'Venezia'),
      leg('back', DateTime(2027, 4, 14), from: 'Kyoto Station'),
    ]);
    expect(d.outbound(trip)?.id, 'out');
    expect(d.returnLeg(trip)?.id, 'back');
  });

  test('transports inside the trip: first is outbound, last is return', () {
    final d = dataOf([
      leg('mid', DateTime(2027, 4, 13), from: 'Tokyo'),
      leg('out', DateTime(2027, 4, 7), from: 'Venezia'),
      leg('back', DateTime(2027, 4, 21), from: 'Osaka'),
      leg('far', DateTime(2027, 5, 10), from: 'Osaka'),
    ]);
    expect(d.outbound(trip)?.id, 'out');
    expect(d.returnLeg(trip)?.id, 'back');
  });

  test('only an outbound: no return', () {
    final d = dataOf([leg('out', DateTime(2027, 4, 10), from: 'Venezia')]);
    expect(d.hasOutbound(trip), isTrue);
    expect(d.hasReturn(trip), isFalse);
  });
}
