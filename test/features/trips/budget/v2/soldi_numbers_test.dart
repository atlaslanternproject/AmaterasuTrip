// Test dei numeri delle Spese (quinto giro, blocco A): tre viaggi finti
// (in pari, creditore, debitore); le voci di ogni cifra sommano la cifra,
// "Ho pagato" e "Pagato ai fornitori" sono numeri diversi quando devono,
// la media al giorno usa i giorni del viaggio, il popup mostra le voci.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/features/trips/budget/presentation/budget_category_totals.dart';
import 'package:amaterasutrip/features/trips/budget/v2/soldi_explain.dart';
import 'package:amaterasutrip/features/trips/budget/v2/spese_v2_daily_average.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

import '../support/fake_budget_api.dart' show FakeDoc;
import '../../../../support/soldi_v2.dart';

FakeDoc paid(String id, String payer, Map<String, int> shares) {
  final total = shares.values.fold(0, (a, b) => a + b);
  Map<String, dynamic> eur(int v) => {'currency': 'EUR', 'minorUnits': v};
  return FakeDoc(id, {
    'title': id,
    'category': 'food',
    'snapshot': {
      'total': eur(total),
      'shares': {for (final s in shares.entries) s.key: eur(s.value)},
      'advances': {payer: eur(total)},
    },
  });
}

void main() {
  final trips = {
    'in pari': [
      paid('cena', 'anna', {'anna': 3000, 'bea': 3000}),
      paid('museo', 'bea', {'anna': 3000, 'bea': 3000}),
    ],
    'creditore': [
      paid('hotel', 'anna', {'anna': 3000, 'bea': 3000, 'carlo': 3000}),
    ],
    'debitore': [
      paid('treno', 'bea', {'anna': 4000, 'bea': 4000}),
    ],
  };
  for (final MapEntry(key: name, value: docs) in trips.entries) {
    test('i numeri tornano: $name', () {
      final r = BudgetCategoryTotals.compute(docs, 'EUR', const {}, 'anna');
      int sum(int Function(BudgetTotalsLine) of) =>
          r.lines.fold(0, (a, l) => a + of(l));
      expect(r.lines, hasLength(docs.length));
      expect(sum((l) => l.total), r.total);
      expect(sum((l) => l.myShare), r.myShare);
      expect(sum((l) => l.myAdvance), r.myAdvances);
      expect(sum((l) => l.advances), r.paid);
      // Everything paid to the suppliers is split among the people.
      expect(r.perPerson.values.fold(0, (a, b) => a + b), r.paid);
      expect(r.myAdvances, lessThanOrEqualTo(r.paid));
    });
  }

  test('"Ho pagato" e "Pagato ai fornitori" sono numeri diversi', () {
    final r = BudgetCategoryTotals.compute(
      trips['in pari']!,
      'EUR',
      const {},
      'anna',
    );
    expect(r.myAdvances, 6000);
    expect(r.paid, 12000);
  });

  testWidgets('media sui giorni del viaggio, non dal primo acquisto', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('it'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: Scaffold(
          body: SpeseV2DailyAverage(
            daily: {DateTime(2027, 4, 12): 10000},
            total: 10000,
            myShare: 5000,
            currency: 'EUR',
            personal: false,
            tripDays: 10,
          ),
        ),
      ),
    );
    // Old rule (1 day) with the flags off; with the 2.0.0 interface the
    // average is over the 10 days of the trip (amaterasuSoldiEnabled).
    expect(
      find.textContaining(
        amaterasuSoldiEnabled ? 'su 10 giorni di viaggio' : 'su 1 giorno',
      ),
      findsOneWidget,
    );
  });

  testWidgets('il popup mostra le voci e il totale', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('it'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: const Scaffold(
          body: SoldiExplain(
            label: 'Ho pagato',
            items: [('cena', 6000), ('', 1500)],
            total: 7500,
            currency: 'EUR',
          ),
        ),
      ),
    );
    expect(find.text('Come si arriva a questo numero'), findsOneWidget);
    expect(find.text('cena'), findsOneWidget);
    expect(find.text('Spesa senza titolo'), findsOneWidget);
    expect(find.textContaining(soldi('75,00', '75$nb€')), findsOneWidget);
  });
}
