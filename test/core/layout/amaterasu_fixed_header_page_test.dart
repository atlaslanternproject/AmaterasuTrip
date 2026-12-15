// Cornice delle pagine (passo 5b del 15/12/2026): intestazione e contenuto
// hanno la stessa larghezza massima e il margine del formato.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/core/widgets/layout/amaterasu_fixed_header_page.dart';

void main() {
  for (final (width, inset) in [(400.0, 16.0), (800.0, 24.0), (1280.0, 32.0)]) {
    testWidgets('${width.toInt()} px: aligned header and content', (
      tester,
    ) async {
      tester.view.physicalSize = Size(width, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      late double read;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AmaterasuFixedHeaderPage(
              maxWidth: 700,
              header: const SizedBox(key: Key('h'), height: 40),
              body: Builder(
                builder: (context) {
                  read = AmaterasuPageInset.of(context);
                  return const SizedBox(key: Key('b'), height: 40);
                },
              ),
            ),
          ),
        ),
      );
      final h = tester.getRect(find.byKey(const Key('h')));
      final b = tester.getRect(find.byKey(const Key('b')));
      expect(h.left, b.left);
      expect(h.width, b.width);
      expect(h.width, lessThanOrEqualTo(700));
      expect(read, inset);
    });
  }
}
