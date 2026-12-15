// "Vicino a te" della Mappa (tavola DuranteMappa): i punti più vicini alla
// posizione del dispositivo, prima le idee della bucket list, con i minuti
// a piedi stimati (80 metri al minuto, in linea d'aria). Solo calcoli.

import 'dart:math' as math;

import 'package:amaterasutrip/features/trips/tools/search/trip_search_sources.dart';
import 'trip_map_point.dart';

/// Metres between two coordinates (haversine).
double tripMapMetres(double lat1, double lon1, double lat2, double lon2) {
  const r = 6371000.0;
  double rad(double d) => d * math.pi / 180;
  final dLat = rad(lat2 - lat1);
  final dLon = rad(lon2 - lon1);
  final a =
      math.pow(math.sin(dLat / 2), 2) +
      math.cos(rad(lat1)) *
          math.cos(rad(lat2)) *
          math.pow(math.sin(dLon / 2), 2);
  return 2 * r * math.asin(math.sqrt(a));
}

/// Minutes on foot for [metres] (at least 1).
int tripMapWalkMinutes(double metres) => math.max(1, (metres / 80).round());

/// The [max] nearest points to ([lat], [lon]): bucket list ideas first when
/// there are any, otherwise every point.
List<(TripMapPoint, double)> tripMapNearest(
  List<TripMapPoint> points,
  double lat,
  double lon, {
  int max = 5,
}) {
  final ideas = [
    for (final p in points)
      if (p.section == TripSearchSection.bucketList) p,
  ];
  final pool = ideas.isEmpty ? points : ideas;
  final out = [
    for (final p in pool)
      if (p.place.latitude != null && p.place.longitude != null)
        (p, tripMapMetres(lat, lon, p.place.latitude!, p.place.longitude!)),
  ]..sort((a, b) => a.$2.compareTo(b.$2));
  return out.take(max).toList();
}
