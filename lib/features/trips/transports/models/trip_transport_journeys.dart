// Raggruppa le tratte per la vista "Linea" dei Trasporti: stesso codice di
// prenotazione nella stessa card; con i dati v2 andata e ritorno (attesa
// oltre il limite degli scali) diventano blocchi separati.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';

import 'trip_transport.dart';
import 'trip_transport_schedule.dart';
import 'trip_transport_timeline.dart';

/// Tratte raggruppate per codice (senza codice: una per gruppo), in ordine.
List<List<TripTransport>> tripTransportLineGroups(List<TripTransport> items) {
  final groups = <String, List<TripTransport>>{};
  for (final t in items) {
    final code = t.bookingCode?.trim();
    final key = code == null || code.isEmpty ? '#${t.id}' : code;
    (groups[key] ??= []).add(t);
  }
  if (!amaterasuTripDataV2Enabled) return groups.values.toList();
  return [for (final g in groups.values) ...tripTransportJourneys(g)];
}

/// Blocco E: dentro lo stesso codice, andata e ritorno sono blocchi diversi
/// (una nuova tratta comincia quando l'attesa supera il limite degli scali).
List<List<TripTransport>> tripTransportJourneys(List<TripTransport> legs) {
  final sorted = [...legs]
    ..sort(
      (a, b) => (TripTransportTimeline.departure(a) ?? a.departureDate)
          .compareTo(TripTransportTimeline.departure(b) ?? b.departureDate),
    );
  final result = <List<TripTransport>>[];
  for (final leg in sorted) {
    final arrived = result.isEmpty
        ? null
        : TripTransportTimeline.arrival(result.last.last);
    final left = TripTransportTimeline.departure(leg);
    final wait = arrived == null || left == null
        ? null
        : left.difference(arrived).inMinutes;
    if (wait != null &&
        wait >= 0 &&
        wait <= TripTransportSchedule.maxLayoverMinutes) {
      result.last.add(leg);
    } else {
      result.add([leg]);
    }
  }
  return result;
}

/// 0 (outbound) or 1 (return) when [group] is one of exactly two journeys
/// with the same booking code; null otherwise (one journey or a tour).
int? tripTransportJourneyPart(
  List<List<TripTransport>> groups,
  List<TripTransport> group,
) {
  if (!amaterasuTripDataV2Enabled) return null;
  final code = group.first.bookingCode?.trim();
  if (code == null || code.isEmpty) return null;
  final same = [
    for (final g in groups)
      if (g.first.bookingCode?.trim() == code) g,
  ];
  if (same.length != 2) return null;
  return identical(same.first, group) ? 0 : 1;
}
