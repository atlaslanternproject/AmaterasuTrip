// Test del link al Report spese in Esporta dati (terzo giro, blocco D): un
// link per viaggio che apre Esporta del viaggio; senza viaggi niente.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import 'package:amaterasutrip/features/settings/presentation/pages/privacy/privacy_expenses_report_link.dart';
import 'package:amaterasutrip/features/trips/models/trip.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

Trip _trip(String id, String name) => Trip(
  id: id,
  name: name,
  destination: 'Tokyo',
  startDate: DateTime(2027, 4, 10),
  endDate: DateTime(2027, 4, 20),
  currency: 'EUR',
  ownerUid: 'anna',
  status: TripStatus.active,
  createdAt: null,
  updatedAt: null,
);

Future<void> _open(WidgetTester tester, List<Trip> trips) async {
  final router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (_, _) =>
            const Scaffold(body: PrivacyExpensesReportLink()),
      ),
      GoRoute(
        path: '/trips/:id/more/export',
        builder: (_, state) =>
            Text('export ${state.pathParameters['id']}'),
      ),
    ],
  );
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        userTripsProvider.overrideWith((ref) => Stream.value(trips)),
      ],
      child: MaterialApp.router(
        locale: const Locale('it'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        routerConfig: router,
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('un link per viaggio apre Esporta', (tester) async {
    await _open(tester, [_trip('t1', 'Giappone'), _trip('t2', 'Torino')]);
    expect(find.text('Report spese · Giappone'), findsOneWidget);
    expect(find.text('Report spese · Torino'), findsOneWidget);
    await tester.tap(find.byKey(const Key('privacy-expenses-report-t2')));
    await tester.pumpAndSettle();
    expect(find.text('export t2'), findsOneWidget);
  });

  testWidgets('senza viaggi non compare', (tester) async {
    await _open(tester, const []);
    expect(find.byKey(const Key('privacy-expenses-report')), findsNothing);
  });
}
