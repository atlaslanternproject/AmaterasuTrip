// Test del giro di benvenuto (quinto giro, blocco D): 5 passi con Avanti,
// Salta chiude e ricorda "visto", alla seconda apertura non compare; e la
// transizione comune delle pagine (dissolvenza, stato della pagina coperta).

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:amaterasutrip/core/theme/amaterasu_page_transitions.dart';
import 'package:amaterasutrip/core/widgets/mascot/hikari_welcome_tour.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

Widget _app(Widget child) => MaterialApp(
  locale: const Locale('it'),
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: Scaffold(body: Stack(children: [const Text('sotto'), child])),
);

void main() {
  testWidgets('5 passi, Inizia chiude e ricorda', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(_app(const HikariWelcomeTour()));
    await _settle(tester);
    expect(find.byKey(const Key('welcome-tour')), findsOneWidget);
    for (var i = 0; i < 4; i++) {
      expect(find.byKey(ValueKey('welcome-step-$i')), findsOneWidget);
      await tester.tap(find.byKey(const Key('welcome-next')));
      await _settle(tester);
    }
    expect(find.byKey(const Key('welcome-step-4')), findsOneWidget);
    await tester.tap(find.byKey(const Key('welcome-next')));
    await _settle(tester);
    expect(find.byKey(const Key('welcome-tour')), findsNothing);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getBool('amaterasu.welcomeTourSeen'), isTrue);
  });

  testWidgets('Salta chiude subito', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(_app(const HikariWelcomeTour()));
    await _settle(tester);
    await tester.tap(find.byKey(const Key('welcome-skip')));
    await _settle(tester);
    expect(find.byKey(const Key('welcome-tour')), findsNothing);
  });

  testWidgets('già visto: non compare', (tester) async {
    SharedPreferences.setMockInitialValues({'amaterasu.welcomeTourSeen': true});
    await tester.pumpWidget(_app(const HikariWelcomeTour()));
    await _settle(tester);
    expect(find.byKey(const Key('welcome-tour')), findsNothing);
  });

  testWidgets('senza accesso il giro non compare', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(
      _app(HikariWelcomeGate(signedIn: Stream.value(false))),
    );
    await _settle(tester);
    expect(find.byKey(const Key('welcome-tour')), findsNothing);
  });

  testWidgets('transizione comune: la pagina sotto resta viva', (tester) async {
    final nav = GlobalKey<NavigatorState>();
    await tester.pumpWidget(
      MaterialApp(
        navigatorKey: nav,
        theme: ThemeData(pageTransitionsTheme: amaterasuPageTransitionsTheme),
        home: const _Counter(),
      ),
    );
    await tester.tap(find.text('0'));
    await tester.pump();
    nav.currentState!.push(
      MaterialPageRoute<void>(builder: (_) => const Text('seconda')),
    );
    await _settle(tester);
    expect(find.text('seconda'), findsOneWidget);
    nav.currentState!.pop();
    await _settle(tester);
    expect(find.text('1'), findsOneWidget);
  });
}

class _Counter extends StatefulWidget {
  const _Counter();
  @override
  State<_Counter> createState() => _CounterState();
}

class _CounterState extends State<_Counter> {
  int n = 0;
  @override
  Widget build(BuildContext context) => Scaffold(
    body: TextButton(onPressed: () => setState(() => n++), child: Text('$n')),
  );
}

/// The mascot breathes forever: short fixed pumps instead of pumpAndSettle.
Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 5; i++) {
    await tester.pump(const Duration(milliseconds: 200));
  }
}
