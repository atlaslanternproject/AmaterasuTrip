// Decimo giro, punto 1 (da lancio): aprire il link di un altro viaggio senza
// ricaricare la pagina. Spese mostrava ancora i numeri del viaggio di prima
// perché go_router riusava la stessa pagina. Si va da A a B e ritorno.

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:amaterasutrip/app/trip_go_route.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/expenses/trip_expenses_page.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

import '../features/trips/budget/support/fake_budget_api.dart';

FakeBudgetApi _api(String title) => FakeBudgetApi(
  uid: 'A',
  members: const [
    {'uid': 'A', 'name': 'anna'},
  ],
  shared: [
    expenseDoc(
      title,
      category: 'food',
      total: 6000,
      shares: {'A': 6000},
      advances: {'A': 6000},
      day: '2026-11-01',
    ),
  ],
);

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets('Spese: da A a B e ritorno, sempre i numeri giusti', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final apis = {'A': _api('Cena Lisbona'), 'B': _api('Ramen Tokyo')};
    final router = GoRouter(
      initialLocation: '/trips/A/more/expenses',
      routes: [
        ShellRoute(
          builder: (context, state, child) => child,
          routes: [
            tripGoRoute(
              path: '/trips/:tripId/more/expenses',
              builder: (context, state) {
                final id = state.pathParameters['tripId']!;
                return TripExpensesPage(tripId: id, api: apis[id]);
              },
            ),
          ],
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      MaterialApp.router(
        routerConfig: router,
        locale: const Locale('it'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
      ),
    );
    await tester.pumpAndSettle();
    expect(find.textContaining('Cena Lisbona'), findsWidgets);

    router.go('/trips/B/more/expenses');
    await tester.pumpAndSettle();
    expect(find.textContaining('Ramen Tokyo'), findsWidgets);
    expect(find.textContaining('Cena Lisbona'), findsNothing);

    router.go('/trips/A/more/expenses');
    await tester.pumpAndSettle();
    expect(find.textContaining('Cena Lisbona'), findsWidgets);
    expect(find.textContaining('Ramen Tokyo'), findsNothing);
  }, skip: !amaterasuPreview);

  // Le altre sezioni (Home, Statistiche, Conti, Budget, Shopping, Alloggi,
  // Itinerario) leggono il viaggio una volta, come Spese: una pagina che
  // lo ricorda all'apertura deve ripartire quando cambia il viaggio.
  testWidgets('ogni sezione: da A a B e ritorno', (tester) async {
    const paths = [
      '/trips/:tripId',
      '/trips/:tripId/itinerary',
      '/trips/:tripId/more/stats',
      '/trips/:tripId/more/expenses',
      '/trips/:tripId/more/shopping',
      '/trips/:tripId/more/hotels',
    ];
    final router = GoRouter(
      initialLocation: '/trips/A',
      routes: [
        ShellRoute(
          builder: (context, state, child) => child,
          routes: [
            for (final p in paths)
              tripGoRoute(
                path: p,
                builder: (context, state) =>
                    _Remember(tripId: state.pathParameters['tripId']!),
              ),
          ],
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    for (final p in paths) {
      for (final id in ['A', 'B', 'A']) {
        router.go(p.replaceFirst(':tripId', id));
        await tester.pumpAndSettle();
        expect(find.text('viaggio $id'), findsOneWidget, reason: '$p $id');
      }
    }
  }, skip: !amaterasuPreview);

  test('tutte le pagine del viaggio passano da tripGoRoute', () {
    final lines = File('lib/app/router.dart').readAsLinesSync();
    for (var i = 1; i < lines.length; i++) {
      if (lines[i].contains("path: '/trips/:tripId")) {
        // Giro 11 (E3): a route that only sends to another address has no
        // page of its own.
        if (i + 1 < lines.length && lines[i + 1].contains('redirect:')) {
          continue;
        }
        expect(lines[i - 1], contains('tripGoRoute('), reason: lines[i]);
      }
    }
  });
}

/// Ricorda il viaggio all'apertura, come Spese, Itinerario e Alloggi.
class _Remember extends StatefulWidget {
  const _Remember({required this.tripId});

  final String tripId;

  @override
  State<_Remember> createState() => _RememberState();
}

class _RememberState extends State<_Remember> {
  late final String _opened = widget.tripId;

  @override
  Widget build(BuildContext context) => Text('viaggio $_opened');
}
