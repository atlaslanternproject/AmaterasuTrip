// Editor a passi della 2.0.0 nei test: se un campo non è nel passo sullo
// schermo, si va avanti con "Avanti" e poi indietro con "Indietro", come
// farebbe una persona, finché compare. Nella modifica a tendina apre la
// sezione chiusa che lo contiene. Senza passi né tendine non cambia niente.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/core/widgets/inputs/amaterasu_fold_section.dart';

Finder _stepButton(String end) => find.byWidgetPredicate(
  (w) =>
      w.key is ValueKey<String> &&
      (w.key! as ValueKey<String>).value.endsWith(end),
);

/// Stepped editors (2.0.0): when [key] is not in the step on screen, goes
/// forward with Avanti and then back with Indietro, as a person would,
/// until it is. Then opens the closed section that holds it, if any.
/// Without steps or sections nothing changes.
Future<void> reachKey(WidgetTester tester, String key) async {
  final target = find.byKey(Key(key));
  for (final end in ['-step-next', '-step-back']) {
    for (var i = 0; i < 8 && target.evaluate().isEmpty; i++) {
      await _openFold(tester, target);
      if (target.evaluate().isNotEmpty) return;
      final button = _stepButton(end);
      if (button.evaluate().isEmpty) break;
      final onPressed = switch (button.evaluate().first.widget) {
        final ButtonStyleButton b => b.onPressed,
        final IconButton b => b.onPressed,
        _ => () {},
      };
      if (onPressed == null) break;
      // On the first step "Indietro" is "Annulla": it would close the
      // editor.
      final cancel = find.descendant(
        of: button.first,
        matching: find.text('Annulla'),
      );
      if (cancel.evaluate().isNotEmpty) break;
      await tester.ensureVisible(button.first);
      await tester.tap(button.first);
      await tester.pumpAndSettle();
    }
  }
  await _openFold(tester, target);
}

/// Edit with folded sections (2.0.0): the blocks start closed. Opens them
/// one by one, as a person would, and keeps open the one with [target];
/// the others go back as they were.
Future<void> _openFold(WidgetTester tester, Finder target) async {
  final folds = find.byType(AmaterasuFoldSection);
  final count = folds.evaluate().length;
  for (var i = 0; i < count && target.evaluate().isEmpty; i++) {
    final header = find
        .descendant(of: folds.at(i), matching: find.byType(InkWell))
        .first;
    await tester.ensureVisible(header);
    await tester.tap(header);
    await tester.pumpAndSettle();
    if (target.evaluate().isNotEmpty) return;
    await tester.tap(header);
    await tester.pumpAndSettle();
  }
}
