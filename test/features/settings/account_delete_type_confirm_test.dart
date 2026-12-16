// Test di "Scrivi ELIMINA per confermare" (giro 2, blocco D): la conferma
// vale solo con la parola giusta, maiuscole o minuscole non contano.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/features/settings/presentation/pages/account/account_delete_type_confirm.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

void main() {
  testWidgets('solo la parola giusta conferma', (tester) async {
    bool? ok;
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('it'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: Scaffold(
          body: AccountDeleteTypeConfirm(
            enabled: true,
            onChanged: (value) => ok = value,
          ),
        ),
      ),
    );
    expect(find.text('Scrivi ELIMINA per confermare'), findsOneWidget);
    final field = find.byKey(const Key('account-delete-type'));
    await tester.enterText(field, 'elimin');
    expect(ok, isFalse);
    await tester.enterText(field, ' elimina ');
    expect(ok, isTrue);
    await tester.enterText(field, 'ELIMINA!');
    expect(ok, isFalse);
  });
}
