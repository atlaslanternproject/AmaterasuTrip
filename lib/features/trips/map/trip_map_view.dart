// Vista mappa comune a Mappa e Itinerario: la mappa (o quella finta dei
// test), il numero dei luoghi mostrati (e di quelli senza posizione, che
// si toccano per vederne l'elenco) e il riquadro del luogo toccato (più
// voci nello stesso luogo: frecce "1/3"). Linee tratteggiate per giorno.

import 'package:flutter/material.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/features/trips/itinerary/models/trip_itinerary_logic.dart';
import 'package:amaterasutrip/features/trips/itinerary/models/trip_itinerary_ref.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_map_canvas.dart';
import 'trip_map_legend.dart';
import 'trip_map_missing.dart';
import 'trip_map_panel.dart';
import 'trip_map_point.dart';
import 'trip_map_with_panel.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';
import 'package:amaterasutrip/core/widgets/mascot/amaterasu_hikari_note.dart';
import 'trip_map_empty.dart';
import 'trip_map_fallback_center.dart';

int _minutes(String? t) => t == null || t.length < 5
    ? 24 * 60
    : int.parse(t.substring(0, 2)) * 60 + int.parse(t.substring(3, 5));

/// One route per day (two or more points). Itinerary pins (numbered) keep
/// the itinerary order; the others go by time, ties in the given order.
List<List<TripMapPoint>> tripMapRoutes(List<TripMapPoint> points) {
  final byDay = <DateTime, List<(int, TripMapPoint)>>{};
  for (final (k, p) in points.indexed) {
    if (p.day == null) continue;
    byDay.putIfAbsent(TripItineraryLogic.dateOnly(p.day!), () => []).add((
      k,
      p,
    ));
  }
  int key((int, TripMapPoint) e) => e.$2.number ?? _minutes(e.$2.time);
  return [
    for (final d in byDay.keys.toList()..sort())
      if (byDay[d]!.length > 1)
        [
          for (final e
              in byDay[d]!..sort((a, b) {
                final c = key(a).compareTo(key(b));
                return c != 0 ? c : a.$1.compareTo(b.$1);
              }))
            e.$2,
        ],
  ];
}

class TripMapView extends ConsumerStatefulWidget {
  const TripMapView({
    super.key,
    required this.tripId,
    required this.points,
    required this.routes,
    this.dimmed = const {},
    this.withoutPosition = const [],
    this.infoPanel = false,
  });

  final String tripId;
  final List<TripMapPoint> points;
  final List<List<TripMapPoint>> routes;

  /// Points shown faded (not on the chosen day).
  final Set<String> dimmed;

  /// Elements with no position (not on the map: listed on a tap).
  final List<TripItineraryRef> withoutPosition;

  /// Giro 2: on the computer the place goes in the info panel.
  final bool infoPanel;

  @override
  ConsumerState<TripMapView> createState() => _TripMapViewState();
}

/// Points at the same place as [p] (within about ten metres), [p] first.
List<TripMapPoint> tripMapSamePlace(List<TripMapPoint> all, TripMapPoint p) => [
  p,
  for (final o in all)
    if (o.id != p.id &&
        (o.latitude - p.latitude).abs() < 1e-4 &&
        (o.longitude - p.longitude).abs() < 1e-4)
      o,
];

