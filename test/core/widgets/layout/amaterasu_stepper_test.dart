// Test automatici di AmaterasuStepper (componente comune dei passi).
// Casi: nome del passo, Avanti spento finché il passo non è completo,
// testo dell'ultimo pulsante e Annulla al primo passo.

import 'package:amaterasutrip/core/widgets/layout/amaterasu_stepper.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Future<void> pump(
    WidgetTester tester, {
    required bool Function(int) canAdvance,
    required VoidCallback onSave,
    required VoidCallback onCancel,
  }) {
    return tester.pumpWidget(
      MaterialApp(
        locale: const Locale('it'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: AmaterasuStepper(
            keyPrefix: 'x',
            title: 'Nuovo viaggio',
            steps: const [Text('uno'), Text('due')],
            stepLabels: const ['Nome e date', 'Destinazione'],
            saveLabel: 'Crea il viaggio',
            messages: const [],
            saving: false,
            canAdvance: canAdvance,
            onSave: onSave,
            onCancel: onCancel,
          ),
        ),
      ),
    );
  }

  testWidgets('step names, blocked next, save label and cancel', (
    tester,
  ) async {
    var ready = false;
    var saved = 0;
    var cancelled = 0;
    await pump(
      tester,
      canAdvance: (_) => ready,
      onSave: () => saved++,
      onCancel: () => cancelled++,
    );
    expect(find.text('Passo 1 di 2 · Nome e date'), findsOneWidget);

    await tester.tap(find.byKey(const Key('x-step-next')));
    await tester.pump();
    expect(find.text('uno'), findsOneWidget);

    await tester.tap(find.byKey(const Key('x-step-back')));
    expect(cancelled, 1);

    ready = true;
    await pump(
      tester,
      canAdvance: (_) => ready,
      onSave: () => saved++,
      onCancel: () => cancelled++,
    );
    await tester.tap(find.byKey(const Key('x-step-next')));
    await tester.pump();
    expect(find.text('Passo 2 di 2 · Destinazione'), findsOneWidget);
    expect(find.text('Crea il viaggio'), findsOneWidget);
    await tester.tap(find.byKey(const Key('x-save')));
    expect(saved, 1);
  });
}
