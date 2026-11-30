// Test della mappa pulita (1.80.0): stile valido senza luoghi e trasporti di
// Google (non toccabili), voci nello stesso luogo raccolte per le frecce
// del riquadro.

import 'dart:convert';

import 'package:amaterasutrip/core/maps/amaterasu_map_style.dart';
import 'package:amaterasutrip/features/trips/itinerary/models/trip_itinerary_item.dart';
import 'package:amaterasutrip/features/trips/map/trip_map_point.dart';
import 'package:amaterasutrip/features/trips/map/trip_map_view.dart';
import 'package:flutter_test/flutter_test.dart';

TripMapPoint pin(String id, double lat, double lng) => TripMapPoint(
  id: id,
  title: id,
  place: TripItineraryPlace(name: id, latitude: lat, longitude: lng),
);

void main() {
  test('clean style: valid, Google places and transit hidden', () {
    final rules = (jsonDecode(amaterasuCleanMapStyle) as List).cast<Map>();
    final dark = jsonDecode(amaterasuDarkMapStyle) as List;
    expect(rules.length, greaterThan(dark.length));
    for (final f in ['poi', 'transit']) {
      expect(
        rules.any(
          (r) =>
              r['featureType'] == f &&
              r['elementType'] == null &&
              (r['stylers'] as List).first['visibility'] == 'off',
        ),
        isTrue,
        reason: f,
      );
    }
  });

  test('points at the same place, the touched one first', () {
    final a = pin('a', 35.0, 135.0);
    final b = pin('b', 35.00001, 135.00002);
    final c = pin('c', 35.01, 135.0);
    expect(tripMapSamePlace([a, b, c], b).map((p) => p.id), ['b', 'a']);
    expect(tripMapSamePlace([a, b, c], c).map((p) => p.id), ['c']);
  });
}
