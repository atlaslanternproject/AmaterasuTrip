// Giro 20 (punto 7): Spese sul computer. Cambiando scheda (Condivise /
// Personali) il Dettaglio non resta quello dell'altra scheda; se la spesa
// aperta viene annullata, il Dettaglio si chiude.

import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';

import 'package:amaterasutrip/features/trips/presentation/pages/workspace/expenses/trip_expenses_page.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

import '../budget/support/fake_budget_api.dart';

Map<String, dynamic> _data(
  String title,
  String visibility, {
  String? lifecycle,
}) => {
  'title': title,
  'category': 'lodging',
  'participantUids': ['A'],
  'createdByUid': 'A',
  'visibility': visibility,
  'version': 1,
  'lifecycle': ?lifecycle,
  'createdAt': Timestamp.fromDate(DateTime(2026, 3, 2)),
  'snapshot': {
    'total': eur(30000),
    'status': 'paid',
    'shares': {'A': eur(30000)},
    'advances': {'A': eur(30000)},
  },
};

class _LiveApi extends FakeBudgetApi {
  _LiveApi()
    : super(
        members: const [
          {'uid': 'A', 'name': 'yato'},
        ],
        shared: [FakeDoc('hotel', _data('Hotel Mundial', 'shared'))],
        private: [FakeDoc('gelato', _data('Gelato', 'private'))],
      );

  final live =
      StreamController<QuerySnapshot<Map<String, dynamic>>>.broadcast();

  /// Like Firestore: a new listener gets the latest state first.
  late QuerySnapshot<Map<String, dynamic>> latest = FakeQuery(shared);

  void push(QuerySnapshot<Map<String, dynamic>> q) => live.add(latest = q);

  @override
  Stream<QuerySnapshot<Map<String, dynamic>>> sharedExpenses() async* {
    yield latest;
    yield* live.stream;
  }
}

Future<_LiveApi> _open(WidgetTester tester) async {
  tester.view.physicalSize = const Size(1280, 3000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final api = _LiveApi();
  await tester.pumpWidget(
    MaterialApp(
      locale: const Locale('it'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: TripExpensesPage(tripId: 'trip1', api: api),
    ),
  );
  await tester.pumpAndSettle();
  final row = find.descendant(
    of: find.byKey(const Key('spese-v2-table')),
    matching: find.text('Hotel Mundial'),
  );
  await tester.ensureVisible(row);
  await tester.pumpAndSettle();
  await tester.tap(row);
  await tester.pumpAndSettle();
  expect(find.byKey(const Key('spese-info-hotel')), findsOneWidget);
  return api;
}

void main() {
  // The giro 20 changes are behind the 2.1.0 and preview switches: with
  // them off (check_all) these tests have nothing to check.
  group('giro 20', () {
    testWidgets('Personali: the detail of a shared expense goes away', (
      tester,
    ) async {
      await _open(tester);
      await tester.tap(find.text('Personali').first);
      await tester.pumpAndSettle();
      // An expense of this tab (the first one) or nothing, never the hotel.
      expect(find.byKey(const Key('spese-info-hotel')), findsNothing);
      expect(find.byKey(const Key('spese-info-gelato')), findsOneWidget);
      await tester.tap(find.text('Condivise').first);
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('spese-info-gelato')), findsNothing);
      expect(find.byKey(const Key('spese-info-hotel')), findsOneWidget);
    });

    testWidgets('the open expense is cancelled: the detail closes', (
      tester,
    ) async {
      final api = await _open(tester);
      api.push(
        FakeQuery([
          FakeDoc(
            'hotel',
            _data('Hotel Mundial', 'shared', lifecycle: 'cancelled'),
          ),
        ]),
      );
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('spese-info-hotel')), findsNothing);
    });
  }, skip: !(amaterasu210 && amaterasuPreview));
}
