// Giro 16 (punto 4): "Modifica spesa" con un solo viaggiatore dice "La
// modifica riguarda solo te" e non mostra più la frase sull'approvazione di
// ogni viaggiatore; con due persone la frase resta.

import 'package:amaterasutrip/features/trips/budget/presentation/budget_api.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_revision_panel.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class _NoDocs implements QuerySnapshot<Map<String, dynamic>> {
  @override
  List<QueryDocumentSnapshot<Map<String, dynamic>>> get docs => const [];

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Api implements BudgetApi {
  @override
  String get currentUid => 'yato';

  @override
  String get tripId => 't1';

  @override
  Future<Map<String, String>> get travelerNameMap async =>
      {'yato': 'yato', 'kenji': 'kenji'};

  @override
  Future<bool> isTripOwner() async => true;

  @override
  Stream<QuerySnapshot<Map<String, dynamic>>> proposals(String id) =>
      Stream.value(_NoDocs());

  @override
  Stream<QuerySnapshot<Map<String, dynamic>>> reimbursements(String id) =>
      Stream.value(_NoDocs());

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

Map<String, dynamic> _expense(List<String> people) => {
  'createdByUid': 'yato',
  'lifecycle': 'active',
  'snapshot': {
    'status': 'paid',
    'total': {'currency': 'EUR', 'minorUnits': 3000},
    'shares': {
      for (final p in people)
        p: {'currency': 'EUR', 'minorUnits': 3000 ~/ people.length},
    },
    'advances': {
      people.first: {'currency': 'EUR', 'minorUnits': 3000},
    },
  },
};

Future<void> _open(WidgetTester tester, List<String> people, double w) async {
  tester.view.physicalSize = Size(w, 1400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ProviderScope(
      // Nobody signed in: the receipt part (Giro 12) stays hidden.
      overrides: [tripAccessProvider.overrideWith((ref, id) => null)],
      child: MaterialApp(
        locale: const Locale('it'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: SingleChildScrollView(
            child: BudgetRevisionPanel(
              api: _Api(),
              expenseId: 'e1',
              expense: _expense(people),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  await tester.tap(find.text('Modifica spesa'));
  await tester.pumpAndSettle();
}

void main() {
  for (final w in [360.0, 390.0, 1280.0]) {
    testWidgets('one traveller: no sentence about everyone approving ($w)', (
      tester,
    ) async {
      await _open(tester, ['yato'], w);
      expect(find.textContaining('riguarda solo te'), findsOneWidget);
      expect(find.textContaining('Ogni viaggiatore interessato'), findsNothing);
    });
  }

  testWidgets('two travellers: the sentence stays', (tester) async {
    await _open(tester, ['yato', 'kenji'], 390);
    expect(find.textContaining('Ogni viaggiatore interessato'), findsOneWidget);
  });
}
