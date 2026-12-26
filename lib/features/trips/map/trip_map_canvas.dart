// Mappa Google di Mappa e Itinerario (google_maps_flutter già nel progetto,
// stessa chiave, stile scuro pulito): pin raggruppati a griglia secondo lo
// zoom, tocco su un gruppo = più vicino, tocco su un pin = zoom sul pin e
// riquadro; linea
// tratteggiata tra le voci di ogni giorno, solo estetica.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import 'package:amaterasutrip/core/maps/amaterasu_map_style.dart';
import 'package:amaterasutrip/core/maps/amaterasu_two_finger_gesture.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_map_markers.dart';
import 'trip_map_point.dart';
import 'package:amaterasutrip/core/maps/amaterasu_map_problem.dart';
import 'trip_map_fallback_center.dart';
import 'trip_map_zoom.dart';
import 'trip_map_zoom_buttons.dart';

part 'trip_map_canvas_map.dart';

typedef TripMapCanvasBuilder =
    Widget Function(
      List<TripMapPoint> points,
      List<List<TripMapPoint>> routes,
      ValueChanged<TripMapPoint> onSelect,
      Set<String> dimmed,
    );

/// The real Google map; tests replace it (maps do not draw in tests).
final tripMapCanvasProvider = Provider<TripMapCanvasBuilder>(
  (ref) =>
      (points, routes, onSelect, dimmed) => GoogleTripMapCanvas(
        points: points,
        routes: routes,
        onSelect: onSelect,
        dimmed: dimmed,
      ),
);

class GoogleTripMapCanvas extends StatefulWidget {
  const GoogleTripMapCanvas({
    super.key,
    required this.points,
    required this.routes,
    required this.onSelect,
    this.dimmed = const {},
  });

  final List<TripMapPoint> points;
  final List<List<TripMapPoint>> routes;
  final ValueChanged<TripMapPoint> onSelect;

  /// Points shown faded (outside the chosen day).
  final Set<String> dimmed;

  @override
  State<GoogleTripMapCanvas> createState() => _GoogleTripMapCanvasState();
}

class _GoogleTripMapCanvasState extends State<GoogleTripMapCanvas> {
  GoogleMapController? _controller;
  double _zoom = 12;
  CameraPosition _camera = const CameraPosition(target: LatLng(0, 0));
  Set<Marker> _markers = {};

  LatLng _at(TripMapPoint p) => LatLng(p.latitude, p.longitude);

  /// Nono giro, blocco C (G16): the trip destination for an empty map.
  LatLng? get _fallback {
    final c = TripMapFallbackCenter.of(context);
    return c == null ? null : LatLng(c.latitude, c.longitude);
  }

  @override
  void didUpdateWidget(GoogleTripMapCanvas old) {
    super.didUpdateWidget(old);
    _rebuild();
    // New filter or day: frame the visible pins again.
    final before = old.points.map((i) => i.id).join(',');
    if (before != widget.points.map((i) => i.id).join(',')) _fit();
  }

  Future<void> _rebuild() async {
    final markers = <Marker>{};
    for (final c in tripMapClusters(widget.points, _zoom)) {
      final first = c.points.first;
      markers.add(
        Marker(
          markerId: MarkerId(c.points.map((i) => i.id).join('+')),
          position: c.single ? _at(first) : LatLng(c.latitude, c.longitude),
          // Itinerary pins show their number in the order of the day.
          icon: c.single
              ? (first.number == null
                    ? await TripMapMarkers.icon(first.icon)
                    : await TripMapMarkers.count(first.number!))
              : await TripMapMarkers.count(c.points.length),
          alpha: c.points.every((p) => widget.dimmed.contains(p.id)) ? 0.4 : 1,
          onTap: () => c.single || _zoom >= 18
              ? _select(first)
              : _controller?.animateCamera(
                  CameraUpdate.newLatLngZoom(
                    LatLng(c.latitude, c.longitude),
                    c.zoomIn(_zoom),
                  ),
                ),
        ),
      );
    }
    if (mounted) setState(() => _markers = markers);
  }

  /// Frames every visible pin with some margin (one pin: close up).
  void _fit() {
    final c = _controller;
    if (c == null) return;
    // Giro 16 (punto 1): filters leave nothing: back to the destination.
    if (widget.points.isEmpty) {
      final at = _fallback;
      if (at != null) c.animateCamera(CameraUpdate.newLatLngZoom(at, 11));
      return;
    }
    final lats = widget.points.map((p) => p.latitude);
    final lngs = widget.points.map((p) => p.longitude);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.points.length == 1) {
        c.animateCamera(
          CameraUpdate.newLatLngZoom(_at(widget.points.first), 15),
        );
        return;
      }
      c.animateCamera(
        CameraUpdate.newLatLngBounds(
          LatLngBounds(
            southwest: LatLng(lats.reduce(math.min), lngs.reduce(math.min)),
            northeast: LatLng(lats.reduce(math.max), lngs.reduce(math.max)),
          ),
          tripMapFitPadding,
        ),
      );
    });
  }

  /// One pin touched: zoom on it, then its panel.
  void _select(TripMapPoint p) {
    _controller?.animateCamera(
      CameraUpdate.newLatLngZoom(_at(p), math.max(_zoom, 16)),
    );
    widget.onSelect(p);
  }

  /// Back to north, same place and zoom.
  void _north() => _controller?.animateCamera(
    CameraUpdate.newCameraPosition(
      CameraPosition(target: _camera.target, zoom: _camera.zoom),
    ),
  );

  @override
  Widget build(BuildContext context) => Stack(
    children: [
      Positioned.fill(
        child: LayoutBuilder(builder: (context, box) => _map(box.biggest)),
      ),
      Positioned(
        right: 8,
        top: 8,
        child: IconButton.filledTonal(
          key: const Key('map-north'),
          tooltip: AppLocalizations.of(context)!.mapNorth,
          onPressed: _north,
          icon: const Icon(
            (amaterasuRoundedIconsEnabled
                ? Icons.explore_rounded
                : Icons.explore_outlined),
          ),
        ),
      ),
      if (tripMapOwnZoom(MediaQuery.sizeOf(context).width))
        Positioned(
          right: 8,
          top: 64,
          child: TripMapZoomButtons(
            onZoomIn: () => _controller?.animateCamera(CameraUpdate.zoomIn()),
            onZoomOut: () => _controller?.animateCamera(CameraUpdate.zoomOut()),
          ),
        ),
      // Common error box over the grey map (quinto giro, blocco H).
      const Positioned.fill(child: AmaterasuMapProblem()),
    ],
  );
}
