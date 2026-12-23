// Test del riquadro di errore unico: messaggio, codice piccolo, "Riprova"
// ed errori di rete riconosciuti dal codice.

import 'package:amaterasutrip/core/widgets/feedback/amaterasu_error_box.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Widget _wrap(Widget child) => MaterialApp(
  locale: const Locale('it'),
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: Scaffold(body: child),
);

void main() {
  testWidgets('mostra messaggio, codice e Riprova', (tester) async {
    var retried = false;
    await tester.pumpWidget(
      _wrap(
        AmaterasuErrorBox(
          message: 'Salvataggio non riuscito: riprova.',
          code: 'permission-denied',
          onRetry: () => retried = true,
        ),
      ),
    );
    expect(find.text('Salvataggio non riuscito: riprova.'), findsOneWidget);
    expect(find.text('Codice: permission-denied'), findsOneWidget);
    await tester.tap(find.text('Riprova'));
    expect(retried, isTrue);
  });

  test('riconosce gli errori di rete', () {
    expect(
      const AmaterasuErrorBox(message: 'x', code: 'unavailable').isNetwork,
      isTrue,
    );
    expect(
      const AmaterasuErrorBox(
        message: 'x',
        code: 'permission-denied',
      ).isNetwork,
      isFalse,
    );
    expect(const AmaterasuErrorBox(message: 'x').isNetwork, isFalse);
  });
}
