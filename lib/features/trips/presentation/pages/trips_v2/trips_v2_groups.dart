// "I miei viaggi" come la tavola Viaggi: i tre gruppi. In corso e prossimi
// (attivi non ancora finiti, dal più vicino), Conclusi (attivi con il
// ritorno passato, dal più recente), Archivio (viaggi chiusi). Solo come
// si mostrano: i dati non cambiano.

import 'package:amaterasutrip/features/trips/models/trip.dart';

enum TripsV2Group { now, done, archive }

DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);

TripsV2Group tripsV2GroupOf(Trip trip, DateTime today) {
  if (trip.status == TripStatus.closed) return TripsV2Group.archive;
  return _day(trip.endDate).isBefore(_day(today))
      ? TripsV2Group.done
      : TripsV2Group.now;
}

/// The trips of each group, in the order of the board.
Map<TripsV2Group, List<Trip>> tripsV2Groups(List<Trip> trips, DateTime today) {
  final groups = {for (final g in TripsV2Group.values) g: <Trip>[]};
  for (final trip in trips) {
    groups[tripsV2GroupOf(trip, today)]!.add(trip);
  }
  groups[TripsV2Group.now]!.sort((a, b) => a.startDate.compareTo(b.startDate));
  groups[TripsV2Group.done]!.sort((a, b) => b.endDate.compareTo(a.endDate));
  groups[TripsV2Group.archive]!.sort(
    (a, b) => b.startDate.compareTo(a.startDate),
  );
  return groups;
}

/// Days from [today] to the start of [trip] (0 if already started).
int tripsV2DaysTo(Trip trip, DateTime today) {
  final days = DateTime.utc(
    trip.startDate.year,
    trip.startDate.month,
    trip.startDate.day,
  ).difference(DateTime.utc(today.year, today.month, today.day)).inDays;
  return days < 0 ? 0 : days;
}
