// Giro 16 (punto 2): zoom minimo della mappa del viaggio. Di solito il
// mondo resta alto almeno quanto la mappa (niente fascia sopra o sotto);
// dal giro 20 (punto 39) non scende mai sotto: la vista resta dentro il
// mondo e dietro c'è lo sfondo scuro (web/index.html).

import 'dart:math' as math;

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';

/// The world the view stays in (giro 20, punto 39), as (lat, lng).
/// 2.1.9: symmetric. With -180 to the west Google Maps JS moves the centre
/// to longitude 180 (Lisbon black sea, Japan out of view); never 180 to
/// the east either, LatLng turns it into -180.
const tripMapWorldSouthWest = (-85.0, -179.99);
const tripMapWorldNorthEast = (85.0, 179.99);

/// Margin around the points when the map frames them (as in _fit).
const double tripMapFitPadding = 60;

/// Google world: 256 px wide at zoom 0.
const double _world = 256;

double _log2(double x) => math.log(x) / math.ln2;

/// Height of a latitude in the Google world, 0 (north) to 1 (south).
double _y(double lat) {
  final s = math.sin(lat * math.pi / 180).clamp(-0.9999, 0.9999);
  return 0.5 - math.log((1 + s) / (1 - s)) / (4 * math.pi);
}

/// Zoom at which the world is as tall as a map [height] px high.
double tripMapFillZoom(double height) => math.max(0, _log2(height / _world));

/// Largest whole zoom (the Google map uses whole zooms) at which every
/// point, as (latitude, longitude), fits with [tripMapFitPadding] around.
double tripMapFitZoom(
  List<(double, double)> points,
  double width,
  double height,
) {
  if (points.length < 2) return 21;
  final lats = points.map((p) => p.$1), lngs = points.map((p) => p.$2);
  final dx = (lngs.reduce(math.max) - lngs.reduce(math.min)) / 360;
  final dy = _y(lats.reduce(math.min)) - _y(lats.reduce(math.max));
  final w = math.max(1.0, width - 2 * tripMapFitPadding);
  final h = math.max(1.0, height - 2 * tripMapFitPadding);
  final zx = dx <= 0 ? 21.0 : _log2(w / (dx * _world));
  final zy = dy <= 0 ? 21.0 : _log2(h / (dy * _world));
  return math.min(zx, zy).floorToDouble().clamp(0, 21).toDouble();
}

/// The smallest zoom allowed: the world as tall as the map (at most 2, the
/// limit of giro 14), lower only when the points need it.
double tripMapMinZoom(
  List<(double, double)> points,
  double width,
  double height,
) => amaterasuDatiTestiEnabled
    // Giro 20 (punto 39): never lower than the world as tall as the map:
    // on the phone a lower zoom showed a white strip above the world.
    ? tripMapFillZoom(height)
    : math.min(
        math.min(2.0, tripMapFillZoom(height)),
        tripMapFitZoom(points, width, height),
      );
