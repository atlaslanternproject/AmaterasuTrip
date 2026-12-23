// Ordine di lettura delle card nei test: prima quella più in alto; sulla
// stessa riga (card affiancate della 2.0.0) quella più a sinistra.

import 'package:flutter_test/flutter_test.dart';

/// The texts appear in this reading order on screen.
void expectReadingOrder(WidgetTester tester, List<String> texts) {
  final at = [for (final t in texts) tester.getTopLeft(find.text(t))];
  for (var i = 1; i < at.length; i++) {
    final (a, b) = (at[i - 1], at[i]);
    expect(
      a.dy < b.dy || (a.dy == b.dy && a.dx < b.dx),
      isTrue,
      reason: '"${texts[i - 1]}" should come before "${texts[i]}"',
    );
  }
}
