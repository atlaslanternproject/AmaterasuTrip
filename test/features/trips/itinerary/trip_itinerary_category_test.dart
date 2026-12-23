// Ottavo giro, blocco G (G11): una voce dell'Itinerario collegata a un
// trasporto legge anche il suo tipo (es. "flight"), per mostrare l'aereo e
// non il treno. Il tipo non si salva: si legge come lo stato.

import 'package:amaterasutrip/features/trips/itinerary/models/trip_itinerary_item.dart';
import 'package:amaterasutrip/features/trips/itinerary/models/trip_itinerary_ref.dart';
import 'package:amaterasutrip/features/trips/tools/search/trip_search_sources.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('a linked transport passes its type to the item', () {
    final ref = TripItineraryRef(
      section: TripSearchSection.transports,
      refId: 't1',
      title: 'Volo',
      category: 'flight',
      legs: const [
        TripItineraryLeg(
          part: TripItineraryPart.departure,
          placeName: 'Aeroporto di Venezia',
        ),
      ],
    );
    final item = TripItineraryItem(
      day: DateTime(2027, 8, 18),
      kind: TripItineraryKind.ref,
      title: 'Partenza',
      section: TripSearchSection.transports,
      refId: 't1',
      part: TripItineraryPart.departure,
    );
    final live = ref.applyTo(item);
    expect(live.category, 'flight');
    expect(live.title, 'Aeroporto di Venezia');
    expect(ref.at(null).category, 'flight');
  });
}
