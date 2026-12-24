// Giro 12, blocco C: la voce Privacy "Link, tentativi e file su Drive" si
// apre a 390 px (testo al 100% e al 200%) e dice le cose vere del codice
// (impronta, 24 ore, il file non passa da Firebase). I testi sono gli
// stessi dell'informativa pubblica hosting/privacy (italiano e inglese).

import 'dart:convert';
import 'dart:io';

import 'package:amaterasutrip/features/settings/presentation/pages/privacy/privacy_links_card.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/l10n/app_localizations_en.dart';
import 'package:amaterasutrip/l10n/app_localizations_it.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  for (final scale in [1.0, 2.0]) {
    testWidgets('si apre a 390 px, testo $scale', (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('it'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: TextScaler.linear(scale)),
            child: child!,
          ),
          home: const Scaffold(
            body: SingleChildScrollView(child: PrivacyLinksCard()),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.textContaining('24 ore'), findsNothing);
      await tester.tap(find.byKey(const Key('privacy-links')));
      await tester.pumpAndSettle();
      expect(find.textContaining('24 ore'), findsOneWidget);
      expect(find.textContaining('SHA-256'), findsOneWidget);
      expect(find.textContaining('non passa dai server'), findsOneWidget);
      expect(find.textContaining('Non vede mai spese'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  test('stessi testi dell’informativa pubblica', () {
    final page = File('hosting/privacy/index.html').readAsStringSync();
    for (final l in [AppLocalizationsIt(), AppLocalizationsEn()]) {
      for (final text in [
        l.privacyLinksInvite,
        l.privacyLinksView,
        l.privacyLinksAttempts,
        l.privacyLinksDrive,
      ]) {
        expect(page.contains(jsonEncode(text)), isTrue, reason: text);
      }
    }
    expect(page.contains('Ultimo aggiornamento: 24 dicembre 2026'), isTrue);
  });
}
