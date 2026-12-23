// Test delle domande frequenti del Supporto (terzo giro, blocco D): 5
// gruppi e 19 domande con risposta in it/en, ricerca che filtra e messaggio
// quando non trova niente. Quarto giro: "Senza rete" segue i Dati offline,
// la modifica in attesa compare solo con la regola dei 3 giorni.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/support/presentation/support_faq.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

void main() {
  for (final lang in ['it', 'en']) {
    test('gruppi e domande complete ($lang)', () {
      final groups = supportFaq(lookupAppLocalizations(Locale(lang)));
      expect(groups, hasLength(5));
      // 20 with Spese v2: the question on the change waiting (3-day rule).
      expect(
        groups.expand((g) => g.$2),
        hasLength(amaterasuSpeseV2Enabled ? 20 : 19),
      );
      for (final (title, items) in groups) {
        expect(title.trim(), isNotEmpty);
        for (final (q, a) in items) {
          expect(q.trim(), isNotEmpty);
          expect(a.trim(), isNotEmpty);
        }
      }
    });
  }

  test('interruttori: senza rete e modifica in attesa', () {
    final l = lookupAppLocalizations(const Locale('it'));
    final on = supportFaq(l, offline: true, revisionRule: true);
    final all = on.expand((g) => g.$2).toList();
    expect(all, hasLength(20));
    expect(all, contains((l.faqQ20, l.faqA20)));
    expect(all, contains((l.faqQ17, l.faqA17Offline)));
    expect(l.faqA17Offline, contains('Dati e offline'));
    expect(l.faqA13, isNot(contains('Unione Europea')));
    final off = supportFaq(l, offline: false, revisionRule: false);
    expect(off.expand((g) => g.$2), isNot(contains((l.faqQ20, l.faqA20))));
    expect(off.expand((g) => g.$2), contains((l.faqQ17, l.faqA17)));
  });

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
    await tester.enterText(find.byKey(const Key('support-faq-search')), 'zzzz');
    await tester.pump();
    expect(find.byKey(const Key('support-faq-none')), findsOneWidget);
    expect(find.text('Come creo un viaggio?'), findsNothing);
  });
}
