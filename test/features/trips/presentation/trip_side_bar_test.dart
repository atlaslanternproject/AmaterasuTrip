// Barra laterale del viaggio (passi 6r e 6z del 15/12/2026): parte alta
// con Cerca (Ctrl K), voci principali e Impostazioni viaggio, poi i gruppi
// di "Altro".

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/core/widgets/navigation/amaterasu_nav_destinations.dart';
import 'package:amaterasutrip/features/profile/providers/user_provider.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/widgets/trip_side_bar.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/l10n/app_localizations_it.dart';

void main() {
  testWidgets('fixed top, groups below', (tester) async {
    tester.view.physicalSize = const Size(1280, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    int? tapped;
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          tripProvider.overrideWith((ref, id) => Stream.value(null)),
          currentUserProfileProvider.overrideWith((ref) => Stream.value(null)),
        ],
        child: MaterialApp(
          locale: const Locale('it'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: Row(
              children: [
                TripSideBar(
                  tripId: 't',
                  location: '/trips/t',
                  destinations: amaterasuTripDestinations(AppLocalizationsIt()),
                  selectedIndex: 0,
                  onSelected: (i) => tapped = i,
                ),
              ],
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    expect(find.text('Ctrl K'), findsOneWidget);
    expect(find.text('ORGANIZZA'), findsOneWidget);
    // The same name as the bottom bar (glossary of the 2.0.0).
    await tester.tap(
      find.text(amaterasuTripDestinations(AppLocalizationsIt())[2].label),
    );
    expect(tapped, 2);
  });
}
