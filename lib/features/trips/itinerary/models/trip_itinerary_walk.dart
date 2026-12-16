// Tempi a piedi dell'Itinerario (blocco E, tavola ItinGiorni): stima dalla
// distanza in linea d'aria (+30% per le strade, 80 metri al minuto) e
// "Tempo stretto" quando tra la fine di una tappa e l'inizio della dopo c'è
// meno tempo di quello che serve a piedi. Solo calcoli, nessuna API.

import 'package:amaterasutrip/features/trips/tools/search/trip_search_sources.dart';
import 'trip_itinerary_item.dart';
import 'trip_itinerary_ref.dart';

/// Minuti a piedi stimati per [km] in linea d'aria.
int tripItineraryWalkMinutes(double km) {
  final m = (km * 1000 * 1.3 / 80).ceil();
  return m < 1 ? 1 : m;
}

int? _minutes(String? hhmm) {
  if (hhmm == null) return null;
  final p = hhmm.split(':');
  if (p.length != 2) return null;
  final h = int.tryParse(p[0]), m = int.tryParse(p[1]);
  return h == null || m == null ? null : h * 60 + m;
}

/// Minuti tra la fine di [from] (o il suo inizio) e l'inizio di [to].
int? tripItineraryGapMinutes(TripItineraryItem from, TripItineraryItem to) {
  final end = _minutes(from.endTime ?? from.time);
  final start = _minutes(to.time);
  if (end == null || start == null || start < end) return null;
  return start - end;
}

/// L'alloggio della notte di [day] nel catalogo (check-in <= day < check-out).
String? tripItinerarySleepAt(List<TripItineraryRef> catalog, DateTime day) {
  final d = DateTime(day.year, day.month, day.day);
  for (final r in catalog) {
    final a = r.day, b = r.endDay;
    if (r.section != TripSearchSection.stays || a == null || b == null) {
      continue;
    }
    final from = DateTime(a.year, a.month, a.day);
    final to = DateTime(b.year, b.month, b.day);
    if (!d.isBefore(from) && d.isBefore(to)) return r.title;
  }
  return null;
}

/// Blocco E: the transport the night of [day] is spent on (it leaves that
/// day and arrives on a later one), or null.
String? tripItineraryTransitAt(List<TripItineraryRef> catalog, DateTime day) {
  final d = DateTime(day.year, day.month, day.day);
  for (final r in catalog) {
    if (r.section != TripSearchSection.transports || r.legs.isEmpty) continue;
    final a = r.legs.first.day, b = r.legs.last.day;
    if (a == null || b == null) continue;
    final from = DateTime(a.year, a.month, a.day);
    final to = DateTime(b.year, b.month, b.day);
    if (!d.isBefore(from) && d.isBefore(to)) return r.title;
  }
  return null;
}
