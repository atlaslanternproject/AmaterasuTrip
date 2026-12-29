// Raccoglitore dei luoghi (blocco D, tavola LuoghiSalvati, decisione 13):
// dal catalogo della Mappa (tutti gli elementi delle sezioni, una lettura
// per apertura) ogni luogo una volta sola, con le sezioni dove compare, e
// raggruppato per zona ("Altri luoghi" senza zona).

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/itinerary/models/trip_itinerary_ref.dart';
import 'package:amaterasutrip/features/trips/models/trip_places.dart';
import 'package:amaterasutrip/features/trips/tools/search/trip_search_sources.dart';

class TripCollectedPlace {
  TripCollectedPlace(this.name, this.zone);

  final String name;
  final String? zone;
  final List<TripItineraryRef> refs = [];

  /// Sezioni dove compare, senza doppioni, nell'ordine trovato.
  List<TripSearchSection> get sections =>
      {for (final r in refs) r.section}.toList();
}

String _key(String name) =>
    name.trim().toLowerCase().replaceAll(RegExp(r'\s+'), ' ');

/// I luoghi del catalogo, ognuno una volta sola.
List<TripCollectedPlace> tripCollectPlaces(List<TripItineraryRef> catalog) {
  final byKey = <String, TripCollectedPlace>{};
  for (final r in catalog) {
    final name = (r.place?.name ?? '').trim().isEmpty ? r.title : r.place!.name;
    if (name.trim().isEmpty) continue;
    final zone = r.place?.zone ?? r.zone;
    final place = byKey.putIfAbsent(
      _key(name),
      () => TripCollectedPlace(name.trim(), zone),
    );
    place.refs.add(r);
  }
  return byKey.values.toList();
}

/// Luoghi per zona, zone in ordine alfabetico e quelli senza zona in fondo.
List<(String?, List<TripCollectedPlace>)> tripPlacesByZone(
  List<TripCollectedPlace> places,
) {
  final zones = <String?, List<TripCollectedPlace>>{};
  // Giro 20 (punto 45): "Lisboa" and "Lisbona" are one zone.
  final group = amaterasuZoneGrouper([for (final p in places) p.zone]);
  for (final p in places) {
    final zone = amaterasuDatiTestiEnabled
        ? group(p.zone, p.name)
        : (p.zone?.trim().isEmpty ?? true)
        ? null
        : p.zone!.trim();
    (zones[zone] ??= []).add(p);
  }
  final named = zones.keys.whereType<String>().toList()..sort();
  return [
    for (final z in named) (z, zones[z]!),
    if (zones[null] case final rest?) (null, rest),
  ];
}
