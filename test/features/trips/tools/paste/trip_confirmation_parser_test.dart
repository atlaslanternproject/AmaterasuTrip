// Test di "Incolla una conferma" (blocco D): codice, voli e data letti dal
// testo della mail con regole fisse, senza AI.

import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/features/trips/tools/paste/trip_confirmation_parser.dart';

void main() {
  final today = DateTime(2027, 1, 10);

  test('mail di un volo con scalo', () {
    final c = parseTripConfirmation(
      'Booking ref: XK7P2Q\n'
      'Partenza 12 aprile\n'
      'AY1772 VCE 10:40 → HEL 14:45\n'
      'AY61 HEL 17:25 → HND 08:45+1',
      today,
    );
    expect(c.code, 'XK7P2Q');
    expect(c.date, DateTime(2027, 4, 12));
    expect(c.legs, hasLength(2));
    expect(c.legs.first.carrier, 'AY');
    expect(c.legs.first.number, '1772');
    expect(c.legs.first.from, 'VCE');
    expect(c.legs.first.to, 'HEL');
    expect(c.legs.first.departureTime, '10:40');
    expect(c.legs.last.arrivalTime, '08:45');
  });

  test('date numeriche e ISO', () {
    expect(tripConfirmationDate('il 05/03/2027', today), DateTime(2027, 3, 5));
    expect(tripConfirmationDate('2027-06-01', today), DateTime(2027, 6, 1));
    expect(tripConfirmationDate('3 Jan', today), DateTime(2028, 1, 3));
  });

  test('prenotazione senza voli', () {
    final c = parseTripConfirmation(
      'Codice di prenotazione: tlp-77812 per il 15 aprile 2027',
      today,
    );
    expect(c.code, 'TLP-77812');
    expect(c.date, DateTime(2027, 4, 15));
    expect(c.legs, isEmpty);
  });

  test('testo senza niente di utile', () {
    expect(parseTripConfirmation('ciao a tutti', today).isEmpty, isTrue);
  });
}
