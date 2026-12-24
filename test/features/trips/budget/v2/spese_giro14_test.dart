// Giro 14, punti 7, 10 e 11: importi con la virgola in Modifica spesa,
// "1 partecipante" al singolare, niente "Tra voi siete in pari" da soli,
// etichetta corta della ricevuta con la spiegazione sotto.

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';

import 'package:amaterasutrip/features/trips/budget/calculations/budget_user_balances.dart';
import 'package:amaterasutrip/features/trips/budget/v2/spese_v2_situation_tiles.dart';
import 'package:amaterasutrip/l10n/app_localizations_en.dart';
import 'package:amaterasutrip/l10n/app_localizations_it.dart';

import '../support/fake_budget_api.dart';

void main() {
  test('1 partecipante, 2 partecipanti', () {
    final it = AppLocalizationsIt();
    expect(it.btListTravelers(1), '1 partecipante');
    expect(it.btListTravelers(2), '2 partecipanti');
    expect(AppLocalizationsEn().btListTravelers(1), '1 traveler');
  });

  test('etichetta della ricevuta corta', () {
    final it = AppLocalizationsIt();
    expect(it.speseReceiptLink.length, lessThan(25));
    for (final f in [
      'lib/features/trips/budget/v2/spese_v2_expense_steps.dart',
      'lib/features/trips/budget/presentation/budget_expense_receipt.dart',
    ]) {
      final s = File(f).readAsStringSync();
      expect(s, contains('l10n.speseReceiptLink'), reason: f);
      expect(s, contains('helperMaxLines'), reason: f);
    }
  });

  test('Modifica spesa scrive gli importi con la virgola', () {
    final s = File(
      'lib/features/trips/budget/presentation/budget_revision_panel_actions.dart',
    ).readAsStringSync();
    expect(s, contains("decimalSeparator: ','"));
  });

  for (final alone in [true, false]) {
    testWidgets(
      'in pari: ${alone ? "da soli niente" : "in gruppo sì"}',
      (tester) async {
        final balances = BudgetUserBalances.compute(
          expenses: const {},
          refunds: const {},
          uid: 'A',
        );
        await tester.pumpWidget(
          budgetTestApp(
            SpeseV2SituationTiles(
              balances: balances,
              onConti: () {},
              alone: alone,
            ),
          ),
        );
        expect(
          find.text('Tra voi siete in pari'),
          alone ? findsNothing : findsWidgets,
        );
        expect(tester.takeException(), isNull);
      },
      skip: !amaterasuPreview,
    );
  }
}
