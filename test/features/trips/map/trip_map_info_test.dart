// Test della finestra Info della Mappa (1.81.0): "Apri la sezione" mostra
// prima le informazioni; "Portami alla selezione" apre la sezione e segna
// l'elemento da evidenziare (sezioni nuove) o usa ?focus= (bucket list).

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/itinerary/models/trip_itinerary_item.dart';
import 'package:amaterasutrip/features/trips/map/trip_map_panel.dart';
import 'package:amaterasutrip/features/trips/map/trip_map_point.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_focus.dart';
import 'package:amaterasutrip/features/trips/tools/search/trip_search_sources.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

TripMapPoint point(TripSearchSection s) => TripMapPoint(
  id: 'p',
  title: 'Tenryū-ji',
  place: const TripItineraryPlace(
    name: 'Tenryū-ji',
    latitude: 35.01,
    longitude: 135.67,
    zone: 'Arashiyama',
  ),
  section: s,
  refId: 'r1',
);

Future<(ProviderContainer, GoRouter)> open(
  WidgetTester tester,
  TripMapPoint p,
) async {
  final container = ProviderContainer();
  addTearDown(container.dispose);
  final router = GoRouter(
    initialLocation: '/trips/t1/more/map',
    routes: [
      GoRoute(
        path: '/trips/:tripId/more/map',
        builder: (_, _) => Scaffold(
          body: TripMapPanel(tripId: 't1', point: p, onClose: () {}),
        ),
      ),
      GoRoute(
        path: '/trips/:tripId/bucket-list',
        builder: (_, s) => Text('bucket ${s.uri.queryParameters['focus']}'),
      ),
      GoRoute(
        path: '/trips/:tripId/more/:page',
        builder: (_, s) => Text('page ${s.pathParameters['page']}'),
      ),
    ],
  );
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: MaterialApp.router(
        locale: const Locale('it'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: router,
      ),
    ),
  );
  await tester.pumpAndSettle();
  await tester.tap(find.byKey(const Key('map-open-section')));
  await tester.pumpAndSettle();
  // Giro 20 (punto 19): straight to the element, no second popup.
  if (!amaterasuPulsantiVeriEnabled) {
    expect(find.byKey(const Key('map-info')), findsOneWidget);
    expect(find.textContaining('Arashiyama'), findsWidgets);
    await tester.tap(find.byKey(const Key('map-go-to')));
    await tester.pumpAndSettle();
  } else {
    expect(find.byKey(const Key('map-info')), findsNothing);
  }
  return (container, router);
}

void main() {
  testWidgets('a new section: opens it and marks the element', (tester) async {
    final (container, _) = await open(
      tester,
      point(TripSearchSection.reservations),
    );
    expect(find.text('page bookings'), findsOneWidget);
    expect(container.read(tripSectionFocusProvider), 'r1');
  });

  testWidgets('bucket list: the focus goes in the address', (tester) async {
    await open(tester, point(TripSearchSection.bucketList));
    expect(find.text('bucket r1'), findsOneWidget);
  });
}
