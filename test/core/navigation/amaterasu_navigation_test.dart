// Navigazione adattiva (passo 5a e 5i del 15/12/2026): a 400, 800 e 1280
// pixel la barra giusta (in basso, laterale stretta, laterale larga) e, con
// l'interruttore spento, sempre la barra in basso di oggi.

import 'package:amaterasutrip/core/widgets/layout/amaterasu_logo.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/core/widgets/navigation/amaterasu_bottom_bar.dart';
import 'package:amaterasutrip/core/widgets/navigation/amaterasu_nav_destinations.dart';
import 'package:amaterasutrip/core/widgets/navigation/amaterasu_navigation.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

Future<int?> _pump(WidgetTester tester, double width, bool adaptive) async {
  int? tapped;
  tester.view.physicalSize = Size(width, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      locale: const Locale('it'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Builder(
        builder: (context) => AmaterasuNavigation(
          adaptive: adaptive,
          destinations: amaterasuGlobalDestinations(
            AppLocalizations.of(context)!,
          ),
          selectedIndex: 0,
          onSelected: (i) => tapped = i,
          bottomBar: AmaterasuBottomBar(
            selectedIndex: 0,
            onDestinationSelected: (i) => tapped = i,
          ),
          child: const Text('contenuto'),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return tapped;
}

void main() {
  testWidgets('400 px: bottom bar', (tester) async {
    await _pump(tester, 400, true);
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.byKey(const Key('amaterasu-rail')), findsNothing);
  });

  testWidgets('800 px: narrow side bar, no bottom bar', (tester) async {
    await _pump(tester, 800, true);
    expect(find.byType(NavigationBar), findsNothing);
    expect(find.byKey(const Key('amaterasu-rail')), findsOneWidget);
    expect(find.text('Impostazioni'), findsOneWidget);
  });

  testWidgets('1280 px: wide side bar with the logo', (tester) async {
    await _pump(tester, 1280, true);
    expect(find.byKey(const Key('amaterasu-side-bar')), findsOneWidget);
    // 2.0.0 (amaterasuTransparentLogoEnabled): the drawn logo mark.
    if (amaterasuTransparentLogoEnabled) {
      expect(find.byType(AmaterasuLogo), findsOneWidget);
    } else {
      expect(find.byType(Image), findsOneWidget);
    }
  });

  testWidgets('switch off: the bottom bar of today at 1280 px', (tester) async {
    await _pump(tester, 1280, false);
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.byKey(const Key('amaterasu-side-bar')), findsNothing);
  });

  testWidgets('a side bar voice opens its index', (tester) async {
    int? tapped;
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('it'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) => AmaterasuNavigation(
            adaptive: true,
            destinations: amaterasuGlobalDestinations(
              AppLocalizations.of(context)!,
            ),
            selectedIndex: 0,
            onSelected: (i) => tapped = i,
            bottomBar: const SizedBox(),
            child: const SizedBox(),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Impostazioni'));
    expect(tapped, 2);
  });
}
