// Campi comuni con autofill (quinto giro, blocco I): il tipo di contenuto e
// il tasto Invio arrivano al campo; Invio sulla password chiama la conferma.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/core/widgets/inputs/amaterasu_password_field.dart';
import 'package:amaterasutrip/core/widgets/inputs/amaterasu_text_field.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

void main() {
  testWidgets('autofill e Invio arrivano al campo', (tester) async {
    var submitted = '';
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('it'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: Column(
            children: [
              const AmaterasuTextField(
                key: Key('email'),
                hintText: 'Email',
                autofillHints: [AutofillHints.email],
                textInputAction: TextInputAction.next,
              ),
              AmaterasuPasswordField(
                key: const Key('password'),
                hintText: 'Password',
                autofillHints: const [AutofillHints.password],
                textInputAction: TextInputAction.done,
                onSubmitted: (v) => submitted = v,
              ),
            ],
          ),
        ),
      ),
    );
    final email = tester.widget<TextField>(
      find.descendant(
        of: find.byKey(const Key('email')),
        matching: find.byType(TextField),
      ),
    );
    expect(email.autofillHints, [AutofillHints.email]);
    expect(email.textInputAction, TextInputAction.next);
    final password = find.descendant(
      of: find.byKey(const Key('password')),
      matching: find.byType(TextField),
    );
    expect(tester.widget<TextField>(password).autofillHints, [
      AutofillHints.password,
    ]);
    await tester.enterText(password, 'segreta');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    expect(submitted, 'segreta');
  });
}
