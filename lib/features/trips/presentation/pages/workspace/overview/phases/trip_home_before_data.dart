// Dati della fase "Prima" della Home del viaggio (HOME-VIAGGIO passo 2,
// 1.97.0): prontezza voce per voce, prossime scadenze e avanzamento della
// Valigia. Una sola lettura all'apertura con le letture esistenti (alloggi,
// trasporti, prenotazioni, checklist, budget personale); calcoli puri.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/features/trips/checklists/models/trip_checklist.dart';
import 'package:amaterasutrip/features/trips/checklists/providers/trip_checklists_provider.dart';
import 'package:amaterasutrip/features/trips/models/trip.dart';
import 'package:amaterasutrip/features/trips/reservations/models/trip_reservation.dart';
import 'package:amaterasutrip/features/trips/reservations/providers/trip_reservations_provider.dart';
import 'package:amaterasutrip/features/trips/sections/models/trip_booking_status.dart';
import 'package:amaterasutrip/features/trips/stays/models/trip_stay.dart';
import 'package:amaterasutrip/features/trips/stays/models/trip_stays_gaps.dart';
import 'package:amaterasutrip/features/trips/stays/providers/trip_stays_context_provider.dart';
import 'package:amaterasutrip/features/trips/stays/providers/trip_stays_provider.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport_nights.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport_schedule.dart';
import 'package:amaterasutrip/features/trips/transports/providers/trip_transports_provider.dart';
import 'trip_home_display_name.dart';

/// Kind of a deadline before the trip.
enum TripHomeDeadlineKind { bookBy, freeCancellation, checkIn }

typedef TripHomeDeadline = ({
  TripHomeDeadlineKind kind,
  DateTime at,
  String name,
  String section,
});

class TripHomeBefore {
  const TripHomeBefore({
    required this.stays,
    required this.transports,
    required this.reservations,
    required this.checklists,
    required this.hasPersonalBudget,
  });

  final List<TripStay> stays;
  final List<TripTransport> transports;
  final List<TripReservation> reservations;
  final List<TripChecklist> checklists;
  final bool hasPersonalBudget;

  static DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);

  /// Nights of the trip without an active stay.
  int uncoveredNights(Trip trip) => TripStaysGaps.uncoveredNights(
    stays,
    trip.startDate,
    trip.endDate,
    inTransit: amaterasuTripDataV2Enabled
        ? tripTransportNights(transports)
        : const {},
  ).length;

  Iterable<TripTransport> get _active => transports.where((t) => t.isActive);

  // 1.118.1: outbound and return by dates and places, not only on the
  // first and last day. Departure moment = date + time (noon without one);
  // the middle of the trip splits outbound from return.
  static DateTime _at(TripTransport t) {
    final hm = (t.departureTime ?? '12:00').split(':');
    return _day(t.departureDate).add(
      Duration(
        hours: int.tryParse(hm.first) ?? 12,
        minutes: hm.length > 1 ? int.tryParse(hm[1]) ?? 0 : 0,
      ),
    );
  }

  static DateTime _middle(Trip trip) {
    final start = _day(trip.startDate);
    final end = _day(trip.endDate).add(const Duration(days: 1));
    return start.add(end.difference(start) ~/ 2);
  }

  /// The transport leaving from the trip destination (same city name).
  static bool _fromDestination(TripTransport t, Trip trip) {
    final city = (t.extras.departureCity ?? t.from.name ?? '').toLowerCase();
    final dest = trip.destination.split(',').first.trim().toLowerCase();
    return dest.isNotEmpty && city.contains(dest);
  }

  List<TripTransport> _sorted(Trip trip) {
    final from = _day(trip.startDate).subtract(const Duration(days: 3));
    final to = _day(trip.endDate).add(const Duration(days: 4));
    return [
      for (final t in _active)
        if (!_at(t).isBefore(from) && _at(t).isBefore(to)) t,
    ]..sort((a, b) => _at(a).compareTo(_at(b)));
  }

  /// The first transport leaving before the middle of the trip (from three
  /// days before the start), not from the destination.
  TripTransport? outbound(Trip trip) {
    final mid = _middle(trip);
    for (final t in _sorted(trip)) {
      if (_at(t).isBefore(mid) && !_fromDestination(t, trip)) return t;
    }
    return null;
  }

  /// The last transport leaving after the middle of the trip (up to three
  /// days after the end), or leaving from the destination.
  TripTransport? returnLeg(Trip trip) {
    final mid = _middle(trip);
    final out = outbound(trip);
    for (final t in _sorted(trip).reversed) {
      if (identical(t, out)) continue;
      if (!_at(t).isBefore(mid) || _fromDestination(t, trip)) return t;
    }
    return null;
  }

  bool hasOutbound(Trip trip) => outbound(trip) != null;

  bool hasReturn(Trip trip) => returnLeg(trip) != null;

  /// (done, total) of the "Valigia" lists (template "packing").
  (int, int) get packing {
    final lists = checklists.where((c) => c.template == 'packing');
    return (
      lists.fold(0, (s, c) => s + c.doneCount),
      lists.fold(0, (s, c) => s + c.entries.length),
    );
  }

  /// Next deadlines from [now], soonest first (at most [max]).
  List<TripHomeDeadline> deadlines(DateTime now, {int max = 5}) {
    final today = _day(now);
    final out = <TripHomeDeadline>[
      for (final r in reservations)
        if (r.bookBy case final d?
            when r.status == TripBookingStatus.toBook && !d.isBefore(today))
          (
            kind: TripHomeDeadlineKind.bookBy,
            at: d,
            name: r.name,
            section: 'bookings',
          ),
      for (final s in stays)
        if (s.freeCancellationUntil case final d? when !d.isBefore(today))
          (
            kind: TripHomeDeadlineKind.freeCancellation,
            at: d,
            name: s.name,
            section: 'hotels',
          ),
      for (final t in _active)
        if (TripTransportSchedule.checkInOpens(t) case final d?
            when d.isAfter(now))
          (
            kind: TripHomeDeadlineKind.checkIn,
            at: d,
            name: amaterasuPuntiMinoriEnabled
                ? tripHomeLegName(t)
                : t.route.isEmpty
                ? (t.carrier ?? '')
                : t.route,
            section: 'transport',
          ),
    ]..sort((a, b) => a.at.compareTo(b.at));
    return out.take(max).toList();
  }
}

typedef TripHomeBeforeLoader = Future<TripHomeBefore> Function(String tripId);

final tripHomeBeforeLoaderProvider = Provider<TripHomeBeforeLoader>(
  (ref) => (tripId) async {
    final api = ref.read(tripStaysBudgetApiProvider(tripId));
    bool personal;
    try {
      personal = await api.personalBudgetRepository.watch(tripId).first != null;
    } catch (_) {
      personal = false;
    }
    return TripHomeBefore(
      stays: await ref.read(tripStaysRepositoryProvider).watch(tripId).first,
      transports: await ref
          .read(tripTransportsStoreProvider)
          .watch(tripId)
          .first,
      reservations: await ref
          .read(tripReservationsStoreProvider)
          .watch(tripId)
          .first,
      checklists: await ref
          .read(tripChecklistsStoreProvider)
          .watch(tripId)
          .first,
      hasPersonalBudget: personal,
    );
  },
);

/// Read once when the home opens; kept while it is open.
final tripHomeBeforeProvider = FutureProvider.autoDispose
    .family<TripHomeBefore, String>(
      (ref, tripId) => ref.watch(tripHomeBeforeLoaderProvider)(tripId),
    );
