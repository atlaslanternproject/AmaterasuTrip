// Popup ed editor a misura di schermo (passi 5e e 5f del 15/12/2026):
// editor a tutto schermo a 400 px e pannello a destra a 1280; popup comune
// al centro anche sul telefono con l'interruttore, dal basso senza.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_editor_panel.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_sheet.dart';

Future<BuildContext> _pump(WidgetTester tester, double width) async {
  tester.view.physicalSize = Size(width, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  late BuildContext ctx;
  await tester.pumpWidget(
    MaterialApp(
      home: Builder(
        builder: (context) {
          ctx = context;
          return const Scaffold();
        },
      ),
    ),
  );
  return ctx;
}

const _editor = Text('editor', key: Key('editor'));

void main() {
  testWidgets('400 px: editor full screen', (tester) async {
    final ctx = await _pump(tester, 400);
    expect(amaterasuEditorPanelFits(ctx), isTrue);
    showAmaterasuEditorPanel<bool>(ctx, _editor);
    await tester.pumpAndSettle();
    expect(find.byType(Dialog), findsOneWidget);
    expect(tester.getSize(find.byType(Dialog)).width, 400);
  });

  testWidgets('800 px: the centred dialog of today', (tester) async {
    final ctx = await _pump(tester, 800);
    expect(amaterasuEditorPanelFits(ctx), isFalse);
  });

  testWidgets('1280 px: right panel', (tester) async {
    final ctx = await _pump(tester, 1280);
    final result = showAmaterasuEditorPanel<bool>(ctx, _editor);
    await tester.pumpAndSettle();
    final panel = tester.getRect(
      find.byKey(const Key('amaterasu-editor-panel')),
    );
    expect(panel.right, 1280);
    expect(panel.height, 900);
    Navigator.of(tester.element(find.byKey(const Key('editor')))).pop(true);
    await tester.pumpAndSettle();
    expect(await result, isTrue);
  });

  testWidgets('400 px: centred popup with the switch, sheet without', (
    tester,
  ) async {
    final ctx = await _pump(tester, 400);
    showAmaterasuSheet<void>(ctx, centred: true, builder: (_) => _editor);
    await tester.pumpAndSettle();
    expect(find.byType(Dialog), findsOneWidget);
    Navigator.of(tester.element(find.byKey(const Key('editor')))).pop();
    await tester.pumpAndSettle();
    showAmaterasuSheet<void>(ctx, centred: false, builder: (_) => _editor);
    await tester.pumpAndSettle();
    // 2.0.0 (amaterasuLucienPopupsEnabled): the common card, centred on
    // every screen, whatever centred says.
    expect(
      find.byType(amaterasuLucienPopupsEnabled ? Dialog : BottomSheet),
      findsOneWidget,
    );
  });
}
