// Nono giro, blocco C (G12, G16): niente riquadro foto vuoto con "Mostra
// foto" (solo il pulsante, o niente se la foto non si può chiedere), e la
// mappa senza luoghi con Hikari grande, "Aggiungi un posto" e la mappa della
// destinazione sotto. Gira solo con l'anteprima accesa.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/places/widgets/amaterasu_place_photo_carousel.dart';
import 'package:amaterasutrip/features/trips/map/trip_map_canvas.dart';
import 'package:amaterasutrip/features/trips/map/trip_map_fallback_center.dart';
import 'package:amaterasutrip/features/trips/map/trip_map_view.dart';
import 'package:amaterasutrip/features/trips/models/trip.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';

Widget _app(Widget child, {List<Override> overrides = const []}) =>
    ProviderScope(
      overrides: overrides,
      child: MaterialApp(
        locale: const Locale('it'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: child),
      ),
    );

final lisbon = Trip(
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
  destinationData: const TripDestinationData(
    placeId: 'p',
    displayName: 'Lisbona',
    formattedAddress: 'Lisbona, Portogallo',
    latitude: 38.72,
    longitude: -9.14,
  ),
);

Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 10; i++) {
    await tester.pump(const Duration(milliseconds: 200));
  }
}

void main() {
  testWidgets('no photo yet: only "Mostra foto", no empty box', (tester) async {
    await tester.pumpWidget(
      _app(
        const Column(
          children: [
            AmaterasuPlacePhotoCarousel(
              placeId: 'abc',
              keyPrefix: 'r',
              height: 200,
            ),
            AmaterasuPlacePhotoCarousel(
              placeId: 'abc',
              keyPrefix: 'c',
              height: 200,
              controls: false,
            ),
          ],
        ),
      ),
    );
    expect(find.byKey(const Key('r-photo-load')), findsOneWidget);
    expect(find.text('Mostra foto'), findsOneWidget);
    expect(
      tester.getSize(find.byKey(const Key('r-photo-load'))).height,
      lessThan(60),
    );
    expect(
      find.byType(SizedBox).evaluate().where((e) {
        final w = e.widget as SizedBox;
        return w.height == 200;
      }),
      isEmpty,
    );
  }, skip: !amaterasuPreview);

  testWidgets(
    'empty map: Hikari, "Aggiungi un posto", map of Lisbon',
    (tester) async {
      TripMapFallbackCenter? center;
      await tester.pumpWidget(
        _app(
          const TripMapView(tripId: 't1', points: [], routes: []),
          overrides: [
            tripProvider('t1').overrideWith((ref) => Stream.value(lisbon)),
            tripMapCanvasProvider.overrideWithValue(
              (points, routes, onSelect, dimmed) => Builder(
                builder: (context) {
                  center = TripMapFallbackCenter.of(context);
                  return const SizedBox(key: Key('fake-canvas'));
                },
              ),
            ),
          ],
        ),
      );
      await settle(tester);
      expect(find.byKey(const Key('map-empty-hikari')), findsOneWidget);
      expect(find.text('Aggiungi un posto'), findsOneWidget);
      expect(find.byKey(const Key('fake-canvas')), findsOneWidget);
      expect(center?.latitude, 38.72);
      expect(center?.longitude, -9.14);
    },
    skip: !amaterasuPreview,
  );
}
