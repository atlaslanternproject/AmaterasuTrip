// Test della barra in basso del viaggio (1.125.1): ripremere la voce in cui
// si è riporta alla sua pagina principale (da una sezione di "Altro" alla
// lista di "Altro", e così per Itinerario e Bucket list).

import 'package:amaterasutrip/features/trips/presentation/pages/workspace/widgets/trip_workspace_bottom_bar.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

Widget page(String name, TripWorkspaceSection section) => Scaffold(
  body: Text(name),
  bottomNavigationBar: TripWorkspaceBottomBar(
    tripId: 't1',
    currentSection: section,
  ),
);

Future<GoRouter> open(WidgetTester tester, String start) async {
  final router = GoRouter(
    initialLocation: start,
    routes: [
      GoRoute(
        path: '/trips/t1/more',
        builder: (_, _) => page('altro', TripWorkspaceSection.more),
      ),
      GoRoute(
        path: '/trips/t1/more/hotels',
        builder: (_, _) => page('alloggi', TripWorkspaceSection.more),
      ),
      GoRoute(
        path: '/trips/t1/itinerary',
        builder: (_, _) => page('itinerario', TripWorkspaceSection.itinerary),
      ),
    ],
  );
  await tester.pumpWidget(
    MaterialApp.router(
      routerConfig: router,
      locale: const Locale('it'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
    ),
  );
  await tester.pumpAndSettle();
  return router;
}

void main() {
  testWidgets('pressing "Altro" again goes back to the Altro list', (
    tester,
  ) async {
    await open(tester, '/trips/t1/more/hotels');
    expect(find.text('alloggi'), findsOneWidget);
    await tester.tap(find.text('Altro'));
    await tester.pumpAndSettle();
    expect(find.text('altro'), findsOneWidget);
  });

  testWidgets('another voice opens its page', (tester) async {
    await open(tester, '/trips/t1/more/hotels');
    await tester.tap(find.text('Itinerario'));
    await tester.pumpAndSettle();
    expect(find.text('itinerario'), findsOneWidget);
  });
}
