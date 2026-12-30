// Mappa del viaggio (Google): la mappa con i segnaposto e la telecamera
// (parte di trip_map_canvas.dart).

part of 'trip_map_canvas.dart';

extension _GoogleTripMapCanvasStateParts on _GoogleTripMapCanvasState {
  Widget _map(Size size) => GoogleMap(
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
    // Giro 16 (punto 2): the world as tall as the map, lower only when the
    // places need it (Italy and Japan on the phone); behind the world the
    // dark colour of web/index.html, never white.
    // Giro 20 (punto 39): the view stays inside the world (Google keeps
    // it there), so nothing white above or below it.
    cameraTargetBounds: amaterasuDatiTestiEnabled
        ? CameraTargetBounds(
            LatLngBounds(
              southwest: LatLng(
                tripMapWorldSouthWest.$1,
                tripMapWorldSouthWest.$2,
              ),
              northeast: LatLng(
                tripMapWorldNorthEast.$1,
                tripMapWorldNorthEast.$2,
              ),
            ),
          )
        : CameraTargetBounds.unbounded,
    minMaxZoomPreference: MinMaxZoomPreference(
      tripMapMinZoom(
        [for (final p in widget.points) (p.latitude, p.longitude)],
        size.width,
        size.height,
      ),
      null,
    ),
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
