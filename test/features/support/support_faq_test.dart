// Test delle domande frequenti del Supporto (terzo giro, blocco D): 5
// gruppi e 19 domande con risposta in it/en, ricerca che filtra e messaggio
// quando non trova niente.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/features/support/presentation/support_faq.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

void main() {
  for (final lang in ['it', 'en']) {
    test('gruppi e domande complete ($lang)', () {
      final groups = supportFaq(lookupAppLocalizations(Locale(lang)));
      expect(groups, hasLength(5));
      expect(groups.expand((g) => g.$2), hasLength(19));
      for (final (title, items) in groups) {
        expect(title.trim(), isNotEmpty);
        for (final (q, a) in items) {
          expect(q.trim(), isNotEmpty);
          expect(a.trim(), isNotEmpty);
        }
      }
    });
  }

  test('la ricerca guarda domande e risposte', () {
    final groups = supportFaq(lookupAppLocalizations(const Locale('it')));
    final found = supportFaqFilter(groups, 'organizzatore');
    expect(found, isNotEmpty);
    for (final (_, items) in found) {
      for (final (q, a) in items) {
        expect('$q $a'.toLowerCase(), contains('organizzatore'));
      }
    }
    expect(supportFaqFilter(groups, '  '), same(groups));
    expect(supportFaqFilter(groups, 'zzzz'), isEmpty);
  });

  testWidgets('cerca e "nessuna domanda"', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('it'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: const Scaffold(
          body: SingleChildScrollView(child: SupportFaqSection()),
        ),
      ),
    );
    expect(find.text('Come creo un viaggio?'), findsOneWidget);
    await tester.enterText(
      find.byKey(const Key('support-faq-search')),
      'zzzz',
    );
    await tester.pump();
    expect(find.byKey(const Key('support-faq-none')), findsOneWidget);
    expect(find.text('Come creo un viaggio?'), findsNothing);
  });
}
