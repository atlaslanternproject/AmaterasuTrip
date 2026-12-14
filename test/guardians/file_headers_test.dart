// Guardiano delle intestazioni: ogni file Dart scritto da noi in lib/
// inizia con 2-4 righe di commento in italiano che dicono cosa fa (i file
// generati sono esclusi).
// Se fallisce: aggiungi in cima al file una riga "// ..." che lo descrive.

import 'package:flutter_test/flutter_test.dart';

import 'guardian_scan.dart';

void main() {
  test('ogni file di lib/ ha l\'intestazione', () {
    // Eccezioni: file che oggi non rispettano la regola. Ognuno è
    // "da sistemare"; quando lo sistemi toglilo da qui (il test lo segnala).
    const exceptions = <String>[];
    final result = guardianCheck(
      (f) => !f.source.trimLeft().startsWith('//'),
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
