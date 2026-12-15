// Test automatici di "I miei viaggi" come la tavola Viaggi.
// Casi: i tre gruppi, il riepilogo, Elenco con "tra N giorni", il filtro
// che mostra un solo gruppo.

import 'package:amaterasutrip/features/trips/models/trip.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/trips_v2/trips_v2_groups.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/trips_v2/trips_v2_view.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

final _now = DateTime.now();
final _today = DateTime(_now.year, _now.month, _now.day);

Trip _trip(String id, int startIn, int days, {bool closed = false}) => Trip(
  id: id,
  name: id,
  destination: 'Kyoto',
  startDate: _today.add(Duration(days: startIn)),
  endDate: _today.add(Duration(days: startIn + days)),
  currency: 'EUR',
  ownerUid: 'yato',
  memberUids: const ['yato', 'kenji'],
  status: closed ? TripStatus.closed : TripStatus.active,
  createdAt: null,
  updatedAt: null,
);

final _trips = [
  _trip('Giappone', 10, 14),
  _trip('Lisbona', -30, 5),
  _trip('Parigi', -400, 3, closed: true),
];

void main() {
  test('groups: ongoing and upcoming, finished, archive', () {
    final groups = tripsV2Groups(_trips, _today);
    expect(groups[TripsV2Group.now]!.single.id, 'Giappone');
    expect(groups[TripsV2Group.done]!.single.id, 'Lisbona');
    expect(groups[TripsV2Group.archive]!.single.id, 'Parigi');
    expect(tripsV2DaysTo(_trips.first, _today), 10);
  });

  testWidgets('list view, summary and filter', (tester) async {
    tester.view.physicalSize = const Size(390, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('it'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: TripsV2View(trips: _trips)),
      ),
    );
    expect(find.text('3 viaggi · 1 in programma'), findsOneWidget);
    expect(find.text('In corso e prossimi'), findsOneWidget);
    expect(find.text('Archivio'), findsOneWidget);

    await tester.tap(find.byKey(const Key('trips-view-list')));
    await tester.pumpAndSettle();
    expect(find.text('tra 10 giorni'), findsOneWidget);
    expect(find.text('Archiviato'), findsOneWidget);

    await tester.tap(find.byKey(const Key('trips-filters')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('trips-filter-archive')));
    await tester.pumpAndSettle();
    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('trips-row-Parigi')), findsOneWidget);
    expect(find.byKey(const Key('trips-row-Giappone')), findsNothing);
  });
}
