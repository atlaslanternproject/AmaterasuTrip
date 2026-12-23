// Schermate principali con il testo al 130% e al 200% (passo 4b): accesso,
// I miei viaggi, home del viaggio nelle tre fasi, Ristoranti, nuovo alloggio
// e Impostazioni. Nessun testo esce dallo spazio (nessun overflow), misurato
// con i font veri dell'app.

import 'package:amaterasutrip/features/auth/presentation/pages/auth_page.dart';
import 'package:amaterasutrip/features/home/presentation/pages/home_page.dart';
import 'package:amaterasutrip/features/profile/models/user_profile.dart';
import 'package:amaterasutrip/features/profile/providers/user_provider.dart';
import 'package:amaterasutrip/features/settings/presentation/pages/settings_page.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/overview/trip_overview_page.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';

import '../features/home/home_page_test.dart' as home show today, trip;
import '../screenshots/screenshot_kit.dart' show screenshotFonts;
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

void _scale(WidgetTester tester, double scale) {
  tester.platformDispatcher.textScaleFactorTestValue = scale;
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
}

Future<void> _page(
  WidgetTester tester,
  Widget page, {
  List<Override> overrides = const [],
}) async {
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ProviderScope(
      overrides: overrides,
      child: MaterialApp(
        locale: const Locale('it'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: page,
      ),
    ),
  );
  await tester.pumpAndSettle();
}

final _profile = currentUserProfileProvider.overrideWith(
  (ref) => Stream.value(
    const UserProfile(uid: 'u1', username: 'Yato', email: 'y@x.it'),
  ),
);

void main() {
  // The real fonts, as in the screenshots: 130 % and 200 % must measure
  // what people see, not the square letters of the test font.
  setUpAll(screenshotFonts);
  for (final scale in [1.3, 2.0]) {
    final pct = '${(scale * 100).round()}%';

    testWidgets('accesso al $pct', (tester) async {
      _scale(tester, scale);
      await _page(tester, const AuthPage());
      expect(tester.takeException(), isNull);
    });

    testWidgets('I miei viaggi al $pct', (tester) async {
      _scale(tester, scale);
      await _page(
        tester,
        HomePage(today: home.today.add(const Duration(hours: 10))),
        overrides: [
          userTripsProvider.overrideWith(
            (ref) => Stream.value([home.trip('a', 'Giappone', 12, 10)]),
          ),
          _profile,
        ],
      );
      expect(tester.takeException(), isNull);
    });

    for (final (name, now) in [
      ('Prima', DateTime(2027, 3, 1)),
      ('Durante', DateTime(2027, 4, 12)),
      ('Dopo', DateTime(2027, 4, 25)),
    ]) {
      testWidgets('home del viaggio ($name) al $pct', (tester) async {
        _scale(tester, scale);
        await _page(
          tester,
          TripOverviewPage(tripId: 't1', now: now),
          overrides: [
            tripProvider('t1').overrideWith((ref) => Stream.value(phase.trip)),
          ],
        );
        expect(tester.takeException(), isNull);
      });
    }

    testWidgets('Ristoranti al $pct', (tester) async {
      _scale(tester, scale);
      await restaurants.open(
        tester,
        items: [
          restaurants.restaurant('a', votes: {'anna': 'S'}, price: 2),
        ],
      );
      expect(tester.takeException(), isNull);
    });

    testWidgets('editor di un alloggio al $pct', (tester) async {
      _scale(tester, scale);
      await editor.openNew(tester, FakeTripStaysRepository());
      expect(tester.takeException(), isNull);
    });

    testWidgets('Impostazioni al $pct', (tester) async {
      _scale(tester, scale);
      await _page(tester, const SettingsPage());
      expect(tester.takeException(), isNull);
    });
  }
}
