// Giro 20 (punto 6): un luogo appena salvato compare subito in Luoghi
// salvati (e in Mappa e Itinerario): i dati si rileggono quando una
// sezione che li alimenta cambia, senza ricaricare la pagina.

import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/features/trips/itinerary/models/trip_itinerary_ref.dart';
import 'package:amaterasutrip/features/trips/map/trip_map_point.dart';
import 'package:amaterasutrip/features/trips/map/trip_map_sources.dart';
import 'package:amaterasutrip/features/trips/reservations/providers/trip_reservations_provider.dart';
import 'package:amaterasutrip/features/trips/restaurants/providers/trip_restaurants_provider.dart';
import 'package:amaterasutrip/features/trips/saved_places/models/trip_saved_place.dart';
import 'package:amaterasutrip/features/trips/saved_places/providers/trip_saved_places_provider.dart';
import 'package:amaterasutrip/features/trips/shopping/providers/trip_shopping_provider.dart';
import 'package:amaterasutrip/features/trips/stays/providers/trip_stays_provider.dart';
import 'package:amaterasutrip/features/trips/tools/search/trip_search_sources.dart';
import 'package:amaterasutrip/features/trips/transports/providers/trip_transports_provider.dart';

void main() {
  test(
    'a new saved place, an edit and a delete: read again each time',
    () async {
      final places = StreamController<List<TripSavedPlace>>();
      var stored = <String>['Belém', 'Alfama', 'Bairro Alto', 'LX', 'Sintra'];
      var loads = 0;
      final c = ProviderContainer(
        overrides: [
          tripSavedPlacesProvider.overrideWith((ref, id) => places.stream),
          tripStaysProvider.overrideWith((ref, id) => const Stream.empty()),
          tripTransportsProvider.overrideWith(
            (ref, id) => const Stream.empty(),
          ),
          tripReservationsProvider.overrideWith(
            (ref, id) => const Stream.empty(),
          ),
          tripRestaurantsProvider.overrideWith(
            (ref, id) => const Stream.empty(),
          ),
          tripShoppingProvider.overrideWith((ref, id) => const Stream.empty()),
          tripMapLoaderProvider.overrideWithValue((id) async {
            loads++;
            return (
              points: const <TripMapPoint>[],
              withoutPosition: const <TripItineraryRef>[],
              catalog: [
                for (final name in stored)
                  TripItineraryRef(
                    section: TripSearchSection.savedPlaces,
                    refId: name,
                    title: name,
                  ),
              ],
            );
          }),
        ],
      );
      addTearDown(c.dispose);
      final sub = c.listen(tripMapDataProvider('t1'), (_, _) {});
      addTearDown(sub.close);
      Future<List<String>> titles() async => [
        for (final r in (await c.read(
          tripMapDataProvider('t1').future,
        )).catalog)
          r.title,
      ];
      expect(await titles(), hasLength(5));
      final before = loads;

      stored = [...stored, 'Miradouro'];
      places.add(<TripSavedPlace>[]);
      await Future<void>.delayed(Duration.zero);
      expect(await titles(), contains('Miradouro'));
      expect(loads, greaterThan(before));

      stored = [for (final s in stored) s == 'LX' ? 'LX Factory' : s];
      places.add(<TripSavedPlace>[]);
      await Future<void>.delayed(Duration.zero);
      expect(await titles(), contains('LX Factory'));

      stored = stored.where((s) => s != 'Sintra').toList();
      places.add(<TripSavedPlace>[]);
      await Future<void>.delayed(Duration.zero);
      expect(await titles(), isNot(contains('Sintra')));
    },
  );
}
