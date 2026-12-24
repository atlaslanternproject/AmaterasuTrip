// Correzione 2.1.1: un link /vedi/ sbagliato = una sola chiamata a
// getTripView (Riverpod 3 riprovava da solo 10 volte e consumava i
// tentativi). Messaggio subito, pulsante Riprova, 429 con il suo testo.

import 'dart:async';
import 'dart:io';

import 'package:amaterasutrip/core/providers/amaterasu_retry.dart';
import 'package:amaterasutrip/features/trips/data/repositories/trip_readable_links_repository.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/view/trip_view_page.dart';
import 'package:amaterasutrip/features/trips/providers/trip_readable_links_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;

class _Repo extends TripReadableLinksRepository {
  _Repo(this.code);

  final String code;
  int calls = 0;

  @override
  Future<Map<Object?, Object?>> view(String slug) async {
    calls++;
    throw FirebaseFunctionsException(message: 'x', code: code);
  }
}

Future<void> _open(WidgetTester tester, _Repo repo) async {
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ProviderScope(
      retry: amaterasuRetry,
      overrides: [tripReadableLinksRepositoryProvider.overrideWithValue(repo)],
      child: const MaterialApp(
        locale: Locale('it'),
        localizationsDelegates: [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: TripViewPage(slug: 'link-inventato-xyz'),
      ),
    ),
  );
  await tester.pump();
  // Un minuto: con la vecchia regola Riverpod avrebbe richiamato 10 volte.
  for (var i = 0; i < 60; i++) {
    await tester.pump(const Duration(seconds: 1));
  }
}

void main() {
  testWidgets('link inesistente: una chiamata, messaggio e Riprova', (
    tester,
  ) async {
    final repo = _Repo('not-found');
    await _open(tester, repo);
    expect(repo.calls, 1);
    expect(
      find.text('Questo link non esiste o è stato disattivato.'),
      findsOneWidget,
    );
    await tester.tap(find.text('Riprova'));
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(seconds: 1));
    }
    expect(repo.calls, 2);
  });

  testWidgets('troppi tentativi (429): messaggio diverso, nessun richiamo', (
    tester,
  ) async {
    final repo = _Repo('resource-exhausted');
    await _open(tester, repo);
    expect(repo.calls, 1);
    expect(find.text('Troppi tentativi. Riprova tra un’ora.'), findsOneWidget);
  });

  test('si riprova da soli solo quando manca la rete, al massimo 3 volte', () {
    for (final code in [
      'not-found',
      'permission-denied',
      'unauthenticated',
      'invalid-argument',
      'resource-exhausted',
      'failed-precondition',
      'already-exists',
      'internal',
    ]) {
      final e = FirebaseFunctionsException(message: 'x', code: code);
      expect(amaterasuRetry(0, e), isNull, reason: code);
    }
    expect(amaterasuRetry(0, StateError('x')), isNull);
    expect(amaterasuRetry(0, const FormatException('x')), isNull);
    final offline = FirebaseFunctionsException(
      message: 'x',
      code: 'unavailable',
    );
    expect(amaterasuRetry(0, offline), isNotNull);
    expect(amaterasuRetry(2, offline), isNotNull);
    expect(amaterasuRetry(3, offline), isNull);
    expect(amaterasuRetry(0, http.ClientException('x')), isNotNull);
    expect(amaterasuRetry(0, TimeoutException('x')), isNotNull);
  });

  test("l'app usa questa regola per tutti i provider", () {
    final main = File('lib/main.dart').readAsStringSync();
    expect(main, contains('retry: amaterasuRetry'));
  });

  test('le pagine aperte senza account tolgono il sole di caricamento', () {
    // Senza, il sole copriva /vedi e /invito per 15 secondi.
    for (final path in [
      'lib/features/trips/presentation/pages/view/trip_view_page.dart',
      'lib/features/trips/presentation/pages/invite/trip_readable_invite_page.dart',
      'lib/features/trips/presentation/pages/invite/trip_invite_page.dart',
    ]) {
      expect(
        File(path).readAsStringSync(),
        contains('amaterasuAppReady()'),
        reason: path,
      );
    }
  });
}
