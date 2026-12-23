// Test della mascotte Hikari: ogni espressione ha la sua immagine, gli
// abbinamenti, le battute del fumetto, ferma con "Riduci animazioni" e
// misura a 96 px.

import 'dart:io';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_confirm.dart';
import 'package:amaterasutrip/core/widgets/mascot/amaterasu_mascot.dart';
import 'package:amaterasutrip/core/widgets/mascot/hikari_lines.dart';
import 'package:amaterasutrip/core/widgets/mascot/hikari_mood.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Widget _wrap(Widget child, {bool still = false}) => MaterialApp(
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: MediaQuery(
    data: MediaQueryData(disableAnimations: still),
    child: Scaffold(body: Center(child: child)),
  ),
);

void main() {
  test('ogni espressione ha la sua immagine', () {
    expect(HikariMood.values, hasLength(10));
    for (final mood in HikariMood.values) {
      expect(File(mood.asset).existsSync(), isTrue, reason: mood.asset);
    }
  });

  test('abbinamenti argomento -> espressione', () {
    expect(HikariMoods.confirmDelete, HikariMood.seria);
    expect(HikariMoods.networkError, HikariMood.preoccupata);
    expect(HikariMoods.emptySection, HikariMood.indica);
    expect(HikariMoods.emptySearch, HikariMood.confusa);
    expect(HikariMoods.whatsNew, HikariMood.saluta);
    expect(HikariMoods.tip, HikariMood.pensa);
    expect(HikariMoods.celebrate, HikariMood.festeggia);
    expect(HikariMoods.countdown, HikariMood.pronta);
    expect(HikariMoods.deadlineSoon, HikariMood.sorpresa);
  });

  test('popup distruttivo con Hikari seria, solo a mascotte accesa', () {
    expect(
      amaterasuConfirmMood(enabled: true, destructive: true),
      HikariMood.seria,
    );
    expect(amaterasuConfirmMood(enabled: true, destructive: false), isNull);
    expect(
      amaterasuConfirmMood(
        enabled: true,
        destructive: false,
        mascot: HikariMood.saluta,
      ),
      HikariMood.saluta,
    );
    expect(amaterasuConfirmMood(enabled: false, destructive: true), isNull);
    // Lancio 2.0.0: Hikari segue l'interfaccia 2.0.0.
    expect(amaterasuMascotEnabled, amaterasuPreview);
  });

  test('le battute non cambiano il testo', () {
    const text =
        'Prima frase abbastanza lunga da riempire. Seconda frase. '
        'Terza frase che va a capo? Sì!';
    final lines = splitHikariLines(text, max: 40);
    expect(lines.length, greaterThan(1));
    expect(lines.join(' '), text);
    expect(splitHikariLines('Breve.'), ['Breve.']);
  });

  testWidgets('misura 96 px e ferma con Riduci animazioni', (tester) async {
    await tester.pumpWidget(
      _wrap(const AmaterasuMascot(mood: HikariMood.seria), still: true),
    );
    expect(tester.getSize(find.byType(AmaterasuMascot)), const Size(96, 96));
    expect(tester.hasRunningAnimations, isFalse);
    expect(find.bySemanticsLabel('Hikari'), findsOneWidget);
  });
}
