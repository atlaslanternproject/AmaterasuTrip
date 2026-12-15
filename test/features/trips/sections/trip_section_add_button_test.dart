// Pulsante "Aggiungi" adattivo (passo 5h del 15/12/2026): "+" rotondo in
// basso sul telefono, pulsante con la parola sul computer, "+"
// nell'intestazione di oggi con l'interruttore spento.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_add_button.dart';

Future<void> _pump(WidgetTester tester, double width, bool adaptive) async {
  tester.view.physicalSize = Size(width, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      home: Builder(
        builder: (context) => Scaffold(
          appBar: AppBar(
            actions: [
              ?tripSectionHeaderAdd(
                context,
                keyPrefix: 'x',
                label: 'Aggiungi',
                onAdd: () {},
                adaptive: adaptive,
              ),
            ],
          ),
          floatingActionButton: tripSectionFloatingAdd(
            context,
            keyPrefix: 'x',
            label: 'Aggiungi',
            onAdd: () {},
            adaptive: adaptive,
          ),
        ),
      ),
    ),
  );
}

void main() {
  testWidgets('400 px: round "+" at the bottom', (tester) async {
    await _pump(tester, 400, true);
    expect(find.byType(FloatingActionButton), findsOneWidget);
    expect(find.byKey(const Key('x-add')), findsOneWidget);
  });

  for (final width in [800.0, 1280.0]) {
    testWidgets('${width.toInt()} px: button with the word', (tester) async {
      await _pump(tester, width, true);
      expect(find.byType(FloatingActionButton), findsNothing);
      expect(find.byType(AmaterasuButton), findsOneWidget);
      expect(find.text('Aggiungi'), findsOneWidget);
    });
  }

  testWidgets('switch off: the "+" of today in the header', (tester) async {
    await _pump(tester, 400, false);
    expect(find.byType(FloatingActionButton), findsNothing);
    expect(find.byType(IconButton), findsOneWidget);
  });
}
