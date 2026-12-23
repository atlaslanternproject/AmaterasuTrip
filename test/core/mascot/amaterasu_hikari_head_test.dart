// Hikari in testa ai popup (passo 6o del 15/12/2026): la mascotte e il
// suo nome sopra il contenuto del popup.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/core/widgets/mascot/amaterasu_hikari_head.dart';
import 'package:amaterasutrip/core/widgets/mascot/amaterasu_mascot.dart';
import 'package:amaterasutrip/core/widgets/mascot/hikari_mood.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

void main() {
  testWidgets('Hikari with her name', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        locale: Locale('it'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: Center(
            child: AmaterasuHikariHead(mood: HikariMoods.confirmDelete),
          ),
        ),
      ),
    );
    expect(find.byType(AmaterasuMascot), findsOneWidget);
    expect(find.text('Hikari'), findsOneWidget);
  });
}
