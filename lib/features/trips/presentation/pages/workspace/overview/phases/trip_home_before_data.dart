// Dati della fase "Prima" della Home del viaggio (HOME-VIAGGIO passo 2,
// 1.97.0): prontezza voce per voce, prossime scadenze e avanzamento della
// Valigia. Una sola lettura all'apertura con le letture esistenti (alloggi,
// trasporti, prenotazioni, checklist, budget personale); calcoli puri.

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
import 'package:amaterasutrip/features/trips/transports/models/trip_transport_schedule.dart';
import 'package:amaterasutrip/features/trips/transports/providers/trip_transports_provider.dart';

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
  int uncoveredNights(Trip trip) =>
      TripStaysGaps.uncoveredNights(stays, trip.startDate, trip.endDate).length;

  Iterable<TripTransport> get _active => transports.where((t) => t.isActive);

  /// A transport leaving around the start (the day before or the first day).
  bool hasOutbound(Trip trip) => _active.any(
    (t) =>
        !_day(
          t.departureDate,
        ).isBefore(_day(trip.startDate).subtract(const Duration(days: 1))) &&
        !_day(t.departureDate).isAfter(_day(trip.startDate)),
  );

  /// A transport leaving around the end (the last day or the day after).
  bool hasReturn(Trip trip) => _active.any(
    (t) =>
        !_day(t.departureDate).isBefore(_day(trip.endDate)) &&
        !_day(
          t.departureDate,
        ).isAfter(_day(trip.endDate).add(const Duration(days: 1))),
  );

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
            name: t.route.isEmpty ? (t.carrier ?? '') : t.route,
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
