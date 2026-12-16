// Test della card comune del viaggio e dell'errore di "I miei viaggi"
// (sesto giro, blocco E): la riga "date · viaggiatori" va a capo solo tra
// le parti, la fase giusta per ogni gruppo, il codice dietro "Dettagli".

import 'package:amaterasutrip/core/widgets/feedback/amaterasu_error_box.dart';
import 'package:amaterasutrip/features/trips/models/trip.dart';
import 'package:amaterasutrip/features/trips/presentation/widgets/trip_cover_card.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/l10n/app_localizations_it.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Trip _trip(int startIn, {TripStatus status = TripStatus.active}) => Trip(
  id: 't',
  name: 'Giappone 2027',
  destination: 'Giappone',
  startDate: DateTime(2027, 1, 10).add(Duration(days: startIn)),
  endDate: DateTime(2027, 1, 10).add(Duration(days: startIn + 3)),
  currency: 'EUR',
  ownerUid: 'yato',
  memberUids: const ['yato'],
  status: status,
  createdAt: null,
  updatedAt: null,
);

void main() {
  test('the line breaks only between its parts', () {
    final line = tripCoverLine(
      'ven 13 ago',
      'dom 5 set',
      '4 viaggiatori',
      keep: true,
    );
    expect(line, 'ven 13 ago – dom 5 set · 4 viaggiatori');
    expect(
      tripCoverLine('ven 13 ago', 'dom 5 set', '4 viaggiatori', keep: false),
      'ven 13 ago – dom 5 set · 4 viaggiatori',
    );
  });

  test('the phase of each group', () {
    final l = AppLocalizationsIt();
    final today = DateTime(2027, 1, 10);
    expect(tripCoverLabel(l, _trip(5), today), l.homeBeforeDeparture);
    expect(tripCoverLabel(l, _trip(-1), today), l.homeNowTrip);
    expect(tripCoverLabel(l, _trip(-10), today), l.tripsDone);
    expect(
      tripCoverLabel(l, _trip(5, status: TripStatus.closed), today),
      l.tripsArchived,
    );
  });

  testWidgets('the technical code stays behind Dettagli', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        locale: Locale('it'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: Scaffold(
          body: AmaterasuErrorBox(
            message: 'Non riesco a caricare i viaggi. Riprova tra poco.',
            code: 'permission-denied',
            hikari: true,
            codeClosed: true,
          ),
        ),
      ),
    );
    expect(find.text('Dettagli'), findsOneWidget);
    expect(find.textContaining('permission-denied'), findsNothing);
    await tester.tap(find.text('Dettagli'));
    await tester.pumpAndSettle();
    expect(find.textContaining('permission-denied'), findsOneWidget);
  });
}
