// Giro 20, gruppo E (seconda parte, punti 66-74): i punti minori del
// collaudo dal vivo che si controllano senza aprire tutta la pagina.

import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/itinerary/presentation/trip_itinerary_tabs.dart';
import 'package:amaterasutrip/features/trips/itinerary/presentation/trip_itinerary_view.dart';

void main() {
  group(
    'giro 20 E (66-74)',
    () {
      test('66 S55: no Mappa view where the map has its own column', () {
        expect(tripItineraryTabsFor(360), contains(TripItineraryView.map));
        expect(tripItineraryTabsFor(390), contains(TripItineraryView.map));
        expect(tripItineraryTabsFor(1280), contains(TripItineraryView.map));
        expect(
          tripItineraryTabsFor(1500),
          isNot(contains(TripItineraryView.map)),
        );
      });
    },
    skip: !(amaterasu210 && amaterasuPreview && amaterasuPuntiMinoriEnabled),
  );
}
