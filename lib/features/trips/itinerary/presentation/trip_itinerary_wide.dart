// Itinerario sul computer (tavola ItinComputer, blocco E): elenco dei
// giorni a sinistra, il giorno scelto al centro e, se c'è spazio, la mappa
// di quel giorno a destra.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/features/trips/map/trip_map_point.dart';
import 'package:amaterasutrip/features/trips/map/trip_map_view.dart';
import '../models/trip_itinerary_day_memory.dart';
import '../models/trip_itinerary_item.dart';
import 'trip_itinerary_day_content.dart';
import 'trip_itinerary_day_map.dart';
import 'trip_itinerary_day_view.dart';
import 'trip_itinerary_line.dart';
import 'trip_itinerary_info_sheet.dart';
import '../models/trip_itinerary_logic.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_info_panel.dart';

/// Larghezza da cui il giorno ha accanto l'elenco dei giorni.
const double tripItineraryWideMin = 1100;

/// Larghezza da cui c'è anche la mappa del giorno.
const double tripItineraryMapColumnMin = 1400;

class TripItineraryWide extends StatefulWidget {
  const TripItineraryWide({
    super.key,
    required this.tripId,
    required this.all,
    required this.shown,
    required this.days,
    required this.points,
    required this.actions,
    required this.filtered,
    required this.onReorder,
    required this.onOpenDay,
  });

  final String tripId;
  final List<TripItineraryItem> all, shown;
  final List<DateTime> days;
  final List<TripMapPoint> points;
  final TripItineraryActions actions;
  final bool filtered;
  final ValueChanged<List<TripItineraryItem>> onReorder;
  final ValueChanged<DateTime> onOpenDay;

  @override
  State<TripItineraryWide> createState() => _TripItineraryWideState();
}

class _TripItineraryWideState extends State<TripItineraryWide> {
  /// Item in the info panel (giro 2); null: the first of the day.
  String? _picked;

  @override
  Widget build(BuildContext context) {
    final w = widget;
    final tripId = w.tripId;
    final all = w.all;
    final shown = w.shown;
    final days = w.days;
    final points = w.points;
    final filtered = w.filtered;
    final onReorder = w.onReorder;
    final onOpenDay = w.onOpenDay;
    final day = TripItineraryDayMemory.pick(tripId, days, DateTime.now());
    final dayPoints = tripItineraryPointsOfDay(points, day);
    final panel = amaterasuInfoPanelV2Enabled;
    final ofDay = tripItineraryNumbered(TripItineraryLogic.ofDay(shown, day));
    final picked =
        ofDay.where((i) => i.id == _picked).firstOrNull ?? ofDay.firstOrNull;
    final actions = panel
        ? w.actions.withPick(picked?.id, (i) => setState(() => _picked = i.id))
        : w.actions;
    final width = MediaQuery.sizeOf(context).width;
    final withMap = panel
        ? width >= tripItineraryMapColumnMin + AmaterasuLayout.infoPanelWidth
        : width >= tripItineraryMapColumnMin;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 340,
          child: TripItineraryLine(
            all: all,
            days: days,
            sleepOf: actions.sleepOf ?? (_) => null,
            transitOf: actions.transitOf,
            onOpenDay: onOpenDay,
          ),
        ),
        Expanded(
          child: TripItineraryDayView(
            key: ValueKey(day),
            tripId: tripId,
            all: all,
            shown: shown,
            days: days,
            actions: actions,
            filtered: filtered,
            onReorder: onReorder,
          ),
        ),
        if (panel && picked != null)
          AmaterasuInfoPanel(
            key: const Key('itinerary-info-panel'),
            child: TripItineraryInfoSheet(
              tripId: tripId,
              item: picked,
              actions: actions,
              previous: ofDay.indexOf(picked) > 0
                  ? ofDay[ofDay.indexOf(picked) - 1]
                  : null,
            ),
          ),
        if (withMap)
          SizedBox(
            width: 380,
            child: TripMapView(
              key: const Key('itinerary-wide-map'),
              tripId: tripId,
              points: dayPoints,
              routes: tripMapRoutes(dayPoints),
            ),
          ),
      ],
    );
  }
}
