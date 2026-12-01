// Test della striscia orizzontale comune (1.91.0): frecce spente agli
// estremi, frecce che spostano di qualche elemento, trascinamento con il
// mouse, rotella del mouse, elemento scelto in vista all'apertura.

import 'package:amaterasutrip/core/widgets/layout/amaterasu_horizontal_strip.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Future<ScrollPosition> open(WidgetTester tester, {int? selected}) async {
  tester.view.physicalSize = const Size(400, 800);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: AmaterasuHorizontalStrip(
          keyPrefix: 'days',
          height: 48,
          selected: selected,
          children: [
            for (var i = 0; i < 30; i++)
              SizedBox(width: 80, child: Text('d$i', key: Key('d$i'))),
          ],
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return tester
      .state<ScrollableState>(
        find.descendant(
          of: find.byKey(const Key('days-strip')),
          matching: find.byType(Scrollable),
        ),
      )
      .position;
}

bool enabled(WidgetTester tester, String key) =>
    tester.widget<IconButton>(find.byKey(Key(key))).onPressed != null;

void main() {
  testWidgets('arrows: off at the start, move a few days', (tester) async {
    final pos = await open(tester);
    expect(enabled(tester, 'days-strip-prev'), isFalse);
    expect(enabled(tester, 'days-strip-next'), isTrue);
    await tester.tap(find.byKey(const Key('days-strip-next')));
    await tester.pumpAndSettle();
    expect(pos.pixels, greaterThan(100));
    expect(enabled(tester, 'days-strip-prev'), isTrue);
    pos.jumpTo(pos.maxScrollExtent);
    await tester.pumpAndSettle();
    expect(enabled(tester, 'days-strip-next'), isFalse);
  });

  testWidgets('mouse drag and wheel scroll the strip', (tester) async {
    final pos = await open(tester);
    final gesture = await tester.startGesture(
      tester.getCenter(find.byKey(const Key('days-strip'))),
      kind: PointerDeviceKind.mouse,
    );
    await gesture.moveBy(const Offset(-150, 0));
    await gesture.up();
    await tester.pumpAndSettle();
    expect(pos.pixels, greaterThan(100));
    final before = pos.pixels;
    final mouse = TestPointer(1, PointerDeviceKind.mouse);
    await tester.sendEventToBinding(
      mouse.hover(tester.getCenter(find.byKey(const Key('days-strip')))),
    );
    await tester.sendEventToBinding(mouse.scroll(const Offset(0, 120)));
    await tester.pumpAndSettle();
    expect(pos.pixels, greaterThan(before));
  });

  testWidgets('the chosen day is in view', (tester) async {
    await open(tester, selected: 25);
    final day = tester.getRect(find.byKey(const Key('d25')));
    expect(day.left, greaterThanOrEqualTo(0));
    expect(day.right, lessThanOrEqualTo(400));
  });
}
