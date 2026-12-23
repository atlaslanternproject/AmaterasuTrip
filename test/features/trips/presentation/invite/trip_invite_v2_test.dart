// Test automatici dell'invito come la tavola Invito.
// Casi: nome e testi della tavola, "Unisciti al viaggio" chiama il flusso
// di oggi.

import 'package:amaterasutrip/features/trips/data/repositories/trip_invite_repository.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/invite/trip_invite_v2.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('shows the trip and joins', (tester) async {
    tester.view.physicalSize = const Size(390, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    var joined = 0;
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('it'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: TripInviteV2Content(
            invite: ValidatedTripInvite(
              tripId: 't1',
              name: 'Giappone 2027',
              destination: 'Giappone',
              startDate: DateTime(2027, 4, 12),
              endDate: DateTime(2027, 4, 26),
            ),
            onContinue: () => joined++,
          ),
        ),
      ),
    );
    expect(find.text('Sei stato invitato'), findsOneWidget);
    expect(find.text('Giappone 2027'), findsOneWidget);
    expect(
      find.text('Gli altri vedranno solo il tuo username.'),
      findsOneWidget,
    );
    await tester.tap(find.byKey(const Key('trip-invite-join')));
    expect(joined, 1);
  });
}
