// Giro 20 (gruppo E, punti 56-74): i punti minori di VERIFICA-168.
// Margini uguali, date senza a capo, barre senza parole tagliate, niente
// frecce o Aggiorna nelle pagine della barra e i doppioni nelle sezioni.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/core/widgets/layout/amaterasu_page_frame.dart';

Future<void> _size(WidgetTester tester, double width) async {
  tester.view.physicalSize = Size(width, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

Widget _framed(AmaterasuPageKind kind) => MaterialApp(
  home: Scaffold(
    body: AmaterasuPageFrame(
      kind: kind,
      enabled: true,
      child: const SizedBox(
        width: double.infinity,
        child: Text('Titolo', key: Key('title')),
      ),
    ),
  ),
);

void main() {
  group('56 margini', () {
    for (final width in [1280.0, 1600.0, 1920.0]) {
      testWidgets('list and wide pages share the left edge at $width', (
        tester,
      ) async {
        await _size(tester, width);
        await tester.pumpWidget(_framed(AmaterasuPageKind.list));
        final list = tester.getTopLeft(find.byKey(const Key('title'))).dx;
        await tester.pumpWidget(_framed(AmaterasuPageKind.wide));
        final wide = tester.getTopLeft(find.byKey(const Key('title'))).dx;
        expect(list, wide);
      });
    }
  });
}
