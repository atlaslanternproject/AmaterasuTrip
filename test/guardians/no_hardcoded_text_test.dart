// Guardiano dei testi: nessun testo a schermo scritto nel codice
// (Text('...'), title:, label:, tooltip:, hintText: ...); i testi stanno in
// lib/l10n/app_it.arb e app_en.arb. Unica eccezione: il nome dell'app.
// Se fallisce: sposta il testo nei file di traduzione e usa AppLocalizations.

import 'package:flutter_test/flutter_test.dart';

import 'guardian_scan.dart';

final _literal = RegExp(
  r'''(Text\(|text:|hintText:|labelText:|label:|tooltip:|title:|subtitle:|content:)\s*(const\s+)?(Text\()?['"][^'"$]*[A-Za-zÀ-ú]{2,}''',
);

void main() {
  test('nessun testo a schermo scritto a mano', () {
    // Eccezioni: file che oggi non rispettano la regola. Ognuno è
    // "da sistemare"; quando lo sistemi toglilo da qui (il test lo segnala).
    const exceptions = <String>[];
    final result = guardianCheck(
      (f) => f.lines.any(
        (line) => _literal.hasMatch(line) && !line.contains("'Amaterasu Trip'"),
      ),
      exceptions: exceptions,
    );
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
