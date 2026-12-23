// "Nuovo" a passi (passi 6l e 6x del 15/12/2026): un blocco per passo,
// Avanti / Indietro, Salva sull'ultimo; Invio va avanti.

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/features/trips/sections/editor/trip_section_editor_steps.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

void main() {
  testWidgets('steps, back, next and save', (tester) async {
    var saved = 0;
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('it'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: TripSectionEditorSteps(
            keyPrefix: 'x',
            title: 'Nuovo',
            steps: const [Text('Dove'), Text('Quando'), Text('Note')],
            messages: const [],
            saving: false,
            onSave: () => saved++,
          ),
        ),
      ),
    );
    expect(find.text('Passo 1 di 3'), findsOneWidget);
    expect(find.text('Dove'), findsOneWidget);
    await tester.tap(find.byKey(const Key('x-step-next')));
    await tester.pump();
    expect(find.text('Quando'), findsOneWidget);
    await tester.tap(find.byKey(const Key('x-step-back')));
    await tester.pump();
    expect(find.text('Dove'), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pump();
    expect(find.text('Note'), findsOneWidget);
    await tester.tap(find.byKey(const Key('x-save')));
    expect(saved, 1);
  });

  test('details are the last step', () {
    final steps = tripSectionStepsOf(const [
      Text('a'),
      Text('d1'),
      Text('b'),
      Text('d2'),
    ], (w) => w is Text && w.data!.startsWith('d'));
    expect(steps.length, 3);
    expect(steps.last, isA<Column>());
  });
}
