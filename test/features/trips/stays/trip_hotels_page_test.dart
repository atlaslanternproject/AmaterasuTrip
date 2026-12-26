// Test automatici della pagina Hotel/Alloggi: elenco, card, avviso di
// sovrapposizione ed eliminazione.
// Casi, ad esempio: "empty state", "only the creator or the owner can delete".

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/hotels/trip_hotels_page.dart';
import 'package:amaterasutrip/features/trips/stays/models/trip_stay_status.dart';
import 'package:amaterasutrip/features/trips/stays/models/trip_stay_type.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:url_launcher/url_launcher.dart';

import 'support/fake_trip_stays.dart';
import '../../../support/amaterasu_steps.dart';

void main() {
  testWidgets('empty state', (tester) async {
    await tester.pumpWidget(
      staysTestApp(
        const TripHotelsPage(tripId: 't1'),
        stays: const [],
        repository: FakeTripStaysRepository(),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('stays-empty')), findsOneWidget);
    // Giro 16 (punto 5): only the text, no bold title.
    expect(find.textContaining('Aggiungi hotel, appartamenti'), findsOneWidget);
  });

  testWidgets('stays are ordered by check-in', (tester) async {
    tester.view.physicalSize = const Size(1000, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      staysTestApp(
        const TripHotelsPage(tripId: 't1'),
        stays: [
          testStay('b', name: 'Ryokan Osaka', day: 20),
          testStay('a', name: 'Hotel Tokyo', day: 2),
        ],
        repository: FakeTripStaysRepository(),
      ),
    );
    await tester.pumpAndSettle();
    final tokyo = tester.getTopLeft(find.text('Hotel Tokyo')).dy;
    final osaka = tester.getTopLeft(find.text('Ryokan Osaka')).dy;
    expect(tokyo, lessThan(osaka));
  });

  // Solo interfaccia di prima (card grande degli Alloggi): con
  // amaterasuModuliAllineatiEnabled la card è quella corta. Stessi
  // controlli in trip_stays_v2_test.dart (card e scheda: stato, date,
  // notti, luogo, ospiti, link, mappa).
  testWidgets(
    'card shows status, dates, nights, place, guests and links',
    (tester) async {
      tester.view.physicalSize = const Size(1000, 2400);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final launch = FakeLaunch();
      await tester.pumpWidget(
        staysTestApp(
          TripHotelsPage(tripId: 't1', launch: launch.call),
          stays: [
            testStay(
              's1',
              bookingUrl: 'https://www.booking.com/h/1',
              propertyUrl: 'https://hotel.example.jp',
              placeId: 'ChIJ1',
              guests: ['anna', 'carla'],
              type: TripStayType.apartment,
            ),
          ],
          repository: FakeTripStaysRepository(),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Prenotato'), findsOneWidget);
      expect(find.text('Appartamento'), findsOneWidget);
      expect(find.text('3 notti'), findsOneWidget);
      expect(find.textContaining('15:00'), findsOneWidget);
      expect(find.text('Kyoto, Giappone'), findsOneWidget);
      expect(find.text('Ospiti: Anna, Ex viaggiatore'), findsOneWidget);
      expect(find.text('Prenotazione'), findsOneWidget);
      expect(find.text('Sito dell\'alloggio'), findsOneWidget);

      await reachKey(tester, 'stay-link-booking');
      await tester.tap(find.byKey(const Key('stay-link-booking')));
      await tester.pumpAndSettle();
      await reachKey(tester, 'stay-map');
      await tester.tap(find.byKey(const Key('stay-map')));
      await tester.pumpAndSettle();
      expect(launch.calls.first.$1.toString(), 'https://www.booking.com/h/1');
      expect(launch.calls.first.$2, LaunchMode.externalApplication);
      expect(launch.calls.last.$1.queryParameters['query_place_id'], 'ChIJ1');
      expect(launch.calls.last.$2, LaunchMode.platformDefault);
    },
    skip: amaterasuModuliAllineatiEnabled,
  );

  testWidgets('overlap warning only for active stays', (tester) async {
    tester.view.physicalSize = const Size(1000, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      staysTestApp(
        const TripHotelsPage(tripId: 't1'),
        stays: [
          testStay('a', name: 'Hotel A', day: 10, nights: 4),
          testStay('b', name: 'Hotel B', day: 12, nights: 2),
          testStay(
            'c',
            name: 'Hotel C',
            day: 11,
            nights: 2,
            status: TripStayStatus.cancelled,
          ),
        ],
        repository: FakeTripStaysRepository(),
      ),
    );
    await tester.pumpAndSettle();
    expect(
      find.text('Hotel A e Hotel B si sovrappongono nelle date.'),
      findsOneWidget,
    );
    expect(find.textContaining('Hotel C si sovrappongono'), findsNothing);
    expect(find.text('Annullato'), findsOneWidget);
  });

  // Solo interfaccia di prima (card grande degli Alloggi): con
  // amaterasuModuliAllineatiEnabled la card è quella corta. Stessi
  // controlli in trip_stays_v2_test.dart (chi può eliminare, doppia
  // conferma), a 390 e 1280 px.
  testWidgets(
    'only the creator or the owner can delete, with confirmation',
    (tester) async {
      tester.view.physicalSize = const Size(1000, 2400);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final repository = FakeTripStaysRepository(uid: 'bruno');
      await tester.pumpWidget(
        staysTestApp(
          const TripHotelsPage(tripId: 't1'),
          stays: [
            testStay('mine', name: 'Mio', createdBy: 'bruno'),
            testStay('theirs', name: 'Altro', day: 20, createdBy: 'anna'),
          ],
          repository: repository,
          ownerUid: 'anna',
        ),
      );
      await tester.pumpAndSettle();

      // Any member may edit, but only the creator or the owner may delete.
      expect(find.byKey(Key(stayEditKey('theirs'))), findsOneWidget);
      expect(find.byKey(const Key('stay-menu-theirs')), findsNothing);

      // Only "Elimina" was in the menu: now the bin opens the confirmation.
      await reachKey(tester, 'stay-menu-mine');
      await tester.tap(find.byKey(const Key('stay-menu-mine')));
      await tester.pumpAndSettle();
      expect(find.text('Eliminare questo alloggio?'), findsOneWidget);
      // Shared double confirmation (COERENZA D4).
      await reachKey(tester, 'stay-delete-ok');
      await tester.tap(find.byKey(const Key('stay-delete-ok')));
      await tester.pumpAndSettle();
      expect(repository.deleted, isEmpty);
      await reachKey(tester, 'stay-delete-ok');
      await tester.tap(find.byKey(const Key('stay-delete-ok')));
      await tester.pumpAndSettle();
      expect(repository.deleted, ['mine']);
      expect(find.text('Alloggio eliminato.'), findsOneWidget);
    },
    skip: amaterasuModuliAllineatiEnabled,
  );

  // Solo interfaccia di prima (card grande degli Alloggi): con
  // amaterasuModuliAllineatiEnabled la card è quella corta. Equivalente in
  // trip_stays_v2_test.dart.
  testWidgets('the owner can delete any stay', (tester) async {
    await tester.pumpWidget(
      staysTestApp(
        const TripHotelsPage(tripId: 't1'),
        stays: [testStay('theirs', createdBy: 'bruno')],
        repository: FakeTripStaysRepository(uid: 'anna'),
        ownerUid: 'anna',
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('stay-menu-theirs')), findsOneWidget);
  }, skip: amaterasuModuliAllineatiEnabled);

  // Solo interfaccia di prima (card grande degli Alloggi): con
  // amaterasuModuliAllineatiEnabled la card è quella corta. Equivalente in
  // trip_stays_v2_test.dart (telefono senza overflow, notti).
  testWidgets('narrow screen: no overflow', (tester) async {
    tester.view.physicalSize = const Size(360, 780);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      staysTestApp(
        const TripHotelsPage(tripId: 't1'),
        stays: [
          testStay(
            's1',
            name: 'Un nome di hotel molto lungo a Kyoto',
            bookingUrl: 'https://www.booking.com/h/1',
            propertyUrl: 'https://hotel.example.jp',
            placeId: 'p',
            guests: ['anna', 'bruno'],
          ),
        ],
        repository: FakeTripStaysRepository(),
        locale: 'en',
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.text('3 nights'), findsOneWidget);
  }, skip: amaterasuModuliAllineatiEnabled);
}
