// Editor a passi della 2.0.0 nei test: se un campo non è nel passo sullo
// schermo, si va avanti con "Avanti" e poi indietro con "Indietro", come
// farebbe una persona, finché compare. Senza passi non cambia niente.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Finder _stepButton(String end) => find.byWidgetPredicate(
  (w) =>
      w.key is ValueKey<String> &&
      (w.key! as ValueKey<String>).value.endsWith(end),
);

/// Stepped editors (2.0.0): when [key] is not in the step on screen, goes
/// forward with Avanti and then back with Indietro, as a person would,
/// until it is. Without steps nothing changes.
Future<void> reachKey(WidgetTester tester, String key) async {
  final target = find.byKey(Key(key));
  for (final end in ['-step-next', '-step-back']) {
    for (var i = 0; i < 8 && target.evaluate().isEmpty; i++) {
      final button = _stepButton(end);
      if (button.evaluate().isEmpty) break;
      final onPressed = switch (button.evaluate().first.widget) {
        final ButtonStyleButton b => b.onPressed,
        final IconButton b => b.onPressed,
        _ => () {},
      };
      if (onPressed == null) break;
      await tester.ensureVisible(button.first);
      await tester.tap(button.first);
      await tester.pumpAndSettle();
    }
  }
}
