// Itinerario sul computer (tavola ItinComputer, blocco E): elenco dei
// giorni a sinistra, il giorno scelto al centro e, se c'è spazio, la mappa
// di quel giorno a destra. Sesto giro (G16): a destra sempre la mappa del
// giorno; toccando una tappa la sua scheda ne prende il posto.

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
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_info_panel.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

/// Larghezza da cui il giorno ha accanto l'elenco dei giorni.
const double tripItineraryWideMin = 1100;

/// Larghezza da cui c'è anche la mappa del giorno.
const double tripItineraryMapColumnMin = 1400;

/// Giro 20 (punto 4): the day in the middle is never narrower than this;
/// without room the list of days goes first (the day shows its pills).
const double tripItineraryMiddleMin = 420;

/// Whether the list of days fits beside the day and a [right] column.
bool tripItineraryLineFits(double width, double right) =>
    width - 340 - right >= tripItineraryMiddleMin;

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
    // Sesto giro (G16): the map of the day until a stop is chosen.
    final board = amaterasuItinerarioComputerEnabled;
    final chosen = ofDay.where((i) => i.id == _picked).firstOrNull;
    final picked = board ? chosen : chosen ?? ofDay.firstOrNull;
    final actions = panel || board
        ? w.actions.withPick(picked?.id, (i) => setState(() => _picked = i.id))
        : w.actions;
    final width = MediaQuery.sizeOf(context).width;
    final withMap = panel
        ? width >= tripItineraryMapColumnMin + AmaterasuLayout.infoPanelWidth
        : width >= tripItineraryMapColumnMin;
    final right = board || (panel && picked != null)
        ? AmaterasuLayout.infoPanelWidth
        : (withMap ? 380.0 : 0.0);
    return LayoutBuilder(
      builder: (context, box) {
        final line = tripItineraryLineFits(box.maxWidth, right);
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (line)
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
                strip: !amaterasuDoppioniEnabled || !line,
              ),
            ),
            if (board)
              picked == null
                  ? Padding(
                      // Same edge as the info panel that takes its place.
                      padding: const EdgeInsets.symmetric(
                        vertical: AmaterasuSpacing.sm2,
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(AmaterasuRadius.lg),
                        child: SizedBox(
                          width: AmaterasuLayout.infoPanelWidth,
                          child: TripMapView(
                            key: const Key('itinerary-wide-map'),
                            tripId: tripId,
                            points: dayPoints,
                            routes: tripMapRoutes(dayPoints),
                          ),
                        ),
                      ),
                    )
                  : AmaterasuInfoPanel(
                      key: const Key('itinerary-info-panel'),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextButton.icon(
                            key: const Key('itinerary-back-to-map'),
                            onPressed: () => setState(() => _picked = null),
                            icon: const Icon(Icons.map_rounded),
                            label: Text(
                              AppLocalizations.of(context)!.itineraryBackToMap,
                            ),
                          ),
                          TripItineraryInfoSheet(
                            tripId: tripId,
                            item: picked,
                            actions: actions,
                            previous: ofDay.indexOf(picked) > 0
                                ? ofDay[ofDay.indexOf(picked) - 1]
                                : null,
                          ),
                        ],
                      ),
                    )
            else if (panel && picked != null)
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
            if (withMap && !board)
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
      },
    );
  }
}
