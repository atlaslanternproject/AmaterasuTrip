// Giro 11, B2 (2.0.1): la barra in alto non cambia colore quando la
// pagina scorre (Material 3 la colorava "sotto" il contenuto). Un solo
// AppBarTheme nel tema: sfondo della pagina, nessuna ombra né tinta.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Color _barColor(WidgetTester tester) => tester
    .widget<Material>(
      find.descendant(of: find.byType(AppBar), matching: find.byType(Material)),
    )
    .color!;

Future<void> _check(WidgetTester tester, AppBar bar) async {
  await tester.pumpWidget(
    MaterialApp(
      theme: appTheme,
      home: Scaffold(
        backgroundColor: AmaterasuColors.page,
        appBar: bar,
        body: ListView(
          children: [for (var i = 0; i < 60; i++) Text('riga $i')],
        ),
      ),
    ),
  );
  final before = _barColor(tester);
  await tester.drag(find.byType(ListView), const Offset(0, -500));
  await tester.pumpAndSettle();
  expect(_barColor(tester), before);
  expect(before, AmaterasuColors.page);
}

void main() {
  testWidgets(
    'a plain AppBar keeps the page colour while scrolling',
    (tester) => _check(tester, AppBar(title: const Text('Titolo'))),
    skip: !amaterasuPopupBarraEnabled,
  );

  testWidgets(
    'an AppBar with its own colour does not change either',
    (tester) => _check(
      tester,
      AppBar(backgroundColor: AmaterasuColors.page, elevation: 0),
    ),
    skip: !amaterasuPopupBarraEnabled,
  );
}
