// Card in griglia (passo 5c del 15/12/2026): 1 colonna a 400 px, 2 a 800
// e a 1280 (giro 11, F1: mai 3); con l'interruttore spento sempre l'elenco
// di oggi.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_card_grid_sliver.dart';

Future<void> _pump(WidgetTester tester, double width, bool enabled) async {
  tester.view.physicalSize = Size(width, 1200);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  Widget card(int i) => SizedBox(key: Key('card-$i'), height: 100);
  await tester.pumpWidget(
    MaterialApp(
      home: CustomScrollView(
        slivers: [
          AmaterasuCardGridSliver(
            enabled: enabled,
            itemCount: 5,
            itemBuilder: (_, i) => card(i),
            list: SliverList.builder(
              itemCount: 5,
              itemBuilder: (_, i) => card(i),
            ),
          ),
        ],
      ),
    ),
  );
}

double _top(WidgetTester tester, int i) =>
    tester.getTopLeft(find.byKey(Key('card-$i'))).dy;

void main() {
  test('columns from the width', () {
    expect(AmaterasuLayout.cardColumnsMin(400), 1);
    expect(AmaterasuLayout.cardColumnsMin(800), 2);
    expect(AmaterasuLayout.cardColumnsMin(1040), 2);
  });

  testWidgets('400 px: one card per row', (tester) async {
    await _pump(tester, 400, true);
    expect(_top(tester, 1), greaterThan(_top(tester, 0)));
  });

  testWidgets('800 px: two cards per row', (tester) async {
    await _pump(tester, 800, true);
    expect(_top(tester, 1), _top(tester, 0));
    expect(_top(tester, 2), greaterThan(_top(tester, 0)));
  });

  testWidgets('1280 px: two cards per row (never three)', (tester) async {
    await _pump(tester, 1280, true);
    // Ottavo giro, blocco E (R3): cards at least 360 px wide, so in the
    // 1050 px of the page two fit per row.
    expect(_top(tester, 1), _top(tester, 0));
    expect(_top(tester, 2), greaterThan(_top(tester, 0)));
  });

  testWidgets('switch off: one card per row at 1280 px', (tester) async {
    await _pump(tester, 1280, false);
    expect(_top(tester, 1), greaterThan(_top(tester, 0)));
  });
}
