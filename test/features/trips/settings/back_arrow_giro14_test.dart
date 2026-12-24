// Giro 14, punto 15: "Ruoli e privilegi" aperta direttamente dall'indirizzo
// ha sempre la freccia indietro, che porta a Viaggiatori. Provato a 360,
// 390 e 1280 px.

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import 'package:amaterasutrip/features/trips/presentation/pages/workspace/settings/travellers/trip_roles_page.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

void main() {
  for (final width in [360.0, 390.0, 1280.0]) {
    testWidgets('freccia indietro su Ruoli a $width px', (tester) async {
      tester.view.physicalSize = Size(width, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final router = GoRouter(
        initialLocation: '/trips/t1/more/travellers/roles',
        routes: [
          GoRoute(
            path: '/trips/:tripId/more/travellers',
            builder: (_, _) => const Text('viaggiatori'),
          ),
          GoRoute(
            path: '/trips/:tripId/more/travellers/roles',
            builder: (_, s) =>
                TripRolesPage(tripId: s.pathParameters['tripId']!),
          ),
        ],
      );
      await tester.pumpWidget(
        MaterialApp.router(
          routerConfig: router,
          locale: const Locale('it'),
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      await tester.tap(find.byIcon(Icons.arrow_back_rounded));
      await tester.pumpAndSettle();
      expect(find.text('viaggiatori'), findsOneWidget);
    });
  }
}
