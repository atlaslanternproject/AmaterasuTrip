// Giro 16 (punti 1 e 2): la mappa senza luoghi da mostrare si centra sulla
// destinazione (anche con voci senza posizione), senza coordinate mostra
// Hikari e mai il punto 0,0; un viaggio Italia-Giappone si vede intero a
// 360, 390 e 1280 px, con lo sfondo scuro al posto del bianco.

import 'dart:io';
import 'dart:math' as math;

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/itinerary/models/trip_itinerary_ref.dart';
import 'package:amaterasutrip/features/trips/map/trip_map_canvas.dart';
import 'package:amaterasutrip/features/trips/map/trip_map_fallback_center.dart';
import 'package:amaterasutrip/features/trips/map/trip_map_view.dart';
import 'package:amaterasutrip/features/trips/map/trip_map_zoom.dart';
import 'package:amaterasutrip/features/trips/models/trip.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/features/trips/tools/search/trip_search_sources.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

Trip _trip({bool place = true}) => Trip(
  id: 't1',
  name: 'PROVA',
  destination: 'Lisbona',
  startDate: DateTime(2026, 12, 15),
  endDate: DateTime(2026, 12, 18),
  currency: 'EUR',
  ownerUid: 'yato',
  status: TripStatus.active,
  createdAt: null,
  updatedAt: null,
  destinationData: place
      ? const TripDestinationData(
          placeId: 'p',
          displayName: 'Lisbona',
          formattedAddress: 'Lisbona, Portogallo',
          latitude: 38.72,
          longitude: -9.14,
        )
      : null,
);

const _missing = [
  TripItineraryRef(
    section: TripSearchSection.reservations,
    refId: 'r1',
    title: 'Cena',
  ),
  TripItineraryRef(
    section: TripSearchSection.reservations,
    refId: 'r2',
    title: 'Museo',
  ),
];

Future<TripMapFallbackCenter?> _pump(
  WidgetTester tester, {
  required bool place,
}) async {
  TripMapFallbackCenter? center;
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        tripProvider('t1').overrideWith((ref) => Stream.value(_trip(place: place))),
        tripMapCanvasProvider.overrideWithValue(
          (points, routes, onSelect, dimmed) => Builder(
            builder: (context) {
              center = TripMapFallbackCenter.of(context);
              return const SizedBox(key: Key('fake-canvas'));
            },
          ),
        ),
      ],
      child: MaterialApp(
        locale: const Locale('it'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const Scaffold(
          body: TripMapView(
            tripId: 't1',
            points: [],
            routes: [],
            withoutPosition: _missing,
          ),
        ),
      ),
    ),
  );
  for (var i = 0; i < 10; i++) {
    await tester.pump(const Duration(milliseconds: 200));
  }
  return center;
}

const _italy = (41.90, 12.50);
const _japan = (35.68, 139.76);
const _osaka = (34.69, 135.50);

/// Pixel size of the points' box at [zoom] (Google Web Mercator).
(double, double) _span(List<(double, double)> p, double zoom) {
  double y(double lat) {
    final s = math.sin(lat * math.pi / 180);
    return 0.5 - math.log((1 + s) / (1 - s)) / (4 * math.pi);
  }

  final world = 256 * math.pow(2, zoom);
  final lngs = p.map((e) => e.$2), lats = p.map((e) => e.$1);
  return (
    (lngs.reduce(math.max) - lngs.reduce(math.min)) / 360 * world,
    (y(lats.reduce(math.min)) - y(lats.reduce(math.max))) * world,
  );
}

void main() {
  testWidgets('only places without position: centred on the destination', (
    tester,
  ) async {
    final center = await _pump(tester, place: true);
    expect(find.byKey(const Key('fake-canvas')), findsOneWidget);
    expect(center?.latitude, 38.72);
    expect(center?.longitude, -9.14);
  }, skip: !amaterasuPreview);

  testWidgets('no coordinates at all: Hikari, never the 0,0 map', (
    tester,
  ) async {
    await _pump(tester, place: false);
    expect(find.byKey(const Key('fake-canvas')), findsNothing);
    expect(find.byKey(const Key('map-empty-hikari')), findsOneWidget);
  }, skip: !amaterasuPreview);

  test('Italy and Japan fit whole at 360, 390 and 1280 px', () {
    for (final (w, h) in [(360.0, 560.0), (390.0, 650.0), (1280.0, 700.0)]) {
      final points = [_italy, _japan];
      final min = tripMapMinZoom(points, w, h);
      final fit = tripMapFitZoom(points, w, h);
      // Giro 20 (punto 39): the map never goes below the world as tall as
      // the map, so the zoom used is the larger one: both still fit.
      if (!amaterasuDatiTestiEnabled) {
        expect(min, lessThanOrEqualTo(fit), reason: '$w');
      }
      final (sw, sh) = _span(points, math.max(min, fit));
      expect(sw, lessThanOrEqualTo(w - 2 * tripMapFitPadding), reason: '$w');
      expect(sh, lessThanOrEqualTo(h - 2 * tripMapFitPadding), reason: '$w');
    }
  });

  test('places that fit: the world fills the map height, no band', () {
    for (final (w, h) in [(360.0, 560.0), (390.0, 650.0), (1280.0, 700.0)]) {
      final min = tripMapMinZoom([_japan, _osaka], w, h);
      expect(256 * math.pow(2, min), greaterThanOrEqualTo(h - 0.01));
    }
  });

  test('no fixed zoom 2 any more and a dark colour behind the world', () {
    final map = File(
      'lib/features/trips/map/trip_map_canvas_map.dart',
    ).readAsStringSync();
    expect(map, isNot(contains('MinMaxZoomPreference(2, null)')));
    expect(map, contains('tripMapMinZoom('));
    final html = File('web/index.html').readAsStringSync();
    expect(html, contains('[id^="plugins.flutter.io/google_maps_"]'));
  });
}
