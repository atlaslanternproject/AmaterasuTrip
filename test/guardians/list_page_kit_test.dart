// Guardiano del kit di pagina (quinto giro, blocco E): ogni sezione di
// "Altro" con un elenco passa dalla pagina a elenco comune (TripSectionScaffold
// o AmaterasuListPage). Se fallisce: usa il kit invece di una pagina a mano.
// Dal settimo giro anche Bucket, Spese, Alloggi, Itinerario e Mappa.

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

const _more = 'lib/features/trips/presentation/pages/workspace/more';

/// Sections that keep their own page (none since the settimo giro).
const _exceptions = <String>[];

/// Settimo giro, blocco B: the other list pages, each with the common "+"
/// at the bottom on the phone and the common Filtri on the left.
const _pages = {
  'lib/features/trips/presentation/pages/workspace/bucket_list': (true, true),
  'lib/features/trips/presentation/pages/workspace/expenses': (true, true),
  'lib/features/trips/presentation/pages/workspace/more/hotels': (true, true),
  'lib/features/trips/itinerary/presentation': (true, false),
  'lib/features/trips/map': (false, true),
};

String _sources(String dir) => [
  for (final f in Directory(dir).listSync(recursive: true).whereType<File>())
    if (f.path.endsWith('.dart')) f.readAsStringSync(),
].join('\n');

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

  test('"+" e Filtri comuni anche fuori da Altro', () {
    final add = RegExp(r'amaterasuFloatingAdd\(|TripSectionScaffold[<(]');
    final filters = RegExp(r'AmaterasuFilterBar\(|TripSectionToolbar\(');
    final missing = <String>[];
    _pages.forEach((dir, needs) {
      final source = _sources(dir);
      if (needs.$1 && !add.hasMatch(source)) missing.add('$dir: +');
      if (needs.$2 && !filters.hasMatch(source)) missing.add('$dir: Filtri');
    });
    expect(missing, isEmpty, reason: 'Usa il "+" e i Filtri comuni.');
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
