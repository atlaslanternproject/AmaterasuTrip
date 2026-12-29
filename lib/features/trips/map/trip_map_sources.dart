// Dati veri della Mappa (solo lettura; dal giro 20 si rileggono quando
// una sezione cambia): tutti gli
// elementi con posizione di alloggi, trasporti (partenza e arrivo),
// prenotazioni, ristoranti, luoghi salvati e bucket list, con gli store e
// le letture che le sezioni già hanno. Annullati esclusi; quelli senza
// posizione non compaiono ma si contano. Anche il catalogo degli elementi
// (con e senza posizione) per l'Itinerario.

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show ProviderListenable;

import 'package:amaterasutrip/features/trips/reservations/providers/trip_reservations_provider.dart';
import 'package:amaterasutrip/features/trips/restaurants/models/trip_restaurant_status.dart';
import 'package:amaterasutrip/features/trips/restaurants/providers/trip_restaurants_provider.dart';
import 'package:amaterasutrip/features/trips/saved_places/providers/trip_saved_places_provider.dart';
import 'package:amaterasutrip/features/trips/sections/data/trip_bucket_reader.dart';
import 'package:amaterasutrip/features/trips/shopping/models/trip_shopping_item.dart';
import 'package:amaterasutrip/features/trips/shopping/providers/trip_shopping_provider.dart';
import 'package:amaterasutrip/features/trips/sections/models/trip_booking_status.dart';
import 'package:amaterasutrip/features/trips/stays/models/trip_stay.dart';
import 'package:amaterasutrip/features/trips/stays/models/trip_stay_display.dart';
import 'package:amaterasutrip/features/trips/stays/models/trip_stay_status.dart';
import 'package:amaterasutrip/features/trips/stays/providers/trip_stays_provider.dart';
import 'package:amaterasutrip/features/trips/tools/search/trip_search_sources.dart';
import 'package:amaterasutrip/features/trips/transports/providers/trip_transports_provider.dart';
import 'package:amaterasutrip/features/trips/itinerary/models/trip_itinerary_ref.dart';
import 'package:amaterasutrip/features/trips/itinerary/models/trip_itinerary_item.dart';
import 'trip_map_builders.dart';
import 'trip_map_point.dart';

typedef TripMapData = ({
  List<TripMapPoint> points,
  List<TripItineraryRef> withoutPosition,
  List<TripItineraryRef> catalog,
});

typedef TripMapLoader = Future<TripMapData> Function(String tripId);

