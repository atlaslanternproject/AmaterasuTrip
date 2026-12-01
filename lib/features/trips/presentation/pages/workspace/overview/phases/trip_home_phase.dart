// Fase della Home del viaggio (HOME-VIAGGIO.md, 1.96.0): Prima (oggi prima
// dell'inizio), Durante (dall'inizio alla fine compresi), Dopo (oggi dopo la
// fine), con le date nel fuso del dispositivo. Solo calcoli, provabili.

import 'package:amaterasutrip/features/trips/models/trip.dart';

enum TripHomePhase { before, during, after }

DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);

TripHomePhase tripHomePhaseOf(Trip trip, DateTime now) {
  final today = _day(now);
  if (today.isBefore(_day(trip.startDate))) return TripHomePhase.before;
  if (today.isAfter(_day(trip.endDate))) return TripHomePhase.after;
  return TripHomePhase.during;
}

/// Days until the start (0 on the first day).
int tripHomeDaysToStart(Trip trip, DateTime now) =>
    _day(trip.startDate).difference(_day(now)).inDays;

/// (day of the trip, total days) while it is going on.
(int, int) tripHomeDayOf(Trip trip, DateTime now) {
  final start = _day(trip.startDate);
  final total = _day(trip.endDate).difference(start).inDays + 1;
  final day = _day(now).difference(start).inDays + 1;
  return (day.clamp(1, total < 1 ? 1 : total), total < 1 ? 1 : total);
}
