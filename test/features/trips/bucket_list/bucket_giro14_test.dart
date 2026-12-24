// Giro 14, punto 22 (e 6): "Nuova idea" della bucket list a passi con il
// componente comune, la parola "idea" in tutti i testi della bucket list
// e il pulsante di ricerca arancione dell'app.

import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

const _dir = 'lib/features/trips/presentation/pages/workspace/bucket_list';

void main() {
  test('la nuova idea usa AmaterasuStepper a tre passi', () {
    final steps = File('$_dir/bucket_new_idea_steps_part.dart')
        .readAsStringSync();
    expect(steps, contains('AmaterasuStepper('));
    expect(steps, contains('bucketStepWhere'));
    final editor = File('$_dir/bucket_activity_editor_part.dart')
        .readAsStringSync();
    expect(editor, contains('_bucketNewIdeaSteps('));
    expect(editor, contains('AmaterasuColors.accentOrange'));
  });

  test('i testi della bucket list dicono "idea", non "attività"', () {
    for (final f in ['lib/l10n/app_it.arb', 'lib/l10n/app_en.arb']) {
      final map = jsonDecode(File(f).readAsStringSync()) as Map;
      for (final e in map.entries) {
        final k = e.key as String;
        if (!k.startsWith('bucket') && !k.startsWith('glossBucket')) continue;
        if (e.value is! String) continue;
        expect(
          RegExp(r'attivit|activit', caseSensitive: false).hasMatch(e.value),
          isFalse,
          reason: '$f $k',
        );
      }
    }
  });
}
