// Test della Home sul computer (settimo giro, blocco D): con un prossimo
// viaggio ci sono le due colonne e il pannello "Cosa manca" con la
// prontezza; senza viaggi resta una colonna sola.

import 'package:amaterasutrip/features/home/presentation/widgets/home_computer_view.dart';
import 'package:amaterasutrip/features/trips/models/trip.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/overview/phases/trip_home_before_data.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../trips/overview/trip_home_before_test.dart' as before show data;
import 'home_page_test.dart' as home show today, trip;

Future<void> _open(WidgetTester tester, List<Trip> trips) async {
  tester.view.physicalSize = const Size(1440, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        tripHomeBeforeLoaderProvider.overrideWithValue(
          (_) async => before.data,
        ),
      ],
      child: MaterialApp(
        locale: const Locale('it'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: HomeComputerView(
            username: 'Yato',
            trips: trips,
            now: home.today,
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('next trip: two columns with "Cosa manca"', (tester) async {
    await _open(tester, [home.trip('a', 'Giappone 2027', 12, 14)]);
    expect(find.text('Cosa manca'), findsOneWidget);
    expect(find.byKey(const Key('trip-home-ready')), findsOneWidget);
    expect(find.byKey(const Key('home-next-trip')), findsOneWidget);
  });

  testWidgets('no trips: one column, no panel', (tester) async {
    await _open(tester, const []);
    expect(find.byKey(const Key('home-missing')), findsNothing);
    expect(find.byKey(const Key('home-page')), findsOneWidget);
  });
}
