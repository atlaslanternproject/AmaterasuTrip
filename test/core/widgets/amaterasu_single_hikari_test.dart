// Blocco I: al massimo una Hikari per schermata, anche con l'avviso breve
// e con la card "Senza rete"; e l'azione facoltativa dei messaggi comuni.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_message.dart';
import 'package:amaterasutrip/core/widgets/mascot/amaterasu_mascot.dart';

void main() {
  tearDown(() {
    amaterasuToastHikariShown.value = false;
    amaterasuOfflineCardShown.value = false;
  });

  test('con l\'avviso resta solo la Hikari dell\'avviso', () {
    amaterasuToastHikariShown.value = true;
    amaterasuOfflineCardShown.value = true;
    expect(amaterasuMascotHidden(inToast: true), isFalse);
    expect(amaterasuMascotHidden(keepOffline: true), isTrue);
    expect(amaterasuMascotHidden(), isTrue);
  });

  test('senza avviso resta la Hikari della card Senza rete', () {
    amaterasuOfflineCardShown.value = true;
    expect(amaterasuMascotHidden(keepOffline: true), isFalse);
    expect(amaterasuMascotHidden(), isTrue);
    amaterasuOfflineCardShown.value = false;
    expect(amaterasuMascotHidden(), isFalse);
  });

  testWidgets('messaggio con azione: il tocco la esegue', (tester) async {
    var done = false;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () => showAmaterasuMessage(
                context,
                'Link non aperto',
                actionLabel: 'Copia',
                onAction: () => done = true,
              ),
              child: const Text('vai'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('vai'));
    // At once: the centred toast closes by itself when its bar is empty.
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Link non aperto'), findsOneWidget);
    await tester.tap(find.text('Copia'));
    expect(done, isTrue);
    await tester.pump(const Duration(seconds: 11));
  });
}
