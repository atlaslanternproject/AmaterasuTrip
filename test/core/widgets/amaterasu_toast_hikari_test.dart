// Avviso breve con Hikari (passo 6q del 15/12/2026): Hikari sopra, il
// testo e la barra che si svuota; ferma con "Riduci animazioni".

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/core/widgets/feedback/amaterasu_toast_hikari.dart';
import 'package:amaterasutrip/core/widgets/mascot/amaterasu_mascot.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

Widget _app({bool still = false}) => MaterialApp(
  locale: const Locale('it'),
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: MediaQuery(
    data: MediaQueryData(disableAnimations: still),
    child: const Scaffold(
      body: AmaterasuToastHikari(
        color: Colors.green,
        duration: Duration(seconds: 6),
        child: Text('Ristorante salvato!'),
      ),
    ),
  ),
);

double _bar(WidgetTester tester) => tester
    .widget<LinearProgressIndicator>(
      find.byKey(const Key('amaterasu-toast-bar')),
    )
    .value!;

void main() {
  // The tests keep the bar still (flutter_test_config.dart); here it moves.
  setUp(() => amaterasuToastBarAnimation = true);
  tearDown(() => amaterasuToastBarAnimation = false);

  testWidgets('Hikari, text and a bar that empties', (tester) async {
    await tester.pumpWidget(_app());
    expect(find.byType(AmaterasuMascot), findsOneWidget);
    expect(find.text('Ristorante salvato!'), findsOneWidget);
    await tester.pump(const Duration(seconds: 3));
    expect(_bar(tester), closeTo(0.5, 0.05));
  });

  testWidgets('reduce motion: the bar stays still', (tester) async {
    await tester.pumpWidget(_app(still: true));
    await tester.pump(const Duration(seconds: 3));
    expect(_bar(tester), 1);
  });
}