final tripMapLoaderProvider = Provider<TripMapLoader>(
  (ref) => (tripId) async {
    final stays = ref.read(tripStaysRepositoryProvider).watch(tripId).first;
    final transports = ref
        .read(tripTransportsStoreProvider)
        .watch(tripId)
        .first;
    final reservations = ref
        .read(tripReservationsStoreProvider)
        .watch(tripId)
        .first;
    final restaurants = ref
        .read(tripRestaurantsStoreProvider)
        .watch(tripId)
        .first;
    final places = ref.read(tripSavedPlacesStoreProvider).watch(tripId).first;
    final bucket = ref.read(tripBucketReaderProvider)(tripId);
    // Optional: without shopping the Map and the itinerary still work.
    final shopping = Future(
      () => ref.read(tripShoppingStoreProvider).watch(tripId).first,
    ).catchError((Object _) => <TripShoppingItem>[]);
    final out = TripMapPoints();
    for (final x in await stays) {
      if (x.status == TripStayStatus.cancelled) continue;
      out.add(
        [
          tripMapPointAt(
            'stay-${x.id}',
            TripSearchSection.stays,
            x.id,
            x.shownName,
            x.latitude,
            x.longitude,
            zone: x.city,
            day: x.checkInDate,
            time: x.checkInTime,
            status: x.status == TripStayStatus.booked
                ? TripBookingStatus.booked
                : TripBookingStatus.toBook,
            person: x.createdByUid,
            placeId: x.googlePlaceId,
          ),
        ],
        TripItineraryRef(
          section: TripSearchSection.stays,
          refId: x.id,
          title: x.name,
          zone: x.city,
          day: x.checkInDate,
          time: x.checkInTime,
          endDay: x.checkOutDate,
          status: x.status == TripStayStatus.booked
              ? TripBookingStatus.booked
              : TripBookingStatus.toBook,
          // 1.105.0: two linked items, check-in and check-out, at the
          // same position (one pin on the Map).
          legs: [
            TripItineraryLeg(
              part: TripItineraryPart.checkIn,
              placeName: x.name,
              place: _stayPlace(x),
              day: x.checkInDate,
              time: x.checkInTime,
            ),
            TripItineraryLeg(
              part: TripItineraryPart.checkOut,
              placeName: x.name,
              place: _stayPlace(x),
              day: x.checkOutDate,
              time: x.checkOutTime,
            ),
          ],
        ),
      );
    }
    for (final t in await transports) {
      if (t.status == TripBookingStatus.cancelled) continue;
      final title = t.route.isEmpty ? (t.carrier ?? '') : t.route;
      out.add(
        [
          tripMapPointOf(
            'transport-${t.id}-from',
            TripSearchSection.transports,
            t.id,
            title,
            t.from,
            zone: t.extras.departureCity,
            day: t.departureDate,
            time: t.departureTime,
            status: t.status,
            person: t.createdByUid,
            category: t.type.code,
          ),
          // One pin per stop (1.75.0), between departure and arrival.
          for (final (i, stop) in t.extras.stops.indexed)
            tripMapPointOf(
              'transport-${t.id}-stop-$i',
              TripSearchSection.transports,
              t.id,
              title,
              stop.place,
              day: stop.day,
              time: stop.arrivalTime ?? stop.departureTime,
              status: t.status,
              person: t.createdByUid,
              category: t.type.code,
            ),
          tripMapPointOf(
            'transport-${t.id}-to',
            TripSearchSection.transports,
            t.id,
            title,
            t.to,
            zone: t.extras.arrivalCity,
            day: t.arrivalDate ?? t.departureDate,
            time: t.arrivalTime,
            status: t.status,
            person: t.createdByUid,
            category: t.type.code,
          ),
        ],
        TripItineraryRef(
          section: TripSearchSection.transports,
          category: t.type.code,
          refId: t.id,
          title: title,
          zone: t.extras.departureCity,
          status: t.status,
          day: t.departureDate,
          time: t.departureTime,
          legs: [
            TripItineraryLeg(
              part: TripItineraryPart.departure,
              placeName: t.from.name ?? title,
              place: tripItineraryPlaceOf(t.from, t.extras.departureCity),
              day: t.departureDate,
              time: t.departureTime,
            ),
            for (final (i, stop) in t.extras.stops.indexed)
              TripItineraryLeg(
                part: TripItineraryPart.stop,
                stopIndex: i,
                placeName: stop.name ?? title,
                place: tripItineraryPlaceOf(stop.place, null),
                day: stop.day,
                time: stop.arrivalTime ?? stop.departureTime,
              ),
            TripItineraryLeg(
              part: TripItineraryPart.arrival,
              placeName: t.to.name ?? title,
              place: tripItineraryPlaceOf(t.to, t.extras.arrivalCity),
              day: t.arrivalDate ?? t.departureDate,
              time: t.arrivalTime,
            ),
          ],
        ),
      );
    }
    for (final r in await reservations) {
      if (r.status == TripBookingStatus.cancelled) continue;
      out.add(
        [
          tripMapPointOf(
            'reservation-${r.id}',
            TripSearchSection.reservations,
            r.id,
            r.name,
            r.place,
            zone: r.zoneCity,
            day: r.date,
            time: r.time,
            status: r.status,
            person: r.createdByUid,
            category: r.category.code,
          ),
        ],
        TripItineraryRef(
          section: TripSearchSection.reservations,
          refId: r.id,
          title: r.name,
          zone: r.zoneCity,
          status: r.status,
          day: r.date,
          time: r.time,
        ),
      );
    }
    for (final r in await restaurants) {
      out.add(
        [
          tripMapPointOf(
            'restaurant-${r.id}',
            TripSearchSection.restaurants,
            r.id,
            r.name,
            r.place,
            zone: r.zoneCity,
            day: r.reservationDate,
            time: r.reservationTime,
            status: r.status == TripRestaurantStatus.booked
                ? TripBookingStatus.booked
                : null,
            person: r.createdByUid,
          ),
        ],
        TripItineraryRef(
          section: TripSearchSection.restaurants,
          refId: r.id,
          title: r.name,
          zone: r.zoneCity,
          day: r.reservationDate,
          time: r.reservationTime,
          status: r.status == TripRestaurantStatus.booked
              ? TripBookingStatus.booked
              : null,
        ),
      );
    }
    for (final p in await places) {
      out.add(
        [
          tripMapPointOf(
            'place-${p.id}',
            TripSearchSection.savedPlaces,
            p.id,
            p.name,
            p.place,
            zone: p.area,
            day: p.plannedDay,
            person: p.createdByUid,
            category: p.category.code,
          ),
        ],
        TripItineraryRef(
          section: TripSearchSection.savedPlaces,
          refId: p.id,
          title: p.name,
          zone: p.area,
          day: p.plannedDay,
        ),
      );
    }
    for (final b in await bucket) {
      out.add(
        [
          tripMapPointAt(
            'bucket-${b.id}',
            TripSearchSection.bucketList,
            b.id,
            b.name,
            b.latitude,
            b.longitude,
            zone: b.city,
            person: b.createdByUid,
            placeId: b.googlePlaceId,
            category: b.type.name,
          ),
        ],
        TripItineraryRef(
          section: TripSearchSection.bucketList,
          refId: b.id,
          title: b.name,
          zone: b.city,
        ),
      );
    }
    // Shopping goes in the itinerary by its "where": not on the Map.
    for (final s in await shopping) {
      final where = (s.where ?? '').trim();
      if (where.isEmpty) continue;
      out.catalog.add(
        TripItineraryRef(
          section: TripSearchSection.shopping,
          refId: s.id,
          title: s.name,
          place: TripItineraryPlace(name: where),
        ),
      );
    }
    return (
      points: out.points,
      withoutPosition: out.missing,
      catalog: out.catalog,
    );
  },
);

/// Giro 20 (punto 6): read again whenever a section that feeds it
/// changes (add, edit, delete), so Luoghi salvati, Mappa and Itinerario
/// follow at once. The live lists are the ones the sections already keep:
/// Firestore shares the listen, no extra reads.
final tripMapDataProvider = FutureProvider.autoDispose
    .family<TripMapData, String>((ref, tripId) {
      for (final source in <ProviderListenable<Object?>>[
        tripStaysProvider(tripId).select((v) => v.value),
        tripTransportsProvider(tripId).select((v) => v.value),
        tripReservationsProvider(tripId).select((v) => v.value),
        tripRestaurantsProvider(tripId).select((v) => v.value),
        tripSavedPlacesProvider(tripId).select((v) => v.value),
        tripShoppingProvider(tripId).select((v) => v.value),
      ]) {
        ref.watch(source);
      }
      return ref.watch(tripMapLoaderProvider)(tripId);
    });

/// Position of a stay for its check-in and check-out items.
TripItineraryPlace? _stayPlace(TripStay s) =>
    s.latitude == null || s.longitude == null
    ? null
    : TripItineraryPlace(
        name: s.name,
        latitude: s.latitude,
        longitude: s.longitude,
        zone: s.city,
      );
