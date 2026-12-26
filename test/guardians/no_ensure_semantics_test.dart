// Guardiano dei tocchi (giro 17): la semantica non si accende a mano. Con
// ensureSemantics sempre attivo il web spostava i tocchi dopo menu e popup
// (Flutter issue 197428). Se fallisce: togli la chiamata, non aggirarla.

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import 'guardian_scan.dart';

final _call = RegExp(r'ensureSemantics\s*\(|semanticsEnabled\s*=\s*true');

String _code(String source) =>
    source.split('\n').where((l) => !l.trimLeft().startsWith('//')).join('\n');

void main() {
  test('nessuna accensione della semantica in lib/', () {
    final result = guardianCheck(
      (file) => _call.hasMatch(_code(file.source)),
      exceptions: const [],
    );
    expect(result.offenders, isEmpty, reason: 'Togli ensureSemantics.');
  });

  test('nessuna accensione della semantica in web/', () {
    final offenders = <String>[];
    for (final f in Directory('web').listSync(recursive: true)) {
      if (f is! File) continue;
      if (!f.path.endsWith('.html') && !f.path.endsWith('.js')) continue;
      final text = f.readAsStringSync();
      if (text.contains('flt-semantics-placeholder') ||
          text.contains('ensureSemantics')) {
        offenders.add(f.path);
      }
    }
    expect(offenders, isEmpty, reason: 'Niente semantica accesa dal sito.');
  });
}
