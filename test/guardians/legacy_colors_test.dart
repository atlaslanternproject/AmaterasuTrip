// Guardiano dei colori "legacy" (correzioni del 16/12, blocco D): col tema
// nuovo i fondi e i bordi scuri vanno a un fondo o bordo vicino, mai al
// rosso principale o al rosso degli errori (card rosse piene in Account,
// Viaggiatori e Bucket list nell'anteprima 1.146.0).

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('fondi legacy mai rossi', () {
    final surfaces = File(
      'lib/core/theme/amaterasu_legacy_surfaces.dart',
    ).readAsStringSync();
    expect(surfaces, isNot(contains('AmaterasuColors.primary')));
    expect(surfaces, isNot(contains('AmaterasuColors.error')));
  });

  test('grigi legacy mai rossi', () {
    final tones = File(
      'lib/core/theme/amaterasu_legacy_tones.dart',
    ).readAsStringSync();
    expect(tones, isNot(contains('AmaterasuColors.error')));
  });
}
