// "Altro" a riquadri (quinto giro, scelta 3) e riquadro di errore della
// mappa (blocco H): ogni voce ha il suo riquadro con nome e descrizione per
// i lettori di schermo; 3 per riga sul telefono, 6 sul computer; senza
// interruttore il riquadro della mappa non compare.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/maps/amaterasu_map_problem.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/trip_more_items.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/trip_more_tiles.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/l10n/app_localizations_it.dart';

Future<void> _pump(WidgetTester tester, double width, Widget body) async {
  tester.view.physicalSize = Size(width, 2400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  // Giro 15: the Viaggiatori badge reads the role (nobody signed in here).
  await tester.pumpWidget(
    ProviderScope(
      overrides: [tripAccessProvider.overrideWith((ref, id) => null)],
      child: MaterialApp(
        locale: const Locale('it'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: body),
      ),
    ),
  );
}

double _top(WidgetTester tester, String id) =>
    tester.getTopLeft(find.byKey(Key('more-tile-$id'))).dy;

void main() {
  testWidgets('ogni voce ha il suo riquadro', (tester) async {
    await _pump(tester, 1440, const TripMoreTiles(tripId: 't1'));
    for (final item in tripMoreItems(AppLocalizationsIt(), 't1')) {
      expect(find.byKey(Key('more-tile-${item.id}')), findsOneWidget);
    }
  });

  testWidgets('telefono: 3 per riga', (tester) async {
    await _pump(tester, 390, const TripMoreTiles(tripId: 't1'));
    expect(_top(tester, 'hotels'), _top(tester, 'bookings'));
    expect(_top(tester, 'restaurants'), greaterThan(_top(tester, 'hotels')));
  });

  testWidgets('computer: 6 per riga', (tester) async {
    await _pump(tester, 1440, const TripMoreTiles(tripId: 't1'));
    expect(_top(tester, 'hotels'), _top(tester, 'shopping'));
    expect(_top(tester, 'checklists'), greaterThan(_top(tester, 'hotels')));
  });

  testWidgets('mappa: acceso lo dice, spento non copre niente', (tester) async {
    await _pump(
      tester,
      390,
      AmaterasuMapProblem(authFailed: () => true, retry: () async {}),
    );
    // Behind its switches (kit pagina or mappa di ripiego): on, the box
    // tells the problem; off, it covers nothing.
    expect(
      find.byKey(const Key('map-problem-maps-auth')),
      amaterasuKitPaginaEnabled || amaterasuMappaRipiegoEnabled
          ? findsOneWidget
          : findsNothing,
    );
  });
}
