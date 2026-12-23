// Guardiano delle misure di pagina: niente soglie (es. width >= 600) né
// larghezze massime (maxWidth: 820) scritte a mano fuori da lib/core/theme;
// si usa AmaterasuLayout. Se fallisce: usa una misura di AmaterasuLayout o
// aggiungine una lì con il commento "(N today)".

import 'package:flutter_test/flutter_test.dart';

import 'guardian_scan.dart';

void main() {
  test('misure di pagina solo da AmaterasuLayout', () {
    // Eccezioni: file che oggi non rispettano la regola (spese escluse dalla
    // migrazione). Quando li sistemi toglili da qui (il test lo segnala).
    const exceptions = <String>[
      'lib/features/trips/budget/presentation/budget_charts.dart', // spese: escluse dalla migrazione
      'lib/features/trips/budget/presentation/budget_expense_details_dialog.dart', // spese: escluse dalla migrazione
      'lib/features/trips/budget/presentation/budget_expenses_toolbar.dart', // spese: escluse dalla migrazione
      'lib/features/trips/budget/presentation/budget_user_settlement_summary.dart', // spese: escluse dalla migrazione
      'lib/features/trips/presentation/pages/workspace/expenses/trip_expenses_page_phone.dart', // spese: escluse dalla migrazione (corpo spostato qui nel settimo giro)
    ];
    final pattern = RegExp(
      r'maxWidth:\s*\d|(maxWidth|[wW]idth)\s*[<>]=?\s*\d{3}',
    );
    final result = guardianCheck(
      (file) => pattern.hasMatch(file.source),
      exceptions: exceptions,
      allowedPrefixes: const [
        'lib/core/theme/',
      ],
    );
    expect(
      result.offenders,
      isEmpty,
      reason: 'Usa AmaterasuLayout invece dei numeri.',
    );
    expect(
      result.cleanExceptions,
      isEmpty,
      reason: 'Questi file ora rispettano la regola: toglili dalle eccezioni.',
    );
  });
}
