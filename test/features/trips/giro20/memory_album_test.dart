// Giro 20, punto 54: l'album di Google Foto si crea, si vede subito nella
// vista Foto, si apre e si modifica; il Diario mostra link e file Drive;
// il link incollato si pulisce (testo con un link, https:// mancante).

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/links/amaterasu_web_link.dart';
import 'package:amaterasutrip/features/trips/memories/models/trip_memory.dart';
import 'package:amaterasutrip/features/trips/memories/providers/trip_memories_provider.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/memories/trip_memories_page.dart';
import 'package:flutter/material.dart';
import 'package:amaterasutrip/features/trips/models/trip.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

import '../sections/support/fake_section_store.dart';

final opened = <Uri>[];

final _trip = Trip(
  id: 't1',
  name: 'PROVA Claude - da cancellare',
  destination: 'Lisbona',
  startDate: DateTime(2027, 4, 10),
  endDate: DateTime(2027, 4, 20),
  currency: 'EUR',
  ownerUid: 'anna',
  memberUids: const ['anna'],
  status: TripStatus.active,
  createdAt: DateTime(2026),
  updatedAt: DateTime(2026),
);

Future<FakeSectionStore<TripMemory>> open(
  WidgetTester tester, {
  List<TripMemory> items = const [],
  double width = 390,
}) async {
  bigWindow(tester, width: width);
  final store = FakeSectionStore<TripMemory>(items: items);
  await tester.pumpWidget(
    sectionsTestApp(
      TripMemoriesPage(
        tripId: 't1',
        today: DateTime(2027, 4, 12),
        launch:
            (
              uri, {
              mode = LaunchMode.platformDefault,
              webOnlyWindowName,
            }) async {
              opened.add(uri);
              return true;
            },
      ),
      overrides: [
        tripMemoriesStoreProvider.overrideWithValue(store),
        tripProvider.overrideWith((ref, id) => Stream.value(_trip)),
      ],
    ),
  );
  await tester.pumpAndSettle();
  return store;
}

const album = TripMemory(
  id: 'a',
  tripId: 't1',
  createdByUid: 'anna',
  kind: TripMemoryKind.album,
  title: 'Lisbona',
  url: 'https://photos.app.goo.gl/abc',
);

