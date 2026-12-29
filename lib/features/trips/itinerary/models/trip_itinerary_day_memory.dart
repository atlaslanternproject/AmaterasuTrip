// Giorno predefinito dell'Itinerario (1.106.1): il giorno scelto nella vista
// "Giorno per giorno" o l'ultimo giorno usato (voce aggiunta o modificata),
// ricordato per viaggio durante la sessione; vale per il "+" e per
// "Aggiungi all'itinerario" dalle card. Altrimenti oggi o il primo giorno.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';

import 'trip_itinerary_logic.dart';

abstract final class TripItineraryDayMemory {
  static final _days = <String, DateTime>{};

  static void remember(String tripId, DateTime day) =>
      _days[tripId] = TripItineraryLogic.dateOnly(day);

  /// Giro 20 (punto 41): after adding an element with several days (a
  /// stay: check-in and check-out), today when it is one of them, else
  /// the first (check-in), not the last.
  static void rememberAdded(
    String tripId,
    List<DateTime> added, {
    DateTime? now,
  }) {
    if (added.isEmpty) return;
    if (!amaterasuDatiTestiEnabled) return remember(tripId, added.last);
    final days = [for (final d in added) TripItineraryLogic.dateOnly(d)]
      ..sort();
    final today = TripItineraryLogic.dateOnly(now ?? DateTime.now());
    final inside = !today.isBefore(days.first) && !today.isAfter(days.last);
    remember(tripId, inside ? today : days.first);
  }

  /// The remembered day when it is a day of the trip, else today (inside
  /// the trip) or the first day.
  static DateTime pick(String tripId, List<DateTime> days, DateTime now) {
    final kept = _days[tripId];
    if (kept != null && days.contains(kept)) return kept;
    final today = TripItineraryLogic.dateOnly(now);
    return days.contains(today) ? today : days.first;
  }

  /// For tests.
  static void clear() => _days.clear();
}
