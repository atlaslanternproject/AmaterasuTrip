// Lancio 2.0.0: gli stessi controlli importanti dei test della pagina Alloggi
// di prima, sulla grafica nuova (card corta, scheda sul telefono, pannello
// sul computer): chi può eliminare, doppia conferma, notti sulla card.
// Girano solo con amaterasuModuliAllineatiEnabled acceso.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/links/amaterasu_link_chip.dart';
import 'package:amaterasutrip/core/places/amaterasu_photo_budget.dart';
import 'package:amaterasutrip/core/places/amaterasu_place_info.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/hotels/trip_hotels_page.dart';
import 'package:amaterasutrip/features/trips/stays/models/trip_stay_type.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:url_launcher/url_launcher.dart';

import 'support/fake_trip_stays.dart';

Future<FakeTripStaysRepository> _pump(
  WidgetTester tester, {
  required String uid,
  double width = 390,
}) async {
  tester.view.physicalSize = Size(width, 1400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final repository = FakeTripStaysRepository(uid: uid);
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
  return repository;
}

/// Phone: the › opens the sheet; computer: a tap on the card shows the
/// stay in the panel on the right.
Future<void> _detail(WidgetTester tester, String id) async {
  final quick = find.byKey(Key('stay-quick-detail-$id'));
  final open = quick.evaluate().isNotEmpty
      ? quick
      : find.byKey(Key('stays-pick-$id'));
  await tester.ensureVisible(open);
  await tester.tap(open);
  await tester.pumpAndSettle();
}

const _skip = !amaterasuModuliAllineatiEnabled;

class _ThrowingInfo extends FakePlaceInfo {
  @override
  Future<List<AmaterasuPlacePhoto>> photos(
    String placeId, {
    required String languageCode,
  }) async => throw StateError('quota');
}

Future<void> _photoPage(WidgetTester tester, FakePlaceInfo info) async {
  tester.view.physicalSize = const Size(390, 1400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  // A new page, as when the person comes back to Alloggi.
  await tester.pumpWidget(const SizedBox());
  await tester.pumpWidget(
    staysTestApp(
      const TripHotelsPage(tripId: 't1'),
      stays: [testStay('s1', placeId: 'ChIJ1')],
      repository: FakeTripStaysRepository(),
      placeInfo: info,
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  setUp(AmaterasuPhotoBudget.reset);

  for (final width in [390.0, 1280.0]) {
    testWidgets('member: edits any stay, deletes only their own ($width)', (
      tester,
    ) async {
      final repository = await _pump(tester, uid: 'bruno', width: width);
      // Any member may edit: the pencil on the phone card, and in the
      // sheet or in the panel.
      if (width < 1000) {
        expect(find.byKey(const Key('stay-quick-edit-theirs')), findsOneWidget);
      }
      await _detail(tester, 'theirs');
      expect(find.byKey(const Key('stay-detail-edit-theirs')), findsOneWidget);
      expect(find.byKey(const Key('stay-detail-delete-theirs')), findsNothing);
      if (width < 1000) {
        await tester.tapAt(const Offset(5, 5));
        await tester.pumpAndSettle();
      }
      await _detail(tester, 'mine');
      final delete = find.byKey(const Key('stay-detail-delete-mine'));
      await tester.ensureVisible(delete);
      await tester.tap(delete);
      await tester.pumpAndSettle();
      expect(find.text('Eliminare questo alloggio?'), findsOneWidget);
      // Shared double confirmation (COERENZA D4).
      await tester.tap(find.byKey(const Key('stay-delete-ok')));
      await tester.pumpAndSettle();
      expect(repository.deleted, isEmpty);
      await tester.tap(find.byKey(const Key('stay-delete-ok')));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(repository.deleted, ['mine']);
      expect(find.text('Alloggio eliminato.'), findsOneWidget);
      await tester.pump(const Duration(seconds: 11));
    }, skip: _skip);
  }

  testWidgets('the owner can delete any stay', (tester) async {
    await _pump(tester, uid: 'anna');
    await _detail(tester, 'mine');
    expect(find.byKey(const Key('stay-detail-delete-mine')), findsOneWidget);
  }, skip: _skip);

  testWidgets('card: nights on a phone, without overflow', (tester) async {
    await _pump(tester, uid: 'anna');
    expect(tester.takeException(), isNull);
    expect(find.textContaining('3 notti'), findsWidgets);
  }, skip: _skip);

  testWidgets('card and sheet: status, dates, nights, place, guests, links', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 1400);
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
    expect(find.textContaining('3 notti'), findsOneWidget);
    expect(find.textContaining('15:00'), findsOneWidget);
    await tester.tap(find.byKey(const Key('stay-quick-map-s1')));
    await tester.pumpAndSettle();
    expect(launch.calls.last.$1.queryParameters['query_place_id'], 'ChIJ1');
    expect(launch.calls.last.$2, LaunchMode.platformDefault);

    await _detail(tester, 's1');
    expect(find.text('Appartamento'), findsOneWidget);
    expect(find.text('Kyoto, Giappone'), findsOneWidget);
    expect(find.text('Ospiti: Anna, Ex viaggiatore'), findsOneWidget);
    expect(find.text('Sito dell\'alloggio'), findsOneWidget);
    // The sheet opens links with the shared chip (real url_launcher).
    final links = tester
        .widgetList<AmaterasuLinkChip>(find.byType(AmaterasuLinkChip))
        .map((c) => (c.label, c.link));
    expect(links, contains(('Prenotazione', 'https://www.booking.com/h/1')));
  }, skip: _skip);

  // Cost rules (30/11/2026) on the 2.0.0 sheet: nothing asked by the list
  // or by opening the sheet, ONE request on "Mostra foto", remembered.
  testWidgets('photos: none on the list, one on tap, remembered', (
    tester,
  ) async {
    final info = FakePlaceInfo(
      photosResult: const [AmaterasuPlacePhoto(url: 'https://p/1')],
    );
    await _photoPage(tester, info);
    expect(info.photoCalls, isEmpty);
    await _detail(tester, 's1');
    expect(info.photoCalls, isEmpty);
    await tester.tap(find.byKey(const Key('stay-detail-photo-load')));
    await tester.pumpAndSettle();
    expect(info.photoCalls, ['ChIJ1']);
    expect(find.byKey(const Key('stay-detail-photos')), findsOneWidget);
    // Back on the page: the session remembers the place (its photo, or the
    // block when the image cannot load, as here without network): no new
    // request to Google.
    expect(AmaterasuPhotoBudget.known('ChIJ1'), isTrue);
    await _photoPage(tester, info);
    await _detail(tester, 's1');
    expect(find.byKey(const Key('stay-detail-photo-load')), findsNothing);
    expect(info.photoCalls, ['ChIJ1']);
  }, skip: _skip);

  testWidgets('photos: a failed request, no button and no retry', (
    tester,
  ) async {
    await _photoPage(tester, _ThrowingInfo());
    await _detail(tester, 's1');
    await tester.tap(find.byKey(const Key('stay-detail-photo-load')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('stay-detail-photo-load')), findsNothing);
    expect(AmaterasuPhotoBudget.blocked, isTrue);
  }, skip: _skip);
}