final diary = TripMemory(
  id: 'd0',
  tripId: 't1',
  createdByUid: 'anna',
  kind: TripMemoryKind.day,
  date: DateTime(2027, 4, 10),
  text: 'Arrivo',
);

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    opened.clear();
  });

  test('a pasted text with one link keeps the link', () {
    expect(
      AmaterasuWebLink.tidy(
        'Guarda il mio album: https://photos.app.goo.gl/x1.',
      ),
      'https://photos.app.goo.gl/x1',
    );
    expect(
      AmaterasuWebLink.tidy('photos.google.com/share/y'),
      'https://photos.google.com/share/y',
    );
    expect(
      AmaterasuWebLink.tidy('www.icloud.com/sharedalbum/#B0z'),
      'https://www.icloud.com/sharedalbum/#B0z',
    );
    expect(AmaterasuWebLink.tidy('ciao a tutti'), 'ciao a tutti');
    expect(
      AmaterasuWebLink.isValid(AmaterasuWebLink.tidy('ciao a tutti')),
      isFalse,
    );
  });

  if (!amaterasuSectionsV2Enabled) return;

  for (final width in [360.0, 390.0, 1280.0]) {
    testWidgets('Collega un album from Foto, then Foto stays ($width)', (
      tester,
    ) async {
      final store = await open(tester, width: width, items: [diary]);
      await tapKey(tester, 'memory-views-view-photos');
      expect(find.textContaining('Nessun album ancora'), findsOneWidget);
      await tapKey(tester, 'memory-link-album');
      // The form is already on Album.
      expect(find.byKey(const Key('memory-url')), findsOneWidget);
      await reachKey(tester, 'memory-title');
      await tester.enterText(find.byKey(const Key('memory-title')), 'Porto');
      await tester.enterText(
        find.byKey(const Key('memory-url')),
        'Il mio album: https://photos.app.goo.gl/abc',
      );
      await tapKey(tester, 'memory-save');
      final saved = store.created.single;
      expect(saved.kind, TripMemoryKind.album);
      expect(saved.url, 'https://photos.app.goo.gl/abc');
      expect(find.byKey(const Key('memory-link-album')), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('no memories yet: Collega un album is on the page', (
    tester,
  ) async {
    final store = await open(tester);
    await tapKey(tester, 'memory-link-album');
    await reachKey(tester, 'memory-title');
    await tester.enterText(find.byKey(const Key('memory-title')), 'Porto');
    await tester.enterText(
      find.byKey(const Key('memory-url')),
      'photos.app.goo.gl/q',
    );
    await tapKey(tester, 'memory-save');
    expect(store.created.single.url, 'https://photos.app.goo.gl/q');
  });

  testWidgets('a new album from Diario moves the page to Foto', (tester) async {
    await open(tester, items: [diary]);
    expect(find.byKey(const Key('memory-link-album')), findsNothing);
    await tapKey(tester, 'memory-add');
    await tapKey(tester, 'memory-kind-album');
    await reachKey(tester, 'memory-title');
    await tester.enterText(find.byKey(const Key('memory-title')), 'Porto');
    await tester.enterText(
      find.byKey(const Key('memory-url')),
      'photos.google.com/share/x',
    );
    await tapKey(tester, 'memory-save');
    expect(find.byKey(const Key('memory-link-album')), findsOneWidget);
  });

  testWidgets('a wrong album link: error under the field', (tester) async {
    final store = await open(tester, items: [diary]);
    await tapKey(tester, 'memory-views-view-photos');
    await tapKey(tester, 'memory-link-album');
    await tester.enterText(find.byKey(const Key('memory-url')), 'non so');
    await tester.pump();
    expect(find.text('Il link non è valido.'), findsWidgets);
    await tapKey(tester, 'memory-save');
    expect(store.created, isEmpty);
  });

  testWidgets('the album opens and can be changed', (tester) async {
    final store = await open(tester, items: [album]);
    await tapKey(tester, 'memory-views-view-photos');
    expect(find.text('Lisbona'), findsWidgets);
    await tester.tap(find.text("Apri l'album").first);
    await tester.pumpAndSettle();
    expect(opened.single.toString(), 'https://photos.app.goo.gl/abc');
    await tester.tap(find.text('Lisbona').first);
    await tester.pumpAndSettle();
    await tapKey(tester, 'memory-edit-a');
    await reachKey(tester, 'memory-title');
    await tester.enterText(find.byKey(const Key('memory-title')), 'Lisboa');
    await tapKey(tester, 'memory-save');
    expect(store.updated.single.title, 'Lisboa');
  });

  testWidgets('a diary page shows its link and its Drive file', (tester) async {
    await open(
      tester,
      items: [
        TripMemory(
          id: 'd',
          tripId: 't1',
          createdByUid: 'anna',
          kind: TripMemoryKind.day,
          date: DateTime(2027, 4, 11),
          text: 'Tram 28',
          usefulLinks: const [
            'https://www.visitlisboa.com/tram',
            'https://drive.google.com/file/d/abc/view',
          ],
        ),
      ],
    );
    expect(find.textContaining('visitlisboa'), findsWidgets);
    expect(find.textContaining('drive.google.com'), findsWidgets);
  });

  testWidgets('Ricordo di oggi offers Collega un album and keeps the text', (
    tester,
  ) async {
    await open(tester, items: [diary]);
    await tapKey(tester, 'memory-evening');
    await tester.enterText(find.byKey(const Key('evening-text')), 'Sole');
    await tapKey(tester, 'memory-link-album');
    expect(find.byKey(const Key('memory-url')), findsOneWidget);
    await tapKey(tester, 'memory-step-back');
    expect(find.byKey(const Key('memory-url')), findsNothing);
    expect(find.text('Sole'), findsOneWidget);
  });
}
