// Giro 20 (punto 55): "Usa la cartella del Drive" con un Drive finto, a
// 360, 390 e 1280 px. Ogni caso: cartella Google (Ricordi del giorno),
// senza cartella (Organizzatore e altri), solo link, OneDrive, errori di
// Drive, finestra Google chiusa, link già presente, nome dell'album, e il
// modulo che conserva i dati dopo "Collega la cartella".

import 'dart:async';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/data/models/trip_cloud_archive.dart';
import 'package:amaterasutrip/features/trips/data/services/google_drive_archive_service.dart';
import 'package:amaterasutrip/features/trips/data/services/trip_archive_management_service.dart';
import 'package:amaterasutrip/features/trips/domain/access/trip_access.dart';
import 'package:amaterasutrip/features/trips/memories/models/trip_memory.dart';
import 'package:amaterasutrip/features/trips/models/trip.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/memories/editor/trip_memory_editor.dart';
import 'package:amaterasutrip/features/trips/presentation/widgets/drive/trip_drive_folder_link.dart';
import 'package:amaterasutrip/features/trips/presentation/widgets/drive/trip_drive_folder_popups.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/features/trips/sections/editor/trip_section_editor_frame.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

const _google = TripCloudArchive(
  provider: TripCloudProvider.googleDrive,
  folderId: 'root-id',
  folderName: 'PROVA',
  folderUrl: 'https://drive.google.com/drive/folders/root-id',
  subfolderIds: {'memories': 'ricordi-id'},
);

Trip _trip(TripCloudArchive? archive) => Trip(
  id: 't1',
  name: 'PROVA Claude - da cancellare',
  destination: 'Lisbona',
  startDate: DateTime(2027, 8, 10),
  endDate: DateTime(2027, 8, 25),
  currency: 'EUR',
  ownerUid: 'o',
  memberUids: const ['o', 'e'],
  status: TripStatus.active,
  createdAt: DateTime(2026),
  updatedAt: DateTime(2026),
  cloudArchive: archive,
);

class _Linker implements TripDriveFolderLinker {
  final paths = <List<String>>[];
  final failures = <Object>[];
  TripArchiveStatus status = TripArchiveStatus.available;
  int reconnects = 0;

  @override
  Future<String> folderAt(String rootId, List<String> path) async {
    paths.add(path);
    if (failures.isNotEmpty) throw failures.removeAt(0);
    return '${path.last}-id';
  }

  @override
  Future<TripArchiveStatus> check(TripCloudArchive archive) async => status;

  @override
  Future<TripArchiveStatus> reconnect(TripCloudArchive archive) async {
    reconnects++;
    return TripArchiveStatus.available;
  }
}

class _Run {
  final saved = <TripMemory>[];
  final trips = StreamController<Trip>.broadcast();
  late Trip trip;
  int pages = 0;
}

final _diary = TripMemory(
  id: 'm1',
  tripId: 't1',
  createdByUid: 'o',
  kind: TripMemoryKind.day,
  date: DateTime(2027, 8, 18),
  moment: 'Cena al porto',
  usefulLinks: const ['https://example.com/menu'],
);

const _album = TripMemory(
  id: 'a1',
  tripId: 't1',
  createdByUid: 'o',
  kind: TripMemoryKind.album,
  url: '',
);

