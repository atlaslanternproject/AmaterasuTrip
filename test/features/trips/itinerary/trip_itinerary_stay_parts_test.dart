// Test degli alloggi nell'Itinerario come i trasporti (1.105.0): due voci
// legate, "Check-in" il giorno di arrivo e "Check-out" il giorno di
// partenza, con gli orari dell'alloggio, date lette dall'alloggio.

import 'package:amaterasutrip/features/trips/itinerary/models/trip_itinerary_item.dart';
import 'package:amaterasutrip/features/trips/itinerary/models/trip_itinerary_ref.dart';
import 'package:amaterasutrip/features/trips/itinerary/presentation/trip_itinerary_tile.dart';
import 'package:amaterasutrip/features/trips/tools/search/trip_search_sources.dart';
import 'package:amaterasutrip/l10n/app_localizations_it.dart';
import 'package:flutter_test/flutter_test.dart';

TripItineraryRef stay(DateTime inDay, DateTime outDay) => TripItineraryRef(
  section: TripSearchSection.stays,
  refId: 'h1',
  title: 'Ryokan',
  day: inDay,
  endDay: outDay,
  legs: [
    TripItineraryLeg(
      part: TripItineraryPart.checkIn,
      placeName: 'Ryokan',
      day: inDay,
      time: '15:00',
    ),
    TripItineraryLeg(
      part: TripItineraryPart.checkOut,
      placeName: 'Ryokan',
      day: outDay,
      time: '10:00',
    ),
  ],
);

void main() {
  final l10n = AppLocalizationsIt();

  test('a stay becomes check-in and check-out items', () {
    final ref = stay(DateTime(2027, 8, 13), DateTime(2027, 8, 16));
    final items = ref.newItems(
      tripId: 't1',
      uid: 'yato',
      fallbackDay: DateTime(2027, 8, 19),
    );
    expect(ref.dated, isTrue);
    expect(items.map((i) => i.part), [
      TripItineraryPart.checkIn,
      TripItineraryPart.checkOut,
    ]);
    expect(items.map((i) => i.day), [
      DateTime(2027, 8, 13),
      DateTime(2027, 8, 16),
    ]);
    expect(items.map((i) => i.time), ['15:00', '10:00']);
    expect(items.map((i) => tripItineraryTitle(l10n, i)), [
      'Check-in Ryokan',
      'Check-out Ryokan',
    ]);
  });

  test('new dates of the stay move both items', () {
    final saved = stay(
      DateTime(2027, 8, 13),
      DateTime(2027, 8, 16),
    ).newItems(tripId: 't1', uid: 'yato', fallbackDay: DateTime(2027, 8, 13));
    final moved = stay(DateTime(2027, 8, 14), DateTime(2027, 8, 18));
    expect(saved.map((i) => moved.applyTo(i).day), [
      DateTime(2027, 8, 14),
      DateTime(2027, 8, 18),
    ]);
  });
}
