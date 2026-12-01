// Test dei tipi di luogo dei pin (1.82.0): dalla sezione, dalla categoria e
// dalle parole del nome (tempio, museo, parco), senza richieste a Google;
// la Legenda mostra i tipi presenti.

import 'package:amaterasutrip/features/trips/itinerary/models/trip_itinerary_item.dart';
import 'package:amaterasutrip/features/trips/map/trip_map_kind.dart';
import 'package:amaterasutrip/features/trips/map/trip_map_legend.dart';
import 'package:amaterasutrip/features/trips/map/trip_map_point.dart';
import 'package:amaterasutrip/features/trips/tools/search/trip_search_sources.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('kind from section, category and name', () {
    const s = TripSearchSection.savedPlaces;
    expect(
      tripMapKindOf(s, category: 'sight', name: 'Kinkaku-ji'),
      TripMapKind.temple,
    );
    expect(
      tripMapKindOf(s, category: 'sight', name: 'Museo del Prado'),
      TripMapKind.museum,
    );
    expect(
      tripMapKindOf(s, category: 'nature', name: 'Arashiyama'),
      TripMapKind.park,
    );
    expect(tripMapKindOf(s, category: 'food'), TripMapKind.restaurant);
    expect(
      tripMapKindOf(TripSearchSection.transports, category: 'train'),
      TripMapKind.train,
    );
    expect(tripMapKindOf(TripSearchSection.stays), TripMapKind.stay);
    expect(
      tripMapKindOf(TripSearchSection.bucketList, category: 'city'),
      TripMapKind.city,
    );
    expect(tripMapKindOf(null), TripMapKind.free);
  });

  testWidgets('legend lists the kinds on the map', (tester) async {
    TripMapPoint pin(String id, String title, TripSearchSection s) =>
        TripMapPoint(
          id: id,
          title: title,
          section: s,
          place: TripItineraryPlace(name: title, latitude: 1, longitude: 1),
        );
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('it'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () => showTripMapLegend(context, [
              pin('a', 'Ryokan', TripSearchSection.stays),
              pin('b', 'Tempio Kiyomizu', TripSearchSection.savedPlaces),
              pin('c', 'Hotel 2', TripSearchSection.stays),
            ]),
            child: const Text('open'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('map-legend-stay')), findsOneWidget);
    expect(find.byKey(const Key('map-legend-temple')), findsOneWidget);
    expect(find.byKey(const Key('map-legend-train')), findsNothing);
    // No day routes here: no line in the legend.
    expect(find.byKey(const Key('map-legend-routes')), findsNothing);
  });

  // 1.112.0: with the lines of the day, the legend explains them.
  testWidgets('legend: order of the day, not a route', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('it'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () =>
                showTripMapLegend(context, const [], withRoutes: true),
            child: const Text('open'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('map-legend-routes')), findsOneWidget);
    expect(
      find.textContaining('ordine del giorno, non percorso'),
      findsOneWidget,
    );
  });
}
