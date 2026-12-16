// Test del voto unico SS/S/A/B (quinto giro, blocco F): soglie della media
// uguali a quelle della bucket list, tono per livello, nome letto.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/widgets/common/amaterasu_voto.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

void main() {
  test('soglie della media', () {
    expect(amaterasuVotoFromAverage(null), isNull);
    expect(amaterasuVotoFromAverage(10), 'SS');
    expect(amaterasuVotoFromAverage(8.5), 'SS');
    expect(amaterasuVotoFromAverage(8.4), 'S');
    expect(amaterasuVotoFromAverage(6), 'S');
    expect(amaterasuVotoFromAverage(3), 'A');
    expect(amaterasuVotoFromAverage(2.9), 'B');
  });

  test('un tono per livello', () {
    final tones = amaterasuVotoLevels.map(amaterasuVotoColor).toSet();
    expect(tones, hasLength(4));
    expect(amaterasuVotoColor('SS'), AmaterasuColors.accentFlame);
  });

  testWidgets('il lettore di schermo legge "Priorità SS"', (tester) async {
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(
      const MaterialApp(
        locale: Locale('it'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: AmaterasuVoto(level: 'SS')),
      ),
    );
    expect(find.bySemanticsLabel('Priorità SS'), findsOneWidget);
    handle.dispose();
  });
}
