// Guardiano delle Spese v2 (passo 5b): in lib/features/trips/budget/v2
// nessun colore, testo scritto a mano, popup o pulsante fuori dai
// componenti comuni, e nessuno spazio in numeri. Se fallisce: usa i token
// del tema, lib/l10n, lib/core/widgets/dialogs e AmaterasuButton.

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Spese v2 solo con componenti comuni e token', () {
    final rules = <String, RegExp>{
      'colore': RegExp(r'Color\(0x|(?<!Amaterasu)Colors\.'),
      'testo a mano': RegExp(r"""Text\(\s*['"][A-Za-z]"""),
      'popup': RegExp(r'showDialog[<(]|AlertDialog\(|SnackBar\(|showModalBottomSheet'),
      'pulsante': RegExp(
        r'\b(ElevatedButton|FilledButton|TextButton|OutlinedButton)\(',
      ),
      'spazio in numeri': RegExp(
        r'(height|width|spacing|runSpacing): \d|EdgeInsets\.\w+\(\d',
      ),
    };
    final offenders = <String>[];
    final dir = Directory('lib/features/trips/budget/v2');
    for (final file in dir.listSync(recursive: true).whereType<File>()) {
      if (!file.path.endsWith('.dart')) continue;
      final lines = file.readAsLinesSync();
      for (var i = 0; i < lines.length; i++) {
        for (final rule in rules.entries) {
          if (rule.value.hasMatch(lines[i])) {
            offenders.add('${file.path}:${i + 1} ${rule.key}');
          }
        }
      }
    }
    expect(offenders, isEmpty);
  });
}
