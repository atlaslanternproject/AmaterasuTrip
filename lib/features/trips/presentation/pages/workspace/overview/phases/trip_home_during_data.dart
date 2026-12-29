// Dati della fase "Durante" della Home del viaggio (HOME-VIAGGIO passo 3,
// 1.98.0): "Oggi" in ordine di orario (alloggi, trasporti, prenotazioni,
// ristoranti, voci libere dell'Itinerario), prossimo evento e fuso della
// destinazione. Una sola lettura all'apertura con le letture esistenti.

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/features/trips/itinerary/data/trip_itinerary_repository.dart';
import 'package:amaterasutrip/features/trips/itinerary/models/trip_itinerary_item.dart';
import 'package:amaterasutrip/features/trips/reservations/models/trip_reservation.dart';
import 'package:amaterasutrip/features/trips/reservations/providers/trip_reservations_provider.dart';
import 'package:amaterasutrip/features/trips/restaurants/models/trip_restaurant.dart';
import 'package:amaterasutrip/features/trips/restaurants/providers/trip_restaurants_provider.dart';
import 'package:amaterasutrip/features/trips/sections/models/trip_booking_status.dart';
import 'package:amaterasutrip/features/trips/stays/models/trip_stay.dart';
import 'package:amaterasutrip/features/trips/stays/models/trip_stay_status.dart';
import 'package:amaterasutrip/features/trips/stays/providers/trip_stays_provider.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport.dart';
import 'package:amaterasutrip/features/trips/transports/providers/trip_transports_provider.dart';

/// What an entry of "Oggi" is.
enum TripHomeTodayKind {
  checkIn,
  checkOut,
  transport,
  reservation,
  restaurant,
  itinerary,
}

typedef TripHomeTodayEntry = ({
  TripHomeTodayKind kind,
  String? time,
  String name,
  String page,
  // Giro 20 (punto 15): where Indicazioni goes; null = no button.
  String? place,
});

class TripHomeDuring {
  const TripHomeDuring({
    this.stays = const [],
    this.transports = const [],
    this.reservations = const [],
    this.restaurants = const [],
    this.itinerary = const [],
  });

  final List<TripStay> stays;
  final List<TripTransport> transports;
  final List<TripReservation> reservations;
  final List<TripRestaurant> restaurants;
  final List<TripItineraryItem> itinerary;

  static bool _same(DateTime? a, DateTime b) =>
      a != null && a.year == b.year && a.month == b.month && a.day == b.day;

  /// The first non-empty of [a] and [b].
  static String? _place(String? a, String? b) {
    for (final v in [a, b]) {
      if (v != null && v.trim().isNotEmpty) return v.trim();
    }
    return null;
  }

  /// Entries of [now]'s day: timed ones by time, then the others.
  List<TripHomeTodayEntry> today(DateTime now) {
    final out = <TripHomeTodayEntry>[
      for (final s in stays)
        if (s.status != TripStayStatus.cancelled) ...[
          if (_same(s.checkInDate, now))
            (
              kind: TripHomeTodayKind.checkIn,
              time: s.checkInTime,
              name: s.name,
              page: 'hotels',
              place: _place(s.address, s.name),
            ),
          if (_same(s.checkOutDate, now))
            (
              kind: TripHomeTodayKind.checkOut,
              time: s.checkOutTime,
              name: s.name,
              page: 'hotels',
              place: _place(s.address, s.name),
            ),
        ],
      for (final t in transports)
        if (t.isActive && _same(t.departureDate, now))
          (
            kind: TripHomeTodayKind.transport,
            time: t.departureTime,
            name: t.route.isEmpty ? (t.carrier ?? '') : t.route,
            page: 'transport',
            place: null,
          ),
      for (final r in reservations)
        if (r.status != TripBookingStatus.cancelled && _same(r.date, now))
          (
            kind: TripHomeTodayKind.reservation,
            time: r.time,
            name: r.name,
            page: 'bookings',
            place: _place(r.place.address, r.place.name),
          ),
      for (final r in restaurants)
        if (_same(r.reservationDate, now))
          (
            kind: TripHomeTodayKind.restaurant,
            time: r.reservationTime,
            name: r.name,
            page: 'restaurants',
            place: _place(r.place.address, r.place.name ?? r.name),
          ),
      // Linked items are the elements above: only the free ones.
      for (final i in itinerary)
        if (i.kind == TripItineraryKind.free && _same(i.day, now))
          (
            kind: TripHomeTodayKind.itinerary,
            time: i.time,
            name: i.title,
            page: '',
            place: _place(null, i.place?.name),
          ),
    ];
    int rank(TripHomeTodayEntry e) => e.time == null ? 1 : 0;
    out.sort((a, b) {
      final r = rank(a).compareTo(rank(b));
      return r != 0 ? r : (a.time ?? '').compareTo(b.time ?? '');
    });
    return out;
  }

  /// The first timed entry of today not passed yet (device time).
  static TripHomeTodayEntry? next(
    List<TripHomeTodayEntry> today,
    DateTime now,
  ) {
    String two(int v) => v.toString().padLeft(2, '0');
    final clock = '${two(now.hour)}:${two(now.minute)}';
    for (final e in today) {
      if (e.time != null && e.time!.compareTo(clock) >= 0) return e;
    }
    return null;
  }

  /// Time zone of the destination saved in the transports, if any.
  String? get zone {
    for (final t in transports.where((t) => t.isActive)) {
      final z = t.extras.arrivalZone ?? t.extras.departureZone;
      if (z != null && z.contains('/')) return z;
    }
    return null;
  }
}

typedef TripHomeDuringLoader = Future<TripHomeDuring> Function(String tripId);

final tripHomeDuringLoaderProvider = Provider<TripHomeDuringLoader>(
  (ref) => (tripId) async {
    Future<List<T>> read<T>(Stream<List<T>> s) async {
      try {
        return await s.first;
      } catch (_) {
        return const [];
      }
    }

    return TripHomeDuring(
      stays: await read(ref.read(tripStaysRepositoryProvider).watch(tripId)),
      transports: await read(
        ref.read(tripTransportsStoreProvider).watch(tripId),
      ),
      reservations: await read(
        ref.read(tripReservationsStoreProvider).watch(tripId),
      ),
      restaurants: await read(
        ref.read(tripRestaurantsStoreProvider).watch(tripId),
      ),
      itinerary: await read(ref.read(tripItineraryStoreProvider).watch(tripId)),
    );
  },
);

/// Read once when the home opens; kept while it is open.
final tripHomeDuringProvider = FutureProvider.autoDispose
    .family<TripHomeDuring, String>(
      (ref, tripId) => ref.watch(tripHomeDuringLoaderProvider)(tripId),
    );
