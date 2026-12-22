// Nono giro, blocco B (G17): un link a un viaggio cancellato mostra Hikari
// con "Questo viaggio non esiste più" e "Torna ai viaggi", mai il sole che
// gira per sempre; anche per i link alle sezioni (/more/...). La copia sul
// dispositivo senza il viaggio non basta: conta la risposta del server.

import 'dart:async';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/widgets/trip_workspace_shell.dart';
import 'package:amaterasutrip/features/trips/providers/trip_missing_provider.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('missing only from the server, or when refused', () async {
    Future<List<bool>> of(Stream<TripDocState> s) =>
        tripMissingFrom(s).toList();
    expect(
      await of(
        Stream.fromIterable([
          (exists: false, fromCache: true),
          (exists: true, fromCache: false),
        ]),
      ),
      [false, false],
    );
    expect(await of(Stream.fromIterable([(exists: false, fromCache: false)])), [
      true,
    ]);
    expect(
      await of(
        Stream.error(FirebaseException(plugin: 'x', code: 'permission-denied')),
      ),
      [true],
    );
    expect(
      await of(
        Stream.error(FirebaseException(plugin: 'x', code: 'unavailable')),
      ),
      [false],
    );
  });

  testWidgets(
    'deleted trip on a section link: Hikari and the way back',
    (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            tripProvider('gone').overrideWith((ref) => Stream.value(null)),
            tripDocStateProvider('gone').overrideWithValue(
              Stream.value((exists: false, fromCache: false)),
            ),
          ],
          child: MaterialApp(
            locale: const Locale('it'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: const TripWorkspaceShell(
              tripId: 'gone',
              location: '/trips/gone/more/notes',
              child: Center(child: CircularProgressIndicator()),
            ),
          ),
        ),
      );
      for (var i = 0; i < 10; i++) {
        await tester.pump(const Duration(milliseconds: 200));
      }
      expect(find.text('Questo viaggio non esiste più'), findsOneWidget);
      expect(find.byKey(const Key('trip-not-found-back')), findsOneWidget);
      expect(find.byType(CircularProgressIndicator), findsNothing);
    },
    skip: !amaterasuPreview,
  );
}
