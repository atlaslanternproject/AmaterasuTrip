// Giro 11 (G, 2.1.0): la tabella dei permessi dell'app è quella di
// shared/trip-permissions.json (come functions e regole); con i ruoli
// accesi chi è in viewerUids è "Solo lettura" e non vede Aggiungi,
// Modifica ed Elimina; spenti, tutto come prima. Pagina "Ruoli e
// privilegi" a 390 px con il testo al 200%.

import 'dart:convert';
import 'dart:io';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/domain/access/trip_access.dart';
import 'package:amaterasutrip/features/trips/domain/access/trip_permission_table.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/restaurants/trip_restaurants_page.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/settings/travellers/trip_roles_page.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/features/trips/restaurants/models/trip_restaurant.dart';
import 'package:amaterasutrip/features/trips/restaurants/models/trip_restaurant_status.dart';
import 'package:amaterasutrip/features/trips/restaurants/providers/trip_restaurants_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../screenshots/screenshot_kit.dart';
import '../../../support/amaterasu_broken_words.dart';
import '../restaurants/trip_restaurants_page_test.dart' show FakeVotes;
import '../sections/support/fake_section_store.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('the same table as shared/trip-permissions.json', () {
    final json =
        jsonDecode(File('shared/trip-permissions.json').readAsStringSync())
            as Map<String, dynamic>;
    final actions = json['actions'] as Map<String, dynamic>;
    expect(TripAction.values.map((a) => a.name).toSet(), actions.keys.toSet());
    for (final a in TripAction.values) {
      expect(
        tripPermissionTable[a]!.map(tripRoleTableName).toSet(),
        (actions[a.name] as List).cast<String>().toSet(),
        reason: a.name,
      );
    }
  });

  test('roles from the trip; missing role = can edit', () {
    TripRole? role(String uid) => TripAccessPolicy.roleFor(
      ownerUid: 'o',
      memberUids: const ['o', 'e', 'v'],
      viewerUids: const ['v'],
      userUid: uid,
    );
    expect(role('o'), TripRole.owner);
    expect(role('e'), TripRole.traveler);
    expect(
      role('v'),
      amaterasuRuoliEnabled ? TripRole.viewer : TripRole.traveler,
    );
    expect(role('x'), isNull);
    // Today the app lets a traveller edit the trip, the server does not:
    // with the roles the app follows the server.
    const traveler = TripAccess(role: TripRole.traveler);
    expect(
      traveler.can(TripPermission.editInformation),
      !amaterasuRuoliEnabled,
    );
    expect(
      traveler.can(TripPermission.manageInvitations),
      !amaterasuRuoliEnabled,
    );
    expect(traveler.can(TripPermission.deleteTrip), isFalse);
    expect(traveler.canDo(TripAction.addEdit), isTrue);
  });

  testWidgets('Solo lettura: no Aggiungi in a section', (tester) async {
    bigWindow(tester);
    await tester.pumpWidget(
      sectionsTestApp(
        const TripRestaurantsPage(tripId: 't1'),
        overrides: [
          tripRestaurantsStoreProvider.overrideWithValue(
            FakeSectionStore<TripRestaurant>(
              items: const [
                TripRestaurant(
                  id: 'r1',
                  tripId: 't1',
                  createdByUid: 'anna',
                  name: 'Locale',
                  status: TripRestaurantStatus.toTry,
                ),
              ],
            ),
          ),
          tripRestaurantVotesProvider.overrideWithValue(FakeVotes()),
          tripAccessProvider.overrideWith(
            (ref, id) => const TripAccess(role: TripRole.viewer),
          ),
        ],
      ),
    );
    await tester.pumpAndSettle();
    expect(
      find.byKey(const Key('restaurant-add')),
      amaterasuRuoliEnabled ? findsNothing : findsWidgets,
    );
  });

  for (final (width, scale) in [(360.0, 1.0), (390.0, 1.0), (390.0, 2.0)]) {
    testWidgets('Ruoli e privilegi at $width px, text x$scale', (tester) async {
      await screenshotFonts();
      tester.view.physicalSize = Size(width, 1600);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('it'),
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: TextScaler.linear(scale)),
            child: child!,
          ),
          home: const TripRolesPage(tripId: 't1'),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.text('Solo lettura'), findsOneWidget);
      expect(find.text('Eliminare voci degli altri'), findsOneWidget);
      // Giro 14 (punto 18): no word broken in the middle.
      expect(amaterasuBrokenWords(tester), isEmpty);
    });
  }
}