Future<_Run> _open(
  WidgetTester tester,
  _Linker linker, {
  TripCloudArchive? archive = _google,
  TripRole role = TripRole.owner,
  TripMemory? initial,
  TripCloudArchive? linkedLater,
  double width = 390,
}) async {
  tester.view.physicalSize = Size(width, 1600);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final run = _Run()..trip = _trip(archive);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        tripProvider.overrideWith((ref, id) async* {
          yield run.trip;
          yield* run.trips.stream;
        }),
        tripAccessProvider.overrideWith((ref, id) => TripAccess(role: role)),
        tripDriveFolderLinkerProvider.overrideWithValue(linker),
        tripDriveFolderPageProvider.overrideWithValue((context, tripId) async {
          // "Collega la cartella": the organiser links one and comes back.
          run.pages++;
          if (linkedLater != null) {
            run.trip = _trip(linkedLater);
            run.trips.add(run.trip);
          }
        }),
      ],
      child: MaterialApp(
        locale: const Locale('it'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Consumer(
          builder: (context, ref, _) {
            ref.watch(tripProvider('t1'));
            ref.watch(tripAccessProvider('t1'));
            return Scaffold(
              body: Center(
                child: TextButton(
                  key: const Key('open'),
                  onPressed: () => showTripSectionEditor(
                    context,
                    TripMemoryEditor(
                      tripId: 't1',
                      authorUid: 'o',
                      initial: initial ?? _diary,
                      onSave: (item) async => run.saved.add(item),
                    ),
                  ),
                  child: const Text('apri'),
                ),
              ),
            );
          },
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  await tester.tap(find.byKey(const Key('open')));
  await tester.pumpAndSettle();
  return run;
}

Future<void> _tap(WidgetTester tester, String key) async {
  final finder = find.byKey(Key(key));
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

Future<void> _useFolder(WidgetTester tester, {String prefix = 'memory'}) async {
  if (find.byKey(Key('$prefix-drive-folder')).evaluate().isEmpty) {
    await tester.tap(find.text('Link utili'));
    await tester.pumpAndSettle();
  }
  await _tap(tester, '$prefix-drive-folder');
}

Future<List<String>> _saved(WidgetTester tester, _Run run) async {
  await _tap(tester, 'memory-save');
  return run.saved.single.usefulLinks;
}

void main() {
  // The giro 20 changes are behind the 2.1.0 and preview switches: with
  // them off (check_all) these tests have nothing to check.
  group('giro 20', () {
    if (!amaterasuUsaCartellaEnabled) {
      test('spento: nessun pulsante', () {});
      return;
    }

    test('one name per section, same folder once', () {
      expect(
        tripDriveFolderNameFor(const ['Ricordi', '2027-08-18'], _google),
        'Ricordi',
      );
      expect(tripDriveFolderNameFor(const [], _google), 'PROVA');
      expect(
        tripDriveFolderLink('x1', 'Ricordi'),
        'https://drive.google.com/drive/folders/x1#Ricordi',
      );
      expect(
        tripDriveFolderAlready(const [
          'https://drive.google.com/drive/folders/x1234567890',
        ], 'https://drive.google.com/drive/folders/x1234567890#Ricordi'),
        isTrue,
      );
    });

    for (final width in [360.0, 390.0, 1280.0]) {
      testWidgets('Google folder: the day of Ricordi, readable ($width)', (
        tester,
      ) async {
        final linker = _Linker();
        final run = await _open(tester, linker, width: width);
        await _useFolder(tester);
        expect(linker.paths.single, ['Ricordi', '2027-08-18']);
        expect(find.text('Cartella Drive · Ricordi'), findsOneWidget);
        expect(
          find.text(
            'Gli altri la aprono solo se la cartella è condivisa con loro.',
          ),
          findsWidgets,
        );
        expect(tester.takeException(), isNull);
        final links = await _saved(tester, run);
        expect(
          links.last,
          'https://drive.google.com/drive/folders/2027-08-18-id#Ricordi',
        );
      });

      testWidgets('no folder, organiser: link it, the form keeps its data '
          '($width)', (tester) async {
        final linker = _Linker();
        final run = await _open(
          tester,
          linker,
          archive: null,
          linkedLater: _google,
          width: width,
        );
        await tester.tap(find.text('Diario del giorno'));
        await tester.pumpAndSettle();
        await tester.enterText(find.byKey(const Key('memory-moment')), 'Fado');
        await _useFolder(tester);
        expect(
          find.text('Questo viaggio non ha ancora una cartella Drive.'),
          findsOneWidget,
        );
        expect(find.byKey(const Key('drive-problem-paste')), findsOneWidget);
        expect(find.byKey(const Key('drive-problem-cancel')), findsOneWidget);
        await _tap(tester, 'drive-problem-connect');
        expect(run.pages, 1);
        expect(find.text('Cartella Drive · Ricordi'), findsOneWidget);
        expect(find.text('Fado'), findsOneWidget);
        await _tap(tester, 'memory-save');
        expect(run.saved.single.moment, 'Fado');
        expect(tester.takeException(), isNull);
      });
    }

    testWidgets('no folder, other traveller: ask the organiser', (
      tester,
    ) async {
      await _open(tester, _Linker(), archive: null, role: TripRole.traveler);
      await _useFolder(tester);
      expect(
        find.text("Chiedi all'Organizzatore di collegare la cartella Drive."),
        findsOneWidget,
      );
      expect(find.byKey(const Key('drive-problem-connect')), findsNothing);
      await _tap(tester, 'drive-problem-paste');
      expect(find.text('Cartella Drive · Ricordi'), findsNothing);
    });

    testWidgets('a folder that is only a link: that link', (tester) async {
      final linker = _Linker();
      final run = await _open(
        tester,
        linker,
        archive: const TripCloudArchive(
          provider: TripCloudProvider.googleDrive,
          folderId: '',
          folderName: 'PROVA',
          folderUrl: 'https://drive.google.com/drive/folders/pasted-id',
        ),
      );
      await _useFolder(tester);
      expect(linker.paths, isEmpty);
      expect(find.text('Cartella Drive · PROVA'), findsOneWidget);
      final links = await _saved(tester, run);
      expect(
        links.last,
        startsWith('https://drive.google.com/drive/folders/pasted-id'),
      );
    });

    testWidgets('a folder on OneDrive: its link', (tester) async {
      final run = await _open(
        tester,
        _Linker(),
        archive: const TripCloudArchive(
          provider: TripCloudProvider.oneDrive,
          folderId: '',
          folderName: 'Viaggio',
          folderUrl: 'https://1drv.ms/f/s!abc',
        ),
      );
      await _useFolder(tester);
      final links = await _saved(tester, run);
      expect(links.last, 'https://1drv.ms/f/s!abc');
    });

    final errors = {
      TripArchiveStatus.authorizationRequired: (
        'Google chiede di nuovo il permesso',
        'drive-problem-reconnect',
      ),
      TripArchiveStatus.inaccessible: (
        'Questo account Google non apre la cartella',
        'drive-problem-reconnect',
      ),
      TripArchiveStatus.notFound: (
        'Cartella eliminata o non trovata',
        'drive-problem-connect',
      ),
      TripArchiveStatus.insufficientSpace: (
        'Lo spazio su Google Drive è finito',
        'drive-problem-retry',
      ),
      TripArchiveStatus.networkUnavailable: (
        'Non controllata: manca la rete',
        'drive-problem-retry',
      ),
    };
    for (final MapEntry(key: status, value: (text, button)) in errors.entries) {
      testWidgets('Drive says ${status.name}: its text and $button', (
        tester,
      ) async {
        final linker = _Linker()
          ..failures.add(StateError('drive'))
          ..status = status;
        final run = await _open(tester, linker);
        await _useFolder(tester);
        expect(find.textContaining(text), findsOneWidget);
        await _tap(tester, button);
        if (status == TripArchiveStatus.authorizationRequired ||
            status == TripArchiveStatus.inaccessible) {
          expect(linker.reconnects, 1);
        }
        if (status == TripArchiveStatus.notFound) expect(run.pages, 1);
        // Tried again, and this time the folder is there.
        expect(find.text('Cartella Drive · Ricordi'), findsOneWidget);
      });
    }

    testWidgets('the Google window closed: say it, Riprova', (tester) async {
      final linker = _Linker()
        ..failures.add(
          const GoogleDriveArchiveException(
            GoogleDriveArchiveError.authorizationDenied,
          ),
        );
      await _open(tester, linker);
      await _useFolder(tester);
      expect(
        find.textContaining('La finestra di Google si è chiusa'),
        findsOneWidget,
      );
      await _tap(tester, 'drive-problem-retry');
      expect(find.text('Cartella Drive · Ricordi'), findsOneWidget);
    });

    testWidgets('the same folder is not added twice', (tester) async {
      final run = await _open(tester, _Linker());
      await _useFolder(tester);
      await _useFolder(tester);
      expect(find.text('Questa cartella è già tra i link.'), findsOneWidget);
      final links = await _saved(tester, run);
      expect(links.where((l) => l.contains('#Ricordi')), hasLength(1));
    });

    testWidgets('album: the Ricordi folder and "Foto del viaggio"', (
      tester,
    ) async {
      final linker = _Linker();
      final run = await _open(tester, linker, initial: _album);
      if (find
          .byKey(const Key('memory-album-drive-folder'))
          .evaluate()
          .isEmpty) {
        await tester.tap(find.text('Album').first);
        await tester.pumpAndSettle();
      }
      await _tap(tester, 'memory-album-drive-folder');
      expect(linker.paths.single, ['Ricordi']);
      expect(find.text('Cartella Drive · Ricordi'), findsOneWidget);
      await _tap(tester, 'memory-save');
      expect(run.saved.single.title, 'Foto del viaggio');
      expect(
        run.saved.single.url,
        'https://drive.google.com/drive/folders/Ricordi-id#Ricordi',
      );
    });

    testWidgets('Solo lettura: no button', (tester) async {
      await _open(tester, _Linker(), role: TripRole.viewer);
      if (find.text('Link utili').evaluate().isNotEmpty) {
        await tester.tap(find.text('Link utili'));
        await tester.pumpAndSettle();
      }
      expect(find.byKey(const Key('memory-drive-folder')), findsNothing);
    });

    testWidgets("Aggiungi un file without a folder: shown, says why", (
      tester,
    ) async {
      await _open(tester, _Linker(), archive: null);
      if (find.byKey(const Key("memory-drive-missing")).evaluate().isEmpty) {
        await tester.tap(find.text("Link utili"));
        await tester.pumpAndSettle();
      }
      if (!amaterasuDriveCaricaEnabled) return;
      await _tap(tester, "memory-drive-missing");
      expect(
        find.text("Questo viaggio non ha ancora una cartella Drive."),
        findsOneWidget,
      );
      await _tap(tester, "drive-problem-cancel");
      expect(find.byKey(const Key("drive-problem-card")), findsNothing);
    });
  }, skip: !(amaterasu210 && amaterasuPreview));
}
