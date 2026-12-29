// Giro 20 (punto 10): la seconda città non sparisce. Si legge da
// destinationData.otherPlaces, si vede in Home ("Lisbona · Porto"), conta
// in Statistiche (2 città, non 1) e in Informazioni si aggiunge e si toglie.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/data/repositories/trip_repository.dart';
import 'package:amaterasutrip/features/trips/models/trip.dart';
import 'package:amaterasutrip/features/trips/models/trip_places.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/settings/information/trip_other_places_rows.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/features/trips/tools/stats/trip_stats.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

Trip _trip(List<String> others) => Trip(
  id: 't1',
  name: 'PROVA Claude - da cancellare',
  destination: 'Lisbona, Portogallo',
  destinationData: TripDestinationData.fromMap({
    'placeId': 'p',
    'displayName': 'Lisbona',
    'formattedAddress': 'Lisbona, Portogallo',
    'latitude': 38.7,
    'longitude': -9.1,
    'locality': 'Lisboa',
    'country': 'Portogallo',
    'otherPlaces': others,
  }),
  startDate: DateTime(2027, 5, 1),
  endDate: DateTime(2027, 5, 8),
  currency: 'EUR',
  ownerUid: 'o',
  status: TripStatus.active,
  createdAt: DateTime(2026),
  updatedAt: DateTime(2026),
);

class _Repo implements TripRepository {
  final saved = <List<String>>[];

  @override
  Future<void> updateTripOtherPlaces(String tripId, List<String> p) async =>
      saved.add(p);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

const _skip = !amaterasuCittaViaggioEnabled || !amaterasuPreview;

void main() {
  // The giro 20 changes are behind the 2.1.0 and preview switches: with
  // them off (check_all) these tests have nothing to check.
  group('giro 20', () {
    test('the other cities are read and shown in Home', () {
      final trip = _trip(['Porto, Portogallo']);
      expect(trip.destinationData!.otherPlaces, ['Porto, Portogallo']);
      expect(tripPlacesLine(trip), 'Lisbona · Porto');
      expect(tripPlacesLine(_trip(const [])), 'Lisbona, Portogallo');
    });

    test('Statistiche: Lisbona and Porto are 2 cities', () {
      const stats = TripStats(
        nights: 7,
        cities: {'Lisboa'},
        countries: {'Portogallo'},
        transportsByType: {},
        restaurants: 0,
        tried: 0,
        averageRating: null,
        places: 0,
        visited: 0,
      );
      final cities = stats.withTrip(_trip(['Porto, Portogallo'])).cities;
      expect(cities, hasLength(2));
    }, skip: _skip);

    test('the same city in two languages counts once', () {
      expect(amaterasuSameCity('Lisboa', 'Lisbona'), isTrue);
      expect(amaterasuSameCity('Porto', 'Portimão'), isFalse);
      expect(amaterasuSameCity('Porto', 'Lisbona'), isFalse);
    });

    for (final width in [360.0, 390.0, 1280.0]) {
      testWidgets('Informazioni: remove a city ($width px)', (tester) async {
        tester.view.physicalSize = Size(width, 900);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        final repo = _Repo();
        await tester.pumpWidget(
          ProviderScope(
            overrides: [tripRepositoryProvider.overrideWithValue(repo)],
            child: MaterialApp(
              locale: const Locale('it'),
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: Scaffold(
                body: TripOtherPlacesRows(
                  trip: _trip(['Porto, Portogallo', 'Sintra, Portogallo']),
                ),
              ),
            ),
          ),
        );
        expect(find.text('Porto, Portogallo'), findsOneWidget);
        expect(find.byKey(const Key('trip-info-city-add')), findsOneWidget);
        await tester.tap(find.byKey(const Key('trip-info-city-remove-0')));
        await tester.pumpAndSettle();
        // A destructive confirmation asks twice.
        final ok = find.byKey(const Key('trip-info-city-remove-ok'));
        while (ok.evaluate().isNotEmpty) {
          await tester.tap(ok);
          await tester.pumpAndSettle();
        }
        expect(repo.saved.single, ['Sintra, Portogallo']);
        expect(tester.takeException(), isNull);
      }, skip: _skip);
    }
  }, skip: !(amaterasu210 && amaterasuPreview));
}
