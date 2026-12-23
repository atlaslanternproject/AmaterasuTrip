// Giro 11, B1 (2.0.1): un popup alla volta. Il giro di benvenuto e le
// Novità della versione si aprivano insieme; ora c'è una coda unica: prima
// il benvenuto, chiuso quello le Novità. Un utente nuovo non vede le Novità.

import 'package:amaterasutrip/core/changelog/amaterasu_whats_new.dart';
import 'package:amaterasutrip/core/changelog/amaterasu_whats_new_gate.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_popup_queue.dart';
import 'package:amaterasutrip/core/widgets/mascot/hikari_welcome_tour.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

Widget _app() => MaterialApp(
  locale: const Locale('it'),
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  builder: (context, child) =>
      Stack(children: [child!, const HikariWelcomeTour()]),
  home: Scaffold(
    body: AmaterasuWhatsNewGate(
      version: () async => '2.0.1',
      child: const Text('home'),
    ),
  ),
);

Future<void> _settle(WidgetTester tester) async {
  // The news file is read in another isolate (real async work).
  for (var round = 0; round < 3; round++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 300)),
    );
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }
}

int _open() =>
    find.byKey(const Key('welcome-tour')).evaluate().length +
    find.byKey(const Key('whats-new')).evaluate().length;

void main() {
  setUp(() {
    resetAmaterasuWhatsNewGate();
    AmaterasuPopupQueue.reset();
  });

  testWidgets(
    'welcome first, then the news: never two at once',
    (tester) async {
      SharedPreferences.setMockInitialValues({
        AmaterasuWhatsNew.seenKey: '2.0.0',
      });
      await tester.pumpWidget(_app());
      await _settle(tester);
      expect(find.byKey(const Key('welcome-tour')), findsOneWidget);
      expect(_open(), 1);
      await tester.tap(find.byKey(const Key('welcome-skip')));
      await _settle(tester);
      expect(find.byKey(const Key('whats-new')), findsOneWidget);
      expect(_open(), 1);
      await tester.ensureVisible(find.byKey(const Key('whats-new-ok')));
      await tester.pump();
      await tester.tap(find.byKey(const Key('whats-new-ok')));
      await _settle(tester);
      expect(_open(), 0);
    },
    skip: !amaterasuPopupBarraEnabled || !amaterasuGiroBenvenutoEnabled,
  );

  testWidgets(
    'a new user sees the welcome and no news',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      await tester.pumpWidget(_app());
      await _settle(tester);
      await tester.tap(find.byKey(const Key('welcome-skip')));
      await _settle(tester);
      expect(_open(), 0);
    },
    skip: !amaterasuPopupBarraEnabled || !amaterasuGiroBenvenutoEnabled,
  );

  testWidgets(
    'welcome already seen: the news come at once',
    (tester) async {
      SharedPreferences.setMockInitialValues({
        AmaterasuWhatsNew.seenKey: '2.0.0',
        'amaterasu.welcomeTourSeen': true,
      });
      await tester.pumpWidget(_app());
      await _settle(tester);
      expect(find.byKey(const Key('whats-new')), findsOneWidget);
      expect(_open(), 1);
    },
    skip: !amaterasuPopupBarraEnabled,
  );
}
