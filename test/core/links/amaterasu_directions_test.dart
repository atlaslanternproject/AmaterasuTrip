// Test di "Indicazioni" (tavola TripDurante): il percorso si apre in Google
// Maps con la destinazione cercata per nome.

import 'package:amaterasutrip/core/links/amaterasu_web_link.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('directions open Google Maps with the destination', () {
    final uri = AmaterasuWebLink.directionsTo('Senso-ji');
    expect(uri.host, 'www.google.com');
    expect(uri.path, '/maps/dir/');
    expect(uri.queryParameters, {'api': '1', 'destination': 'Senso-ji'});
  });
}
