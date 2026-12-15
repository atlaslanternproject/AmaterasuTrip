// Test automatici della Home come la tavola Main.
// Casi: saluto per ora del giorno, card "Prossimo viaggio" con i giorni,
// "Gli altri viaggi" con i conclusi.

import 'package:amaterasutrip/features/home/presentation/widgets/home_v2_view.dart';
import 'package:amaterasutrip/features/trips/models/trip.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

final _now = DateTime(2027, 1, 10, 15);

Trip _trip(String id, int startIn) => Trip(
  id: id,
  name: id,
  destination: 'Kyoto',
  startDate: DateTime(2027, 1, 10).add(Duration(days: startIn)),
  endDate: DateTime(2027, 1, 10).add(Duration(days: startIn + 3)),
  currency: 'EUR',
  ownerUid: 'yato',
  memberUids: const ['yato'],
  status: TripStatus.active,
  createdAt: null,
  updatedAt: null,
);

void main() {
  testWidgets('greeting, next trip with days, other trips', (tester) async {
    tester.view.physicalSize = const Size(390, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('it'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: Builder(
            builder: (context) => ListView(
              children: homeV2Children(
                context,
                username: 'Yato',
                trips: [_trip('Giappone', 218), _trip('Verona', -30)],
                now: _now,
              ),
            ),
          ),
        ),
      ),
    );
    expect(find.text('Buon pomeriggio'), findsOneWidget);
    expect(find.text('Ciao, Yato'), findsOneWidget);
    expect(find.byKey(const Key('home-next-trip')), findsOneWidget);
    expect(find.text('218'), findsOneWidget);
    expect(find.text('giorni alla partenza'), findsOneWidget);
    expect(find.byKey(const Key('trips-row-Verona')), findsOneWidget);
  });
}
