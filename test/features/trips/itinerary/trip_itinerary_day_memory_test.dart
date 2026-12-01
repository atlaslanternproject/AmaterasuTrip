// Test del giorno predefinito dell'Itinerario (1.106.1): il giorno scelto
// nella vista "Giorno per giorno" (o l'ultimo usato) vale per la prossima
// aggiunta; fuori dalle date del viaggio si torna a oggi o al primo giorno.

import 'package:amaterasutrip/features/trips/itinerary/models/trip_itinerary_day_memory.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final days = [for (var d = 13; d <= 20; d++) DateTime(2027, 8, d)];
  final before = DateTime(2027, 7, 1);

  setUp(TripItineraryDayMemory.clear);

  test('without a chosen day: first day (trip in the future)', () {
    expect(
      TripItineraryDayMemory.pick('t1', days, before),
      DateTime(2027, 8, 13),
    );
  });

  test('the chosen day is the default (e.g. 19 Aug, not 13 Aug)', () {
    TripItineraryDayMemory.remember('t1', DateTime(2027, 8, 19, 18, 30));
    expect(
      TripItineraryDayMemory.pick('t1', days, before),
      DateTime(2027, 8, 19),
    );
    // Another trip is not affected.
    expect(
      TripItineraryDayMemory.pick('t2', days, before),
      DateTime(2027, 8, 13),
    );
  });

  test('a day outside the trip is ignored; today inside the trip wins', () {
    TripItineraryDayMemory.remember('t1', DateTime(2027, 9, 1));
    expect(
      TripItineraryDayMemory.pick('t1', days, DateTime(2027, 8, 15, 9)),
      DateTime(2027, 8, 15),
    );
  });
}
