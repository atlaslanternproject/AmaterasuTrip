// "Altro" a griglia (passo 6h del 15/12/2026): tre gruppi, ogni voce di
// oggi presente una volta, due colonne su schermo largo, una sul telefono.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/trip_more_card.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/trip_more_grid.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/trip_more_items.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/trip_more_groups.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/l10n/app_localizations_it.dart';

Future<void> _pump(WidgetTester tester, double width) async {
  tester.view.physicalSize = Size(width, 2400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  // Giro 15: the Viaggiatori badge reads the role (nobody signed in here).
  await tester.pumpWidget(
    ProviderScope(
      overrides: [tripAccessProvider.overrideWith((ref, id) => null)],
      child: const MaterialApp(
        locale: Locale('it'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: TripMoreGrid(tripId: 't1')),
      ),
    ),
  );
}

void main() {
  test('the groups hold every voice of today once', () {
    final l10n = AppLocalizationsIt();
    final all = tripMoreItems(l10n, 't1').map((i) => i.id).toSet();
    final grouped = [
      for (final (_, items) in tripMoreGroups(l10n, 't1'))
        for (final i in items) i.id,
    ];
    expect(grouped.toSet(), all);
    expect(grouped.length, all.length);
  });

  testWidgets('800 px: two columns', (tester) async {
    await _pump(tester, 800);
    // The common group label writes the title in capitals.
    expect(
      find.text(amaterasuTitoliNomiEnabled ? 'ORGANIZZA' : 'Organizza'),
      findsOneWidget,
    );
    final cards = find.byType(TripMoreCard);
    expect(
      tester.getTopLeft(cards.at(0)).dy,
      tester.getTopLeft(cards.at(1)).dy,
    );
  });

  testWidgets('400 px: one column', (tester) async {
    await _pump(tester, 400);
    final cards = find.byType(TripMoreCard);
    expect(
      tester.getTopLeft(cards.at(1)).dy,
      greaterThan(tester.getTopLeft(cards.at(0)).dy),
    );
  });
}
