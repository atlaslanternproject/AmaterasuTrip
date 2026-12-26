// Giro 14, punto 23: sulla mappa del viaggio e su quella della destinazione
// niente controllo bianco di Google in basso a destra (sotto il "+"), e la
// mappa del viaggio non si allontana tanto da mostrare il bianco in alto.

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('niente comando della telecamera di Google', () {
    for (final f in [
      'lib/features/trips/map/trip_map_canvas_map.dart',
      'lib/features/trips/presentation/pages/create_trip/destination/widgets/destination_world_map.dart',
    ]) {
      expect(
        File(f).readAsStringSync(),
        contains('webCameraControlEnabled: false'),
        reason: f,
      );
    }
  });

  // Giro 16 (punto 2): lo zoom minimo non è più fisso a 2; al massimo 2,
  // più basso solo se i luoghi lo chiedono (giro16_map_test).
  test('zoom minimo calcolato sulla mappa del viaggio', () {
    expect(
      File('lib/features/trips/map/trip_map_canvas_map.dart').readAsStringSync(),
      contains('tripMapMinZoom('),
    );
  });
}
