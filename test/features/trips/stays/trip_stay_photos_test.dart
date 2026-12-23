// Test automatici delle foto degli alloggi con le regole di costo
// (30/11/2026): nessuna richiesta all'apertura della lista, UNA foto al
// tocco di "Mostra foto" ricordata per la sessione, visore con l'autore,
// al primo errore resta l'icona e non si riprova.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/hotels/trip_hotels_page.dart';
import 'package:amaterasutrip/core/places/amaterasu_photo_budget.dart';
import 'package:amaterasutrip/core/places/amaterasu_place_info.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/fake_trip_stays.dart';
import '../../../support/amaterasu_steps.dart';

const _photos = [
  AmaterasuPlacePhoto(
    url: 'https://p/1',
    authors: [AmaterasuPhotoAuthor(name: 'Aiko')],
  ),
  AmaterasuPlacePhoto(
    url: 'https://p/2',
    authors: [AmaterasuPhotoAuthor(name: 'Ben')],
  ),
  AmaterasuPlacePhoto(url: 'https://p/3'),
];

class _ThrowingInfo extends FakePlaceInfo {
  @override
  Future<List<AmaterasuPlacePhoto>> photos(
    String placeId, {
    required String languageCode,
  }) async => throw StateError('quota');
}

void main() {
  setUp(AmaterasuPhotoBudget.reset);

  // Solo interfaccia di prima: dal giro 9 (blocco C,
  // amaterasuPannelliMappaEnabled) senza foto non c'è il riquadro vuoto e
  // sulla card corta non c'è 'Mostra foto'. Le regole di costo (nessuna
  // richiesta all'apertura, una al tocco, ricordata, niente secondo
  // tentativo) sono provate sulla scheda in trip_stays_v2_test.dart.
  testWidgets(
    'without a Google place there is a placeholder and no request',
    (tester) async {
      final info = FakePlaceInfo(photosResult: _photos);
      await tester.pumpWidget(
        staysTestApp(
          const TripHotelsPage(tripId: 't1'),
          stays: [testStay('s1')],
          repository: FakeTripStaysRepository(),
          placeInfo: info,
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('stay-photo-placeholder')), findsOneWidget);
      expect(info.photoCalls, isEmpty);
    },
    skip: amaterasuPannelliMappaEnabled,
  );

  // Solo interfaccia di prima: dal giro 9 (blocco C,
  // amaterasuPannelliMappaEnabled) senza foto non c'è il riquadro vuoto e
  // sulla card corta non c'è 'Mostra foto'. Le regole di costo (nessuna
  // richiesta all'apertura, una al tocco, ricordata, niente secondo
  // tentativo) sono provate sulla scheda in trip_stays_v2_test.dart.
  testWidgets(
    'one photo only on tap; viewer with its author; no new request',
    (tester) async {
      final info = FakePlaceInfo(photosResult: _photos);
      Future<void> open() async {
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

      await open();
      // Opening the list asks nothing.
      expect(info.photoCalls, isEmpty);
      expect(find.byKey(const Key('stay-photo-placeholder')), findsOneWidget);
      await reachKey(tester, 'stay-photo-load');
      await tester.tap(find.byKey(const Key('stay-photo-load')));
      await tester.pumpAndSettle();
      expect(info.photoCalls, ['ChIJ1']);
      expect(find.byKey(const Key('stay-photos')), findsOneWidget);
      expect(find.byKey(const Key('stay-photo-count')), findsNothing);
      expect(find.text('Google Maps'), findsOneWidget);
      await reachKey(tester, 'stay-photos');
      await tester.tap(find.byKey(const Key('stay-photos')));
      await tester.pumpAndSettle();
      expect(find.text('Aiko'), findsOneWidget);
      expect(find.byKey(const Key('stay-photo-next')), findsNothing);
      await reachKey(tester, 'stay-photo-close');
      await tester.tap(find.byKey(const Key('stay-photo-close')));
      await tester.pumpAndSettle();
      // Opening again shows the remembered photo without asking Google.
      await open();
      expect(find.byKey(const Key('stay-photos')), findsOneWidget);
      expect(info.photoCalls, ['ChIJ1']);
    },
    skip: amaterasuPannelliMappaEnabled,
  );

  // Solo interfaccia di prima: dal giro 9 (blocco C,
  // amaterasuPannelliMappaEnabled) senza foto non c'è il riquadro vuoto e
  // sulla card corta non c'è 'Mostra foto'. Le regole di costo (nessuna
  // richiesta all'apertura, una al tocco, ricordata, niente secondo
  // tentativo) sono provate sulla scheda in trip_stays_v2_test.dart.
  testWidgets(
    'a failed request: icon, and no more photos this session',
    (tester) async {
      await tester.pumpWidget(
        staysTestApp(
          const TripHotelsPage(tripId: 't1'),
          stays: [testStay('s1', placeId: 'ChIJ1')],
          repository: FakeTripStaysRepository(),
          placeInfo: _ThrowingInfo(),
        ),
      );
      await tester.pumpAndSettle();
      await reachKey(tester, 'stay-photo-load');
      await tester.tap(find.byKey(const Key('stay-photo-load')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('stay-photo-placeholder')), findsOneWidget);
      // Quota exhausted: no button, no retry.
      expect(find.byKey(const Key('stay-photo-load')), findsNothing);
      expect(AmaterasuPhotoBudget.blocked, isTrue);
    },
    skip: amaterasuPannelliMappaEnabled,
  );

  for (final (width, height) in [(1000.0, 220.0), (360.0, 160.0)]) {
    // Solo interfaccia di prima: dal giro 9 (blocco C,
    // amaterasuPannelliMappaEnabled) senza foto non c'è il riquadro vuoto e
    // sulla card corta non c'è 'Mostra foto'. Le regole di costo (nessuna
    // richiesta all'apertura, una al tocco, ricordata, niente secondo
    // tentativo) sono provate sulla scheda in trip_stays_v2_test.dart.
    testWidgets(
      'photo on top, $height high at width $width',
      (tester) async {
        tester.view.physicalSize = Size(width, 2000);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        await tester.pumpWidget(
          staysTestApp(
            const TripHotelsPage(tripId: 't1'),
            stays: [testStay('s1')],
            repository: FakeTripStaysRepository(),
          ),
        );
        await tester.pumpAndSettle();
        final photo = find.byKey(const Key('stay-photo-placeholder'));
        expect(tester.getSize(photo).height, height);
        expect(
          tester.getTopLeft(photo).dy,
          lessThan(tester.getTopLeft(find.text('Hotel Kyoto')).dy),
        );
        expect(tester.takeException(), isNull);
      },
      skip: amaterasuPannelliMappaEnabled,
    );
  }

  testWidgets('a list of 12 stays asks no photo', (tester) async {
    final info = FakePlaceInfo(photosResult: _photos);
    await tester.pumpWidget(
      staysTestApp(
        const TripHotelsPage(tripId: 't1'),
        stays: [
          for (var i = 0; i < 12; i++)
            testStay(
              's$i',
              name: 'Hotel $i',
              day: 1 + i,
              nights: 1,
              placeId: 'p$i',
            ),
        ],
        repository: FakeTripStaysRepository(),
        placeInfo: info,
      ),
    );
    await tester.pumpAndSettle();
    expect(info.photoCalls, isEmpty);
  });
}
