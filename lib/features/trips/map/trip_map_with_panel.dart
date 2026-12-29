// Mappa con il pannello info a destra sul computer (giro 2 del 16/12): il
// pannello mostra il luogo del segnaposto toccato; all'apertura il primo
// luogo di oggi (o il primo del viaggio). Sul telefono resta il riquadro
// in basso di sempre.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_info_panel.dart';
import 'package:amaterasutrip/features/trips/itinerary/models/trip_itinerary_logic.dart';
import 'trip_map_point.dart';
import 'trip_map_point_sheet.dart';

/// Whether the map shows the info panel at this width.
bool tripMapUsesPanel(BuildContext context, bool wanted) =>
    wanted && amaterasuInfoPanelV2Enabled && AmaterasuInfoLayout.shows(context);

/// The first place of [today] (by time), else the first place.
TripMapPoint? tripMapFirstPoint(List<TripMapPoint> points, DateTime today) {
  final day = TripItineraryLogic.dateOnly(today);
  final ofToday = [
    for (final p in points)
      if (p.day != null && TripItineraryLogic.dateOnly(p.day!) == day) p,
  ]..sort((a, b) => (a.time ?? '99').compareTo(b.time ?? '99'));
  return ofToday.firstOrNull ?? points.firstOrNull;
}

class TripMapWithPanel extends StatelessWidget {
  const TripMapWithPanel({
    super.key,
    required this.tripId,
    required this.points,
    required this.selected,
    required this.map,
  });

  final String tripId;
  final List<TripMapPoint> points;
  final TripMapPoint? selected;
  final Widget map;

  @override
  Widget build(BuildContext context) {
    final shown = selected ?? tripMapFirstPoint(points, DateTime.now());
    return AmaterasuInfoLayout(
      keyPrefix: 'map',
      edgeGap: amaterasuDatiTestiEnabled,
      list: map,
      panel: shown == null
          ? null
          : TripMapPointSheet(tripId: tripId, point: shown),
    );
  }
}
