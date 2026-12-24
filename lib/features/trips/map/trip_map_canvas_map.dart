// Mappa del viaggio (Google): la mappa con i segnaposto e la telecamera
// (parte di trip_map_canvas.dart).

part of 'trip_map_canvas.dart';

extension _GoogleTripMapCanvasStateParts on _GoogleTripMapCanvasState {
  Widget _map() => GoogleMap(
    initialCameraPosition: CameraPosition(
      target: widget.points.isEmpty
          ? _fallback ?? const LatLng(0, 0)
          : _at(widget.points.first),
      zoom: widget.points.isEmpty && _fallback != null ? 11 : _zoom,
    ),
    style: amaterasuCleanMapStyle,
    markers: _markers,
    polylines: {
      for (final (n, route) in widget.routes.indexed)
        Polyline(
          polylineId: PolylineId('day-$n'),
          points: [for (final i in route) _at(i)],
          color: AmaterasuColors.accentGold,
          width: 3,
          patterns: [PatternItem.dash(16), PatternItem.gap(10)],
        ),
    },
    mapToolbarEnabled: false,
    // Decimo giro, punto 2: on the phone our buttons, up on the right.
    zoomControlsEnabled: !tripMapOwnZoom(MediaQuery.sizeOf(context).width),
    myLocationButtonEnabled: false,
    // Giro 14 (punto 23): no white camera control of Google at the bottom
    // right, under the orange "+".
    webCameraControlEnabled: false,
    // Giro 14 (punto 23): below zoom 2 Google shows white beyond the top of
    // the world (e.g. a trip from Europe to Japan); never that far out.
    minMaxZoomPreference: const MinMaxZoomPreference(2, null),
    // Same gestures as the destination map: two fingers move, zoom and
    // rotate (also tilt).
    gestureRecognizers: {
      Factory<AmaterasuTwoFingerMapGestureRecognizer>(
        AmaterasuTwoFingerMapGestureRecognizer.new,
      ),
    },
    rotateGesturesEnabled: true,
    scrollGesturesEnabled: true,
    zoomGesturesEnabled: true,
    tiltGesturesEnabled: true,
    compassEnabled: true,
    onMapCreated: (c) {
      _controller = c;
      _fit();
      _rebuild();
    },
    onCameraMove: (p) {
      _zoom = p.zoom;
      _camera = p;
    },
    onCameraIdle: _rebuild,
  );
}
