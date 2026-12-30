// Test dei segnaposto dell'Itinerario (2.1.9): un alloggio ha un segnaposto
// per ogni giorno in cui compare (anche il giorno del check-out), ma nella
// vista "Tutti" resta uno solo; un giorno vuoto lo dice.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/features/trips/itinerary/models/trip_itinerary_item.dart';
import 'package:amaterasutrip/features/trips/itinerary/presentation/trip_itinerary_day_map.dart';
import 'package:amaterasutrip/features/trips/itinerary/presentation/trip_itinerary_day_map_box.dart';
import 'package:amaterasutrip/features/trips/itinerary/presentation/trip_itinerary_pins.dart';
import 'package:amaterasutrip/features/trips/tools/search/trip_search_sources.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

const _venezia = TripItineraryPlace(
  name: 'Hotel',
  latitude: 45.44,
  longitude: 12.33,
);

TripItineraryItem _stay(String id, DateTime day, TripItineraryPart part) =>
    TripItineraryItem(
      id: id,
      day: day,
      kind: TripItineraryKind.ref,
      title: 'Hotel',
      section: TripSearchSection.stays,
      refId: 'h1',
      part: part,
      place: _venezia,
    );

void main() {
  final d1 = DateTime(2027, 1, 10), d2 = DateTime(2027, 1, 11);
  final items = [
    _stay('in', d1, TripItineraryPart.checkIn),
    _stay('out', d2, TripItineraryPart.checkOut),
  ];

  test('il giorno del check-out ha il segnaposto dell\'alloggio', () {
    final pins = tripItineraryPins(items, [d1, d2]);
    expect(tripItineraryPointsOfDay(pins, d1).map((p) => p.id), ['in']);
    expect(tripItineraryPointsOfDay(pins, d2).map((p) => p.id), ['out']);
  });

  test('nella vista "Tutti" un solo segnaposto per alloggio', () {
    final pins = tripItineraryPins(items, [d1, d2], perDay: false);
    expect(pins.map((p) => p.id), ['in']);
  });
  for (final width in [360.0, 390.0, 1280.0]) {
    testWidgets('giorno senza luoghi a $width px: "Nessun luogo in questo '
        'giorno", non la mappa vuota', (tester) async {
      tester.view.physicalSize = Size(width, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        const MaterialApp(
          locale: Locale('it'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: TripItineraryDayMapBox(
              tripId: 't1',
              points: [],
              tripHasPoints: true,
            ),
          ),
        ),
      );
      expect(find.text('Nessun luogo in questo giorno'), findsOneWidget);
      expect(find.byKey(const Key('map-empty')), findsNothing);
      expect(tester.takeException(), isNull);
    });
  }
}
