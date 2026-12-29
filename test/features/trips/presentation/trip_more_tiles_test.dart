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
      // Giro 20 (S88): on the computer Impostazioni viaggio is in the bar.
      final inBar = amaterasuPuntiMinoriEnabled && item.id == 'settings';
      expect(
        find.byKey(Key('more-tile-${item.id}')),
        inBar ? findsNothing : findsOneWidget,
      );
    }
  });

  for (final width in [360.0, 390.0, 1280.0]) {
    testWidgets(
      'giro 20 (S90): no holes, names on one line at $width',
      (tester) async {
        await _pump(tester, width, const TripMoreTiles(tripId: 't1'));
        expect(
          find.byType(Tooltip).evaluate().where((e) {
            final t = e.widget as Tooltip;
            return (t.message ?? '').isNotEmpty;
          }),
          isEmpty,
        );
        final tiles = find.byWidgetPredicate(
          (w) =>
              w.key is ValueKey<String> &&
              (w.key! as ValueKey<String>).value.startsWith('more-tile-'),
        );
        // Every row reaches the right edge of the grid.
        final right = tiles.evaluate().map(
          (e) => tester.getRect(find.byWidget(e.widget)).right,
        );
        final edge = right.reduce((a, b) => a > b ? a : b);
        final rows = <double, double>{};
        for (final e in tiles.evaluate()) {
          final r = tester.getRect(find.byWidget(e.widget));
          rows[r.top] = (rows[r.top] ?? 0) > r.right ? rows[r.top]! : r.right;
        }
        for (final end in rows.values) {
          expect(end, closeTo(edge, 1));
        }
        for (final text in tester.widgetList<Text>(
          find.descendant(of: tiles, matching: find.byType(Text)),
        )) {
          expect(text.maxLines, 1);
        }
      },
      skip: !amaterasuPuntiMinoriEnabled,
    );
  }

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
