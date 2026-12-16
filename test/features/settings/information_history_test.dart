// Test dello storico delle versioni in Informazioni (blocco G): Hikari,
// "Rivedi le novità" e al massimo quattro versioni.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:amaterasutrip/core/changelog/amaterasu_changelog.dart';
import 'package:amaterasutrip/core/widgets/mascot/amaterasu_mascot.dart';
import 'package:amaterasutrip/features/settings/presentation/pages/information/information_history.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

void main() {
  testWidgets('storico', (tester) async {
    SharedPreferences.setMockInitialValues({});
    amaterasuMascotAnimation = false;
    addTearDown(() => amaterasuMascotAnimation = true);
    final news = [
      for (var i = 0; i < 6; i++)
        AmaterasuVersionNews(
          version: '1.$i.0',
          date: null,
          news: {
            'it': ['Novità $i'],
          },
        ),
    ];
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          locale: const Locale('it'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          home: Scaffold(
            body: SingleChildScrollView(
              child: InformationHistory(load: () async => news),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    expect(find.textContaining('Qui trovi le novità'), findsOneWidget);
    expect(find.byKey(const Key('info-replay')), findsOneWidget);
    expect(find.byKey(const Key('info-version-1.3.0')), findsOneWidget);
    expect(find.byKey(const Key('info-version-1.4.0')), findsNothing);
  });
}
