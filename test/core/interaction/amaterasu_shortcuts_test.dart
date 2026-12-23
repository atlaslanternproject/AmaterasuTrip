// Scorciatoie da tastiera (passo 5g del 15/12/2026): N aggiunge, Ctrl+K
// cerca, N non scatta mentre si scrive; spente non fanno nulla.

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/core/widgets/interaction/amaterasu_shortcuts.dart';

Future<List<String>> _pump(WidgetTester tester, {bool enabled = true}) async {
  final calls = <String>[];
  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: AmaterasuShortcuts(
          enabled: enabled,
          onAdd: () => calls.add('add'),
          onSearch: () => calls.add('search'),
          child: const TextField(key: Key('field')),
        ),
      ),
    ),
  );
  return calls;
}

void main() {
  testWidgets('N adds, Ctrl+K searches', (tester) async {
    final calls = await _pump(tester);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyN);
    await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyK);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
    expect(calls, ['add', 'search']);
  });

  testWidgets('N while typing in a field does not add', (tester) async {
    final calls = await _pump(tester);
    await tester.tap(find.byKey(const Key('field')));
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.keyN);
    expect(calls, isEmpty);
  });

  testWidgets('switch off: nothing', (tester) async {
    final calls = await _pump(tester, enabled: false);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyN);
    expect(calls, isEmpty);
  });
}
