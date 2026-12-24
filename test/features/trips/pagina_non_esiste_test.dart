// Giro 14, punto 24: un indirizzo che non porta a nessuna pagina mostra
// Hikari, "Questa pagina non esiste" e il pulsante per tornare ai Viaggi
// (non più "Page Not Found" con l'errore di go_router). 360, 390, 1280 px.

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import 'package:amaterasutrip/features/trips/presentation/pages/workspace/widgets/trip_not_found_view.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

void main() {
  test('il router usa la pagina comune per gli indirizzi sbagliati', () {
    expect(
      File('lib/app/router.dart').readAsStringSync(),
      contains(
        'errorBuilder: (context, state) => const TripNotFoundView(page: true)',
      ),
    );
  });

  for (final width in [360.0, 390.0, 1280.0]) {
    testWidgets('pagina che non esiste a $width px', (tester) async {
      tester.view.physicalSize = Size(width, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final router = GoRouter(
        initialLocation: '/non-esiste',
        errorBuilder: (_, _) => const TripNotFoundView(page: true),
        routes: [
          GoRoute(path: '/trips', builder: (_, _) => const Text('viaggi')),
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
      expect(find.text('Questa pagina non esiste'), findsOneWidget);
      expect(find.textContaining('GoException'), findsNothing);
      expect(tester.takeException(), isNull);
      await tester.tap(find.byKey(const Key('trip-not-found-back')));
      await tester.pumpAndSettle();
      expect(find.text('viaggi'), findsOneWidget);
    });
  }
}
