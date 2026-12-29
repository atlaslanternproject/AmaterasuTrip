// Anteprima del tema completo (amaterasuFullTheme, interruttore
// amaterasuNewThemeEnabled): le schermate principali si disegnano senza
// errori anche col tema nuovo; le immagini in goldens/anteprima/ mostrano
// come cambiano (goldens/anteprima/v2/ con l'interfaccia 2.0.0).

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/app_theme.dart';
import 'package:amaterasutrip/features/auth/presentation/pages/auth_page.dart';
import 'package:amaterasutrip/features/home/presentation/pages/home_page.dart';
import 'package:amaterasutrip/features/profile/models/user_profile.dart';
import 'package:amaterasutrip/features/profile/providers/user_provider.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/overview/phases/trip_home_before_data.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/overview/trip_overview_page.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';

import '../features/home/home_page_test.dart' as home show today, trip;
import '../features/trips/overview/trip_home_before_test.dart'
    as before
    show data;
import '../features/trips/overview/trip_home_phase_test.dart'
    as phase
    show trip;

Future<void> _show(
  WidgetTester tester,
  Widget page,
  String name, {
  List<Override> overrides = const [],
}) async {
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ProviderScope(
      overrides: overrides,
      child: MaterialApp(
        theme: amaterasuFullTheme(appTheme),
        debugShowCheckedModeBanner: false,
        locale: const Locale('it'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: page,
      ),
    ),
  );
  await tester.pumpAndSettle();
  expect(tester.takeException(), isNull);
  await expectLater(
    find.byType(MaterialApp).first,
    matchesGoldenFile(
      amaterasuPreview
          ? 'goldens/anteprima/v2/$name.png'
          : 'goldens/anteprima/$name.png',
    ),
  );
}

/// Giro 20 (E): these screens have the 2.1.8 touches; with amaterasu210
/// off and the preview on they differ on purpose (the old look stays
/// covered by the goldens without the preview).
const _giro20Look = amaterasuPreview && !amaterasuPuntiMinoriEnabled;

void main() {
  testWidgets('anteprima: accesso', (tester) async {
    await _show(tester, const AuthPage(), 'accesso');
  });

  testWidgets('anteprima: I miei viaggi', (tester) async {
    await _show(
      tester,
      HomePage(today: home.today.add(const Duration(hours: 10))),
      'home',
      overrides: [
        userTripsProvider.overrideWith(
          (ref) => Stream.value([home.trip('a', 'Giappone', 12, 10)]),
        ),
        currentUserProfileProvider.overrideWith(
          (ref) => Stream.value(
            const UserProfile(uid: 'u1', username: 'Yato', email: 'y@x.it'),
          ),
        ),
      ],
    );
  }, skip: _giro20Look);

  testWidgets('anteprima: home del viaggio (Prima)', (tester) async {
    await _show(
      tester,
      TripOverviewPage(tripId: 't1', now: DateTime(2027, 3, 1)),
      'home_viaggio_prima',
      overrides: [
        tripProvider('t1').overrideWith((ref) => Stream.value(phase.trip)),
        tripHomeBeforeLoaderProvider.overrideWithValue(
          (_) async => before.data,
        ),
      ],
    );
  }, skip: _giro20Look);
}
