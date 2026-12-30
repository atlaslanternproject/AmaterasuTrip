// Mappa dell'Itinerario per giorno (tavola ItinMappa, blocco E): chip
// "Tutti / Giorno 1 / Giorno 2…" sopra la mappa e, scelto un giorno, il
// riepilogo "Giorno N · zone · N tappe · km" con le sole sue tappe.

import 'package:flutter/material.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_horizontal_strip.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/features/trips/map/trip_map_point.dart';
import 'package:amaterasutrip/features/trips/sections/editor/trip_section_chips.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import '../models/trip_itinerary_item.dart';
import '../models/trip_itinerary_logic.dart';
import 'trip_itinerary_day_map_box.dart';
import 'trip_itinerary_line.dart';
import 'trip_itinerary_timeline.dart';
import 'trip_day_pills.dart';

/// Kilometres along the pins of one day, in their order.
double tripItineraryRouteKm(List<TripMapPoint> points) {
  var km = 0.0;
  for (var i = 1; i < points.length; i++) {
    km +=
        TripItineraryLogic.distanceKm(points[i - 1].place, points[i].place) ??
        0;
  }
  return km;
}

/// The pins of one day.
List<TripMapPoint> tripItineraryPointsOfDay(
  List<TripMapPoint> points,
  DateTime day,
) => [
  for (final p in points)
    if (p.day != null && TripItineraryLogic.dateOnly(p.day!) == day) p,
];

class TripItineraryDayMap extends StatefulWidget {
  const TripItineraryDayMap({
    super.key,
    required this.tripId,
    required this.points,
    this.allPoints,
    required this.all,
    required this.days,
    required this.units,
  });

  final String tripId;
  final List<TripMapPoint> points;

  /// 2.1.9: one pin per stay for "Tutti" (null: [points]).
  final List<TripMapPoint>? allPoints;
  final List<TripItineraryItem> all;
  final List<DateTime> days;
  final String units;

  @override
  State<TripItineraryDayMap> createState() => _TripItineraryDayMapState();
}

class _TripItineraryDayMapState extends State<TripItineraryDayMap> {
  /// -1: every day.
  late int _day = widget.days.indexOf(
    TripItineraryLogic.dateOnly(DateTime.now()),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final day = _day < 0 || _day >= widget.days.length
        ? null
        : widget.days[_day];
    final points = day == null
        ? widget.allPoints ?? widget.points
        : tripItineraryPointsOfDay(widget.points, day);
    final choices = TripSectionChoices<int>(
      keyPrefix: 'itinerary-map-day',
      values: [-1, for (var i = 0; i < widget.days.length; i++) i],
      codeOf: (i) => '$i',
      labelOf: (i) => i < 0 ? l10n.itineraryMapAll : '${i + 1}',
      selected: day == null ? -1 : _day,
      onChanged: (i) => setState(() => _day = i ?? -1),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // P22: with the switch, the common strip with arrows (the days
        // cut at the edge show that there is more).
        // Ottavo giro, blocco K2: the common pills with the dates.
        if (amaterasuGiorniDataEnabled)
          TripDayPills(
            keyPrefix: 'itinerary-map-day',
            days: widget.days,
            selected: day,
            allLabel: l10n.itineraryMapAll,
            onSelected: (d) =>
                setState(() => _day = d == null ? -1 : widget.days.indexOf(d)),
          )
        else if (amaterasuPiccoliEnabled)
          AmaterasuHorizontalStrip(
            keyPrefix: 'itinerary-map-day',
            height: 48,
            previousLabel: l10n.stripPrevious,
            nextLabel: l10n.stripNext,
            children: [choices],
          )
        else
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(
              horizontal: AmaterasuSpacing.md,
              vertical: AmaterasuSpacing.xs,
            ),
            child: choices,
          ),
        if (day != null)
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AmaterasuSpacing.md,
              vertical: AmaterasuSpacing.xs,
            ),
            child: Text(
              [
                tripItineraryDayTitle(context, widget.days, day),
                ...tripItineraryDayZones(widget.all, day),
                if (amaterasuGiorniDataEnabled &&
                    tripItineraryRouteKm(points) == 0)
                  l10n.itineraryMapDayCountK2(points.length)
                else
                  l10n.itineraryMapDaySummary(
                    points.length,
                    amaterasuGiorniDataEnabled
                        ? TripItineraryLogic.distanceLabelIn(
                            tripItineraryRouteKm(points),
                            widget.units,
                            Localizations.localeOf(context).toLanguageTag(),
                          )
                        : TripItineraryLogic.distanceLabel(
                            tripItineraryRouteKm(points),
                            widget.units,
                          ),
                  ),
              ].join(' · '),
              key: const Key('itinerary-map-day-summary'),
              style: const TextStyle(color: AmaterasuColors.textSecondary),
            ),
          ),
        Expanded(
          child: TripItineraryDayMapBox(
            tripId: widget.tripId,
            points: points,
            tripHasPoints: widget.points.isNotEmpty,
          ),
        ),
      ],
    );
  }
}
