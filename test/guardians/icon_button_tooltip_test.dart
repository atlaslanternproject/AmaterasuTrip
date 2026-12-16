// Guardiano dei pulsanti a icona: ogni IconButton ha un tooltip (lo legge
// anche lo screen reader).
// Se fallisce: aggiungi tooltip: con un testo da lib/l10n.

import 'package:flutter_test/flutter_test.dart';

import 'guardian_scan.dart';

/// True when an IconButton(...) of [file] has no tooltip among its own
/// (first-level) arguments.
bool _missingTooltip(GuardianFile file) {
  final src = file.source;
  final call = RegExp(
    r'(?<![A-Za-z_])IconButton(\.(filled|filledTonal|outlined))?\(',
  );
  for (final match in call.allMatches(src)) {
    var depth = 0;
    final top = StringBuffer();
    for (var i = match.end - 1; i < src.length; i++) {
      final c = src[i];
      if ('([{'.contains(c)) depth++;
      if (')]}'.contains(c)) depth--;
      if (depth == 0) break;
      if (depth == 1) top.write(c);
    }
    if (!RegExp(r'tooltip\s*:').hasMatch(top.toString())) return true;
  }
  return false;
}

void main() {
  test('ogni IconButton ha un tooltip', () {
    // Eccezioni: file che oggi non rispettano la regola. Ognuno è
    // "da sistemare"; quando lo sistemi toglilo da qui (il test lo segnala).
    const exceptions = <String>[
      'lib/features/trips/budget/presentation/budget_expense_details_dialog.dart', // da sistemare (modulo approvato: dopo il tuo ok)
      'lib/features/trips/presentation/pages/workspace/expenses/trip_expenses_page_bar.dart', // da sistemare (modulo approvato: dopo il tuo ok)
    ];
    final result = guardianCheck(_missingTooltip, exceptions: exceptions);
    expect(
      result.offenders,
      isEmpty,
      reason: 'File nuovi che violano la regola: vedi il commento in cima.',
    );
    expect(
      result.cleanExceptions,
      isEmpty,
      reason: 'Questi file ora rispettano la regola: toglili dalle eccezioni.',
    );
  });
}
