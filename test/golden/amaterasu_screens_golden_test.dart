// Golden (immagini di confronto) delle schermate principali: goldens/ con le
// novità spente (creati PRIMA della rifinitura UI, devono restare identici),
// goldens/v2/ con l'interfaccia 2.0.0 (lancio). Se un golden cambia, il cambio
// è sbagliato o va dietro un interruttore. Rigenerare: --update-goldens.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/app_theme.dart';
import 'package:amaterasutrip/features/auth/presentation/pages/auth_page.dart';
import 'package:amaterasutrip/features/home/presentation/pages/home_page.dart';
import 'package:amaterasutrip/features/profile/models/user_profile.dart';
import 'package:amaterasutrip/features/profile/providers/user_provider.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/hotels/trip_hotels_page.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/overview/phases/trip_home_before_data.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/overview/trip_overview_page.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';

import '../features/home/home_page_test.dart' as home show today, trip;
import '../features/settings/appearance_page_test.dart' as appearance show open;
import '../features/trips/overview/trip_home_before_test.dart'
    as before
    show data;
import '../features/trips/overview/trip_home_phase_test.dart'
    as phase
    show trip;
import '../features/trips/restaurants/trip_restaurants_page_test.dart'
    as restaurants
    show open, restaurant;
import '../features/trips/stays/support/fake_trip_stays.dart';
import '../features/trips/stays/trip_stay_editor_test.dart'
    as editor
    show openNew;

void _phone(WidgetTester tester) {
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

Widget _app(Widget home, {List<Override> overrides = const []}) =>
    ProviderScope(
      overrides: overrides,
      child: MaterialApp(
        theme: appTheme,
        debugShowCheckedModeBanner: false,
        locale: const Locale('it'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: home,
      ),
    );

Future<void> _golden(WidgetTester tester, String name) async {
  await tester.pumpAndSettle();
  await expectLater(
    find.byType(MaterialApp).first,
    matchesGoldenFile(
      amaterasuPreview ? 'goldens/v2/$name.png' : 'goldens/$name.png',
    ),
  );
}

/// Giro 20 (E): these screens have the 2.1.8 touches; with amaterasu210
/// off and the preview on they differ on purpose (the old look stays
/// covered by the goldens without the preview).
const _giro20Look = amaterasuPreview && !amaterasuPuntiMinoriEnabled;

void main() {
  testWidgets('accesso', (tester) async {
    _phone(tester);
    await tester.pumpWidget(_app(const AuthPage()));
    await _golden(tester, 'accesso');
  });

  testWidgets('I miei viaggi (home)', (tester) async {
    _phone(tester);
    await tester.pumpWidget(
      _app(
        HomePage(today: home.today.add(const Duration(hours: 10))),
        overrides: [
          userTripsProvider.overrideWith(
            (ref) => Stream.value([
              home.trip('a', 'Giappone', 12, 10),
              home.trip('b', 'Lisbona', 40, 4),
            ]),
          ),
          currentUserProfileProvider.overrideWith(
            (ref) => Stream.value(
              const UserProfile(
                uid: 'u1',
                username: 'Yato',
                email: 'yato@example.com',
              ),
            ),
          ),
        ],
      ),
    );
    await _golden(tester, 'home');
  }, skip: _giro20Look);

  testWidgets('home del viaggio (Prima)', (tester) async {
    _phone(tester);
    await tester.pumpWidget(
      _app(
        TripOverviewPage(tripId: 't1', now: DateTime(2027, 3, 1)),
        overrides: [
          tripProvider('t1').overrideWith((ref) => Stream.value(phase.trip)),
          tripHomeBeforeLoaderProvider.overrideWithValue(
            (_) async => before.data,
          ),
        ],
      ),
    );
    await _golden(tester, 'home_viaggio_prima');
  }, skip: _giro20Look);

  testWidgets('alloggi', (tester) async {
    _phone(tester);
    await tester.pumpWidget(
      staysTestApp(
        const TripHotelsPage(tripId: 't1'),
        stays: [testStay('s1', name: 'Hotel Tokyo', day: 2)],
        repository: FakeTripStaysRepository(),
      ),
    );
    await _golden(tester, 'alloggi');
  });

  testWidgets('ristoranti (una sezione di Altro)', (tester) async {
    await restaurants.open(
      tester,
      items: [
        restaurants.restaurant('a', votes: {'anna': 'S'}, price: 2),
      ],
    );
    await _golden(tester, 'ristoranti');
  });

  testWidgets('editor (nuovo alloggio)', (tester) async {
    await editor.openNew(tester, FakeTripStaysRepository());
    await _golden(tester, 'editor_alloggio');
  });

  testWidgets('impostazioni > aspetto', (tester) async {
    await appearance.open(tester);
    await _golden(tester, 'impostazioni_aspetto');
  }, skip: _giro20Look);
}
