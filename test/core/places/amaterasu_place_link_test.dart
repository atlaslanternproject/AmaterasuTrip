// Test di "Incolla un link" (blocco D): dal link si ricava solo il nome da
// cercare; i link brevi e quelli senza nome danno null.

import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/core/places/amaterasu_place_link.dart';

void main() {
  test('Google Maps: nome dal percorso /place/', () {
    expect(
      amaterasuPlaceQueryFromLink(
        'https://www.google.com/maps/place/Fuunji/@35.68,139.69,17z',
      ),
      'Fuunji',
    );
    expect(
      amaterasuPlaceQueryFromLink(
        'https://www.google.com/maps/place/Kikunoi+Honten/data=x',
      ),
      'Kikunoi Honten',
    );
  });

  test('Google Maps: nome dal parametro q', () {
    expect(
      amaterasuPlaceQueryFromLink(
        'https://maps.google.com/?q=Ichiran%20Shibuya',
      ),
      'Ichiran Shibuya',
    );
  });

  test('sito del locale: nome del dominio', () {
    expect(
      amaterasuPlaceQueryFromLink('https://www.fuunji.com/menu'),
      'fuunji',
    );
  });

  test('link brevi, coordinate e testo non valido: null', () {
    expect(
      amaterasuPlaceQueryFromLink('https://maps.app.goo.gl/abc123'),
      isNull,
    );
    expect(
      amaterasuPlaceQueryFromLink('https://maps.google.com/?q=35.6,139.7'),
      isNull,
    );
    expect(amaterasuPlaceQueryFromLink('ciao'), isNull);
  });
}
