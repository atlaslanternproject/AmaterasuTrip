// Test della pagina "Altro": la barra "Cerca" in alto apre la ricerca di
// sempre, "Cerca" non è più una voce dell'elenco e "Viaggiatori" (pagina
// segnaposto) non c'è più; nessun errore di spazio al 130 % su telefono.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/models/trip.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/trip_more_page.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import '../../../support/amaterasu_steps.dart';

Future<void> open(WidgetTester tester, {double width = 390}) async {
  tester.view.physicalSize = Size(width, 2400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final router = GoRouter(
    initialLocation: '/trips/t1/more',
    routes: [
      GoRoute(
        path: '/trips/:tripId/more',
        builder: (_, s) => TripMorePage(tripId: s.pathParameters['tripId']!),
      ),
      GoRoute(
        path: '/trips/:tripId/more/:page',
        builder: (_, s) => Text('page ${s.pathParameters['page']}'),
      ),
    ],
  );
  // As in the app, under the ProviderScope (the header shows the name of
  // the trip, sesto giro, blocco F).
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        tripProvider('t1').overrideWith(
          (ref) => Stream.value(
            Trip(
              id: 't1',
              name: 'Giappone 2027',
              destination: 'Kyoto',
              startDate: DateTime(2027, 4, 10),
              endDate: DateTime(2027, 4, 20),
              currency: 'EUR',
              ownerUid: 'anna',
              status: TripStatus.active,
              createdAt: null,
              updatedAt: null,
            ),
          ),
        ),
      ],
      child: MaterialApp.router(
        locale: const Locale('it'),
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: router,
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('search bar on top, no Travelers and no Search item', (
    tester,
  ) async {
    tester.platformDispatcher.textScaleFactorTestValue = 1.3;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await open(tester);
    expect(tester.takeException(), isNull);
    // Giro 20 (S89): Altro is a page of the bar, no back arrow.
    expect(
      find.byIcon(Icons.arrow_back_rounded),
      amaterasuPuntiMinoriEnabled ? findsNothing : findsOneWidget,
    );
    // Settimo giro (M33): Viaggiatori is back in the group Viaggio, as the
    // real page of the trip settings (not the old placeholder).
    expect(
      find.text('Viaggiatori'),
      amaterasuPiccoliEnabled ? findsOneWidget : findsNothing,
    );
    expect(find.text('Cerca'), findsNothing);
    if (amaterasuAncoraDaFareEnabled) {
      expect(find.text('Giappone 2027'), findsWidgets);
    }
    await reachKey(tester, 'more-search');
    await tester.tap(find.byKey(const Key('more-search')));
    await tester.pumpAndSettle();
    expect(find.text('page search'), findsOneWidget);
  });

  for (final width in [360.0, 390.0, 1280.0]) {
    testWidgets(
      'giro 20 (S87): the search bar only off the computer, $width',
      (tester) async {
        await open(tester, width: width);
        expect(
          find.byKey(const Key('more-search')),
          width >= 1100 ? findsNothing : findsOneWidget,
        );
      },
      skip: !amaterasuPuntiMinoriEnabled,
    );
  }
}
