// Fotografie della Home globale (settimo giro, blocco D): sul computer due
// colonne (prossimo viaggio e altri a sinistra, "Cosa manca" a destra), con
// un solo viaggio la riga di Hikari. Di serie è saltato; per rifarle:
// flutter test --update-goldens --dart-define=AMATERASU_ANTEPRIMA=true test/screenshots

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/home/presentation/pages/home_page.dart';
import 'package:amaterasutrip/features/profile/models/user_profile.dart';
import 'package:amaterasutrip/features/profile/providers/user_provider.dart';
import 'package:amaterasutrip/features/trips/models/trip.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/overview/phases/trip_home_before_data.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../features/home/home_page_test.dart' as home show today, trip;
import '../features/trips/overview/trip_home_before_test.dart'
    as before
    show data;
import 'screenshot_kit.dart';

Future<void> _home(WidgetTester tester, Size size, List<Trip> trips) =>
    screenshot(
      tester,
      HomePage(today: home.today),
      size,
      'home_${trips.length}_${size.width.toInt()}x${size.height.toInt()}',
      overrides: [
        userTripsProvider.overrideWith((ref) => Stream.value(trips)),
        currentUserProfileProvider.overrideWith(
          (ref) => Stream.value(
            const UserProfile(uid: 'u1', username: 'Yato', email: 'y@x.it'),
          ),
        ),
        tripHomeBeforeLoaderProvider.overrideWithValue(
          (_) async => before.data,
        ),
      ],
    );

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));
  setUpAll(screenshotFonts);

  final one = [home.trip('a', 'Giappone 2027', 12, 14)];
  final many = [
    ...one,
    home.trip('b', 'Lisbona', 90, 4),
    home.trip('c', 'Verona', -40, 2, closed: true),
  ];

  for (final size in const [Size(390, 844), Size(1440, 900)]) {
    testWidgets('home con altri viaggi ${size.width}', (tester) async {
      await _home(tester, size, many);
      if (size.width > 1000) {
        expect(find.byKey(const Key('home-missing')), findsOneWidget);
        expect(find.byKey(const Key('trip-home-ready')), findsOneWidget);
      }
    }, skip: !amaterasuPreview);

    testWidgets('home con un viaggio ${size.width}', (tester) async {
      await _home(tester, size, one);
      expect(find.byKey(const Key('hikari-note')), findsOneWidget);
    }, skip: !amaterasuPreview);
  }
}
