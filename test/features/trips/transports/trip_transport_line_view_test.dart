// Test della vista Linea dei Trasporti (blocco D): tratte con lo stesso
// codice in una card, "da → a" dalla prima all'ultima, scali e posti.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/transport/widgets/trip_transport_line_view.dart';
import 'package:amaterasutrip/features/trips/sections/models/trip_section_place.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport_journeys.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport_type.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

TripTransport _t(
  String id,
  String from,
  String to, {
  String? code,
  String leaves = '10:40',
  String lands = '14:45',
}) => TripTransport(
  id: id,
  tripId: 't',
  createdByUid: 'u',
  type: TripTransportType.flight,
  departureDate: DateTime(2027, 4, 12),
  from: TripSectionPlace(name: from),
  to: TripSectionPlace(name: to),
  bookingCode: code,
  departureTime: leaves,
  departureOffset: '+01:00',
  arrivalTime: lands,
  arrivalOffset: '+02:00',
  carrier: 'AY',
  number: '1772',
  seats: '12A 12B',
);

void main() {
  final items = [
    _t('a', 'VCE', 'HEL', code: 'XK7P2Q'),
    // Lancio 2.0.0: the second leg leaves after the first lands (a real
    // connection), so it stays in the same journey with the rule that
    // splits outward and return (amaterasuTripDataV2Enabled).
    _t('b', 'HEL', 'HND', code: 'XK7P2Q', leaves: '16:00', lands: '20:05'),
    _t('c', 'TYO', 'KYO'),
  ];

  test('raggruppa per codice', () {
    final groups = tripTransportLineGroups(items);
    expect(groups.map((g) => g.length), [2, 1]);
  });

  testWidgets('card con scalo, durata e posti', (tester) async {
    TripTransport? opened;
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('it'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: TripTransportLineView(items: items, onOpen: (t) => opened = t),
        ),
      ),
    );
    expect(find.text('VCE → HND'), findsOneWidget);
    expect(find.text('Codice XK7P2Q · 1 scalo a HEL'), findsOneWidget);
    expect(find.text('AY 1772 · 3h 05m'), findsNWidgets(3));
    expect(find.text('12A 12B'), findsNWidgets(3));
    await tester.tap(find.byKey(const Key('transport-line-c')));
    expect(opened?.id, 'c');
  });
}