class _TripMapViewState extends ConsumerState<TripMapView> {
  List<TripMapPoint> _group = const [];
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final canvas = ref.watch(tripMapCanvasProvider);
    final selected = _group.isEmpty ? null : _group[_index];
    final missing = widget.withoutPosition;
    final panel = tripMapUsesPanel(context, widget.infoPanel);
    // Ottavo giro, blocco J (G16): no places, no black map.
    if ((amaterasuDuranteDopoEnabled || amaterasuPannelliMappaEnabled) &&
        widget.points.isEmpty &&
        missing.isEmpty) {
      // Nono giro, blocco C: Hikari in the middle, the map of the place.
      if (amaterasuPannelliMappaEnabled) {
        return TripMapEmpty(tripId: widget.tripId);
      }
      return Center(
        key: const Key('map-empty'),
        child: Padding(
          padding: const EdgeInsets.all(AmaterasuSpacing.lg),
          child: AmaterasuHikariNote(text: l10n.mapEmptyHikariJ),
        ),
      );
    }
    // Giro 16 (punto 1): nothing to show (places without position, or
    // filters): the map of the destination; without it Hikari, never 0,0.
    final center = widget.points.isEmpty
        ? tripMapDestination(ref, widget.tripId)
        : null;
    if (amaterasuPannelliMappaEnabled &&
        widget.points.isEmpty &&
        center == null) {
      return TripMapEmpty(tripId: widget.tripId);
    }
    final drawn = canvas(
      widget.points,
      widget.routes,
      (p) => setState(() {
        _group = tripMapSamePlace(widget.points, p);
        _index = 0;
      }),
      widget.dimmed,
    );
    final map = Stack(
      children: [
        Positioned.fill(
          child: center == null
              ? drawn
              : TripMapFallbackCenter(
                  latitude: center.latitude,
                  longitude: center.longitude,
                  child: drawn,
                ),
        ),
        Positioned(
          top: 8,
          left: 12,
          right: 64,
          child: Row(
            children: [
              Flexible(
                child: Material(
                  color: AmaterasuColors.surfaceCard,
                  borderRadius: BorderRadius.circular(AmaterasuRadius.sm2),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(AmaterasuRadius.sm2),
                    onTap: missing.isEmpty
                        ? null
                        : () => showTripMapMissing(
                            context,
                            tripId: widget.tripId,
                            missing: missing,
                          ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AmaterasuSpacing.legacy10,
                        vertical: AmaterasuSpacing.xs,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Flexible(
                            child: Text(
                              [
                                l10n.mapPlaces(widget.points.length),
                                if (missing.isNotEmpty)
                                  l10n.mapWithoutPosition(missing.length),
                              ].join(' · '),
                              key: const Key('map-count'),
                              style: const TextStyle(
                                color: AmaterasuColors.textPrimary,
                                fontSize: AmaterasuTextSize.label,
                              ),
                            ),
                          ),
                          if (missing.isNotEmpty)
                            const Icon(
                              Icons.chevron_right_rounded,
                              size: 16,
                              color: AmaterasuColors.textMuted,
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: AmaterasuSpacing.legacy6),
              IconButton.filledTonal(
                key: const Key('map-legend'),
                tooltip: l10n.mapLegend,
                visualDensity: VisualDensity.compact,
                onPressed: widget.points.isEmpty
                    ? null
                    : () => showTripMapLegend(
                        context,
                        widget.points,
                        withRoutes: widget.routes.isNotEmpty,
                      ),
                // Blocco C: niente cerchio (i), la legenda ha la sua icona.
                icon: Icon(
                  amaterasuInfoSheetEnabled
                      ? Icons.format_list_bulleted_rounded
                      : Icons.info_outline_rounded,
                  size: 18,
                ),
              ),
            ],
          ),
        ),
        if (selected != null && !panel)
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: AmaterasuLayout.popupMaxWidth,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (_group.length > 1)
                      Material(
                        key: const Key('map-same-place'),
                        color: AmaterasuColors.surfaceCard,
                        borderRadius: BorderRadius.circular(
                          AmaterasuRadius.sm2,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              tooltip: MaterialLocalizations.of(
                                context,
                              ).previousPageTooltip,
                              key: const Key('map-prev'),
                              icon: const Icon(Icons.chevron_left_rounded),
                              onPressed: _index == 0
                                  ? null
                                  : () => setState(() => _index--),
                            ),
                            Text('${_index + 1}/${_group.length}'),
                            IconButton(
                              tooltip: MaterialLocalizations.of(
                                context,
                              ).nextPageTooltip,
                              key: const Key('map-next'),
                              icon: const Icon(Icons.chevron_right_rounded),
                              onPressed: _index == _group.length - 1
                                  ? null
                                  : () => setState(() => _index++),
                            ),
                          ],
                        ),
                      ),
                    TripMapPanel(
                      tripId: widget.tripId,
                      point: selected,
                      onClose: () => setState(() => _group = const []),
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
    if (!panel) return map;
    return TripMapWithPanel(
      tripId: widget.tripId,
      points: widget.points,
      selected: selected,
      map: map,
    );
  }
}
