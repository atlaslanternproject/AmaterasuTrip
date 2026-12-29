// Test della Home globale (1.95.0, COERENZA B1): saluto con lo username,
// viaggio in corso o prossimo in evidenza con il conto alla rovescia, altri
// viaggi non conclusi, stato vuoto con "Nuovo viaggio"; nessuna email né
// identificativo a schermo; 130 % su telefono senza errori.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/features/home/presentation/pages/home_page.dart';
import 'package:amaterasutrip/features/profile/models/user_profile.dart';
import 'package:amaterasutrip/features/profile/providers/user_provider.dart';
import 'package:amaterasutrip/features/trips/models/trip.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

final today = DateTime(2027, 4, 1);

Trip trip(
  String id,
  String name,
  int startIn,
  int days, {
  bool closed = false,
}) => Trip(
  id: id,
  name: name,
  destination: 'Kyoto',
  startDate: today.add(Duration(days: startIn)),
  endDate: today.add(Duration(days: startIn + days)),
  currency: 'EUR',
  ownerUid: 'yato',
  status: closed ? TripStatus.closed : TripStatus.active,
  createdAt: null,
  updatedAt: null,
);

Future<void> open(WidgetTester tester, List<Trip> trips) async {
  tester.view.physicalSize = const Size(390, 2400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  tester.platformDispatcher.textScaleFactorTestValue = 1.3;
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        userTripsProvider.overrideWith((ref) => Stream.value(trips)),
        currentUserProfileProvider.overrideWith(
          (ref) => Stream.value(
            const UserProfile(
              uid: 'u-secret-123',
              username: 'Yato',
              email: 'yato@example.com',
            ),
          ),
        ),
      ],
      child: MaterialApp(
        locale: const Locale('it'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: HomePage(today: today),
      ),
    ),
  );
  await tester.pumpAndSettle();
  expect(tester.takeException(), isNull);
}

void main() {
  testWidgets('greeting, next trip with countdown, other trips', (
    tester,
  ) async {
    await open(tester, [
      trip('a', 'Giappone', 12, 10),
      trip('b', 'Lisbona', 40, 4),
      trip('c', 'Islanda', -60, 7, closed: true),
    ]);
    expect(find.text('Ciao, Yato'), findsOneWidget);
    // Home v2: group labels in capitals and the countdown as a number.
    const v2 = amaterasuHomeV2Enabled;
    expect(
      find.text(v2 ? 'PROSSIMO VIAGGIO' : 'Il prossimo viaggio'),
      findsOneWidget,
    );
    if (v2) {
      expect(find.text('12'), findsOneWidget);
      expect(find.text('giorni alla partenza'), findsOneWidget);
    } else {
      expect(find.text('Parte tra 12 giorni'), findsOneWidget);
    }
    expect(find.text('Giappone'), findsOneWidget);
    expect(find.text(v2 ? 'GLI ALTRI VIAGGI' : 'Altri viaggi'), findsOneWidget);
    expect(find.text('Lisbona'), findsOneWidget);
    expect(find.text('Islanda'), findsNothing);
    expect(find.textContaining('yato@example.com'), findsNothing);
    expect(find.textContaining('u-secret-123'), findsNothing);
  });

  testWidgets('a trip in progress comes first', (tester) async {
    await open(tester, [
      trip('b', 'Lisbona', 40, 4),
      trip('a', 'Giappone', -2, 10),
    ]);
    expect(find.text('In viaggio adesso'), findsOneWidget);
    expect(find.byKey(const Key('home-countdown')), findsNothing);
  });

  testWidgets('no trips: invitation to create one', (tester) async {
    await open(tester, const []);
    expect(find.byKey(const Key('home-empty')), findsOneWidget);
    expect(find.byKey(const Key('home-new')), findsOneWidget);
    // Giro 20 (S7): a real button, not a text link.
    if (amaterasuPuntiMinoriEnabled) {
      expect(
        find.descendant(
          of: find.byKey(const Key('home-new')),
          matching: find.byType(TextButton),
        ),
        findsNothing,
      );
      expect(
        tester.widget(find.byKey(const Key('home-new'))),
        isA<AmaterasuButton>(),
      );
    }
  });
}
