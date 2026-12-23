// Giro 11, A2 (2.0.1): sul telefono le Note scorrono sempre. Senza note
// scritte a mano le note automatiche (taxi) stavano nell'intestazione fissa
// e l'ultimo indirizzo non si raggiungeva. Prova a 390x700 con il testo al
// 130%, con e senza note, con i font veri.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/notes/models/trip_note.dart';
import 'package:amaterasutrip/features/trips/notes/providers/trip_notes_provider.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/notes/trip_notes_page.dart';
import 'package:amaterasutrip/features/trips/stays/models/trip_stay.dart';
import 'package:amaterasutrip/features/trips/stays/providers/trip_stays_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../screenshots/screenshot_kit.dart';
import '../sections/support/fake_section_store.dart';

final _stays = [
  for (var i = 1; i <= 20; i++)
    TripStay(
      id: 's$i',
      tripId: 't1',
      name: 'Hotel $i',
      checkInDate: DateTime(2027, 4, i),
      checkOutDate: DateTime(2027, 4, i + 1),
      createdByUid: 'anna',
      address: 'Via molto lunga numero $i, quartiere centrale, Kyoto',
    ),
];

Future<void> _open(WidgetTester tester, List<TripNote> notes) async {
  tester.view.physicalSize = const Size(390, 700);
  tester.view.devicePixelRatio = 1;
  tester.platformDispatcher.textScaleFactorTestValue = 1.3;
  addTearDown(tester.view.reset);
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
  final store = FakeSectionStore<TripNote>(items: notes);
  await tester.pumpWidget(
    sectionsTestApp(
      const TripNotesPage(tripId: 't1'),
      overrides: [
        tripNotesStoreProvider.overrideWithValue(store),
        tripStaysProvider('t1').overrideWith((ref) => Stream.value(_stays)),
      ],
    ),
  );
  for (var i = 0; i < 10; i++) {
    await tester.pump(const Duration(milliseconds: 200));
  }
}

Future<void> _reachLast(WidgetTester tester) async {
  final last = find.textContaining('numero 20', findRichText: true);
  expect(last, findsOneWidget);
  for (var i = 0; i < 30; i++) {
    if (tester.getRect(last).bottom <= 700) break;
    await tester.drag(
      find
          .byWidgetPredicate(
            (w) => w is Scrollable && w.axisDirection == AxisDirection.down,
          )
          .first,
      const Offset(0, -200),
      warnIfMissed: false,
    );
    await tester.pump(const Duration(milliseconds: 100));
  }
  expect(tester.getRect(last).bottom, lessThanOrEqualTo(700));
}

void main() {
  setUpAll(screenshotFonts);
  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets(
    'no note of mine: the automatic notes scroll to the last address',
    (tester) async {
      await _open(tester, const []);
      await _reachLast(tester);
    },
    skip: !amaterasuDatiScorrimentoEnabled || !amaterasuToApproveEnabled,
  );

  testWidgets(
    'with notes: the automatic notes scroll with the list',
    (tester) async {
      await _open(tester, const [
        TripNote(id: 'n1', tripId: 't1', createdByUid: 'anna', title: 'Uno'),
      ]);
      await _reachLast(tester);
    },
    skip: !amaterasuDatiScorrimentoEnabled || !amaterasuToApproveEnabled,
  );
}
