// Guardiano del kit di pagina (quinto giro, blocco E): ogni sezione di
// "Altro" con un elenco passa dalla pagina a elenco comune (TripSectionScaffold
// o AmaterasuListPage). Se fallisce: usa il kit invece di una pagina a mano.

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

const _more = 'lib/features/trips/presentation/pages/workspace/more';

/// Sections that keep their own page: approved modules (after your ok).
const _exceptions = ['hotels'];

void main() {
  test('le sezioni a elenco usano il kit comune', () {
    final kit = RegExp(r'TripSectionScaffold[<(]|AmaterasuListPage[<(]');
    final missing = <String>[];
    for (final dir in Directory(_more).listSync().whereType<Directory>()) {
      final name = dir.path.replaceAll('\\', '/').split('/').last;
      if (_exceptions.contains(name)) continue;
      final uses = dir
          .listSync(recursive: true)
          .whereType<File>()
          .where((f) => f.path.endsWith('.dart'))
          .any((f) => kit.hasMatch(f.readAsStringSync()));
      if (!uses) missing.add(name);
    }
    expect(missing, isEmpty, reason: 'Sezioni senza kit: vedi in cima.');
  });

  test('nessuna pagina monta a mano la cornice con intestazione fissa', () {
    final offenders = [
      for (final f in Directory(
        'lib',
      ).listSync(recursive: true).whereType<File>())
        if (f.path.endsWith('.dart') &&
            !f.path.replaceAll('\\', '/').startsWith('lib/core/') &&
            f.readAsStringSync().contains('AmaterasuFixedHeaderPage('))
          f.path,
    ];
    expect(offenders, isEmpty);
  });
}
