// Test della fase "Dopo" della Home del viaggio (1.100.0, HOME-VIAGGIO
// passo 5): tre numeri delle Statistiche dalla stessa lettura della pagina,
// riquadro Ricordi con diario, Esporta e (se c'è) cartella; 130 %.

import 'package:amaterasutrip/features/trips/presentation/pages/workspace/overview/trip_overview_page.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/features/trips/stays/models/trip_stay.dart';
import 'package:amaterasutrip/features/trips/tools/stats/trip_stats_data.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';

import 'trip_home_phase_test.dart' show trip;

void main() {
  for (final width in [360.0, 390.0, 1280.0]) {
    testWidgets(
      'giro 20 S13, S17: cover as wide as the content ($width)',
      (tester) async {
        tester.view.physicalSize = Size(width, 1600);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              tripProvider('t1').overrideWith((ref) => Stream.value(trip)),
              tripStatsLoaderProvider.overrideWithValue(
                (_) async => TripStatsData(stays: const []),
              ),
            ],
            child: MaterialApp(
              locale: const Locale('it'),
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: TripOverviewPage(tripId: 't1', now: DateTime(2027, 5, 1)),
            ),
          ),
        );
        await tester.pumpAndSettle();
        final desktop = width >= 1100;
        final framed = find.byKey(const Key('trip-home-cover-framed'));
        final gear = find.byIcon(Icons.settings_rounded);
        if (amaterasuPuntiMinoriEnabled && width >= 600) {
          expect(framed, findsOneWidget);
          final cover = tester.getRect(framed);
          final phase = tester.getRect(
            find.byKey(const Key('trip-home-phase-after')),
          );
          expect(cover.left + 16, phase.left);
        } else {
          expect(framed, findsNothing);
        }
        expect(
          gear,
          amaterasuPuntiMinoriEnabled && desktop
              ? findsNothing
              : findsOneWidget,
        );
      },
      skip: !amaterasuPuntiMinoriEnabled,
    );
  }

  testWidgets('after: stats numbers and memories', (tester) async {
    tester.view.physicalSize = const Size(390, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    tester.platformDispatcher.textScaleFactorTestValue = 1.3;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    final data = TripStatsData(
      stays: [
        TripStay(
          id: 's1',
          tripId: 't1',
          name: 'Ryokan',
          checkInDate: DateTime(2027, 4, 10),
          checkOutDate: DateTime(2027, 4, 13),
          createdByUid: 'yato',
          city: 'Kyoto',
        ),
      ],
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          tripProvider('t1').overrideWith((ref) => Stream.value(trip)),
          tripStatsLoaderProvider.overrideWithValue((_) async => data),
        ],
        child: MaterialApp(
          locale: const Locale('it'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: TripOverviewPage(tripId: 't1', now: DateTime(2027, 5, 1)),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.byKey(const Key('trip-home-stats')), findsOneWidget);
    expect(
      find.descendant(
        of: find.byKey(const Key('trip-home-stat-nights')),
        matching: find.text('3'),
      ),
      findsOneWidget,
    );
    expect(find.text('—'), findsOneWidget);
    // Giro 20 (D34): the Ricordi card opens Ricordi, Esporta has its own.
    if (amaterasuPuntiMinoriEnabled) {
      expect(find.byKey(const Key('trip-home-open-memories')), findsNothing);
      expect(find.byKey(const Key('trip-home-memories')), findsOneWidget);
      expect(find.byKey(const Key('trip-home-export')), findsOneWidget);
    } else {
      expect(find.byKey(const Key('trip-home-open-memories')), findsOneWidget);
      expect(find.byKey(const Key('trip-home-open-export')), findsOneWidget);
    }
    expect(find.byKey(const Key('trip-home-open-folder')), findsNothing);
  });
}
