// Test degli scali dei trasporti (1.75.0): salvataggio e lettura dentro
// "extras" (fino a 3, "~" sostituito, scalo senza nome rifiutato), riga
// "Scali" sulla card, editor a tendina che aggiunge e salva uno scalo,
// (il pin di ogni scalo è nel test della Mappa).

import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/transport/trip_transport_page.dart';
import 'package:amaterasutrip/features/trips/sections/models/trip_booking_status.dart';
import 'package:amaterasutrip/features/trips/sections/models/trip_section_place.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport_codec.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport_extras.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport_stop.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport_type.dart';
import 'package:amaterasutrip/features/trips/transports/providers/trip_transports_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../sections/support/fake_section_store.dart';

const doha = TripTransportStop(
  place: TripSectionPlace(name: 'Doha', latitude: 25.27, longitude: 51.6),
  arrivalTime: '14:05',
  departureTime: '16:30',
);

TripTransport flight({List<TripTransportStop> stops = const []}) =>
    TripTransport(
      id: 'f1',
      tripId: 't1',
      createdByUid: 'anna',
      type: TripTransportType.flight,
      status: TripBookingStatus.booked,
      departureDate: DateTime(2027, 4, 9),
      from: const TripSectionPlace(
        name: 'Venezia',
        latitude: 45.5,
        longitude: 12.35,
      ),
      to: const TripSectionPlace(
        name: 'Narita',
        latitude: 35.77,
        longitude: 140.39,
      ),
      extras: TripTransportExtras(stops: stops),
    );

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('stops are saved in extras, read back and checked', () {
    const codec = TripTransportCodec();
    final item = flight(
      stops: [
        doha.copyWithName('Doha~Hamad'),
        const TripTransportStop(place: TripSectionPlace(name: 'Bangkok')),
      ],
    );
    final map = codec.toMap(item);
    final stops = (map['extras'] as Map)['stops'] as List;
    expect(stops.first['placeName'], 'Doha-Hamad');
    expect(stops.first['arrivalTime'], '14:05');
    final back = codec.fromMap('f1', map).extras.stops;
    expect(back.map((s) => s.name), ['Doha-Hamad', 'Bangkok']);
    expect(back.first.place.latitude, 25.27);
    expect(codec.problems(flight(stops: [doha, doha, doha])), isEmpty);
    expect(
      codec.problems(flight(stops: [doha, doha, doha, doha])).single.field,
      'stops',
    );
    expect(
      codec.problems(flight(stops: [const TripTransportStop()])).single.field,
      'stops',
    );
  });

  testWidgets('card line and editor that adds a stop', (tester) async {
    bigWindow(tester);
    final store = FakeSectionStore<TripTransport>(
      items: [
        flight(stops: [doha]),
      ],
    );
    await tester.pumpWidget(
      sectionsTestApp(
        TripTransportPage(tripId: 't1', today: DateTime(2027, 4, 1)),
        overrides: [tripTransportsStoreProvider.overrideWithValue(store)],
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Scali: Doha 14:05–16:30'), findsOneWidget);
    await tapKey(tester, 'transport-add');
    // The Scali block: folded before, in a step of its own in 2.0.0
    // (tapKey goes there and opens it).
    await tapKey(tester, 'transport-stop-add');
    await reachKey(tester, 'transport-stop-0-name');
    await tester.enterText(
      find.byKey(const Key('transport-stop-0-name')),
      'Bangkok',
    );
    await tapKey(tester, 'transport-stop-add');
    // An empty stop is not saved.
    await tapKey(tester, 'transport-save');
    expect(store.created.single.extras.stops.single.name, 'Bangkok');
  });
}

extension on TripTransportStop {
  TripTransportStop copyWithName(String name) => TripTransportStop(
    place: TripSectionPlace(
      name: name,
      latitude: place.latitude,
      longitude: place.longitude,
    ),
    arrivalTime: arrivalTime,
    departureTime: departureTime,
  );
}
