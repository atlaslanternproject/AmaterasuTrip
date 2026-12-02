// Mappa dei ricordi (1.115.0): una pagina con la stessa mappa dell'app
// (TripMapView) e un pin per ogni pagina di diario con un luogo, in ordine
// di giorno; nessuna chiamata in più (i luoghi sono già nei ricordi).

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/features/trips/itinerary/models/trip_itinerary_item.dart';
import 'package:amaterasutrip/features/trips/map/trip_map_point.dart';
import 'package:amaterasutrip/features/trips/map/trip_map_view.dart';
import 'package:amaterasutrip/features/trips/memories/models/trip_memory.dart';
import 'package:amaterasutrip/features/trips/tools/search/trip_search_sources.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

/// Diary pages with a position, as pins, oldest first.
List<TripMapPoint> tripMemoryPoints(List<TripMemory> items) {
  final dated = [
    for (final m in items)
      if (m.place.latitude != null && m.place.longitude != null) m,
  ]..sort((a, b) => (a.date ?? DateTime(0)).compareTo(b.date ?? DateTime(0)));
  return [
    for (final m in dated)
      TripMapPoint(
        id: 'memory-${m.id}',
        title: m.place.name ?? m.moment ?? '',
        place: TripItineraryPlace(
          name: m.place.name ?? '',
          latitude: m.place.latitude,
          longitude: m.place.longitude,
        ),
        section: TripSearchSection.memories,
        refId: m.id,
        day: m.date,
        placeId: m.place.placeId,
      ),
  ];
}

Future<void> showTripMemoriesMap(
  BuildContext context, {
  required String tripId,
  required List<TripMemory> items,
}) {
  final points = tripMemoryPoints(items);
  return Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (context) => Scaffold(
        key: const Key('memory-map-page'),
        backgroundColor: AmaterasuColors.surfaceDeep,
        appBar: AppBar(
          backgroundColor: AmaterasuColors.surfaceDeep,
          foregroundColor: AmaterasuColors.textPrimary,
          title: Text(AppLocalizations.of(context)!.memoryMap),
        ),
        body: TripMapView(
          tripId: tripId,
          points: points,
          routes: tripMapRoutes(points),
        ),
      ),
    ),
  );
}
