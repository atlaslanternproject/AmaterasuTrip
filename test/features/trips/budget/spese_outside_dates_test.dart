// Nono giro, blocco A (G18): il viaggio accorciato al 15-18/12 e la spesa
// del 22/12. La spesa conta lo stesso e in Spese una riga lo dice.

import 'package:amaterasutrip/features/trips/budget/v2/spese_v2_outside_dates.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/fake_budget_api.dart';

void main() {
  final start = DateTime(2026, 12, 15), end = DateTime(2026, 12, 18);

  test('count: only the days before the start or after the end', () {
    expect(
      speseV2OutsideCount(
        [
          DateTime(2026, 12, 15),
          DateTime(2026, 12, 18, 23),
          DateTime(2026, 12, 22),
          null,
        ],
        start,
        end,
      ),
      1,
    );
  });

  testWidgets('one expense outside the dates: one light line', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('it'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: SpeseV2OutsideDates(
            docs: [
              FakeDoc('quick', {'expenseDate': '2026-12-22'}),
              FakeDoc('in', {'expenseDate': '2026-12-16'}),
            ],
            range: Future.value((start, end)),
          ),
        ),
      ),
    );
    await tester.pump();
    expect(
      find.text(
        '1 spesa è fuori dalle date del viaggio: conta lo stesso nei totali.',
      ),
      findsOneWidget,
    );
  });
}
