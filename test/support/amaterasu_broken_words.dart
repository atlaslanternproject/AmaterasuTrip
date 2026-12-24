// Giro 14 (punto 18): trova i testi a schermo in cui una parola è spezzata
// a metà da un a capo (es. "Organizzat-ore"), per i test a 360 e 390 px.
// Un a capo va bene solo dopo uno spazio, un trattino o una barra.

import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';

/// The texts on screen with a word broken in the middle.
List<String> amaterasuBrokenWords(WidgetTester tester) {
  final found = <String>[];
  for (final p in tester.allRenderObjects.whereType<RenderParagraph>()) {
    if (!p.hasSize || p.size.width <= 0) continue;
    final text = p.text.toPlainText();
    final painter = TextPainter(
      text: p.text,
      textDirection: p.textDirection,
      maxLines: p.maxLines,
      textScaler: p.textScaler,
    )..layout(maxWidth: p.size.width);
    var offset = 0;
    while (offset < text.length) {
      final line = painter.getLineBoundary(TextPosition(offset: offset));
      final end = line.end;
      if (end <= offset || end >= text.length) break;
      final before = text[end - 1];
      final after = text[end];
      final ok = RegExp(r'[\s\-/·–—]').hasMatch(before) ||
          RegExp(r'\s').hasMatch(after);
      if (!ok) found.add(text);
      offset = end;
    }
    painter.dispose();
  }
  return found;
}
