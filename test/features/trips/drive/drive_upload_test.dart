// Blocco H (2.1.0): caricare un file nella cartella Drive del viaggio. Nome
// chiaro del file, una cartella sola anche con due caricamenti insieme, chi
// vede il pulsante, popup "Riprova" / "Incolla un link" e prova a 390 px.

import 'dart:async';
import 'dart:typed_data';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/files/amaterasu_picked_file.dart';
import 'package:amaterasutrip/core/links/amaterasu_links_field.dart';
import 'package:amaterasutrip/features/trips/data/models/trip_cloud_archive.dart';
import 'package:amaterasutrip/features/trips/data/services/drive_folder_lock.dart';
import 'package:amaterasutrip/features/trips/data/services/drive_upload_naming.dart';
import 'package:amaterasutrip/features/trips/data/services/google_drive_archive_service.dart';
import 'package:amaterasutrip/features/trips/domain/access/trip_access.dart';
import 'package:amaterasutrip/features/trips/models/trip.dart';
import 'package:amaterasutrip/features/trips/presentation/widgets/drive/trip_drive_upload_button.dart';
import 'package:amaterasutrip/features/trips/providers/trip_drive_upload_provider.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';

import '../../../screenshots/screenshot_kit.dart';

Trip _trip({TripCloudArchive? archive}) => Trip(
  id: 't1',
  name: 'Giappone',
  destination: 'Giappone',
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

const _made = TripCloudArchive(
  provider: TripCloudProvider.googleDrive,
  folderId: 'root-id',
  folderName: 'Giappone 2027',
  folderUrl: 'https://drive.google.com/drive/folders/root-id',
);

class _FakeUploader extends TripDriveUploader {
  _FakeUploader(this.results) : super(GoogleDriveArchiveService());

  final List<Object> results;
  final calls = <(List<String>, String)>[];

  @override
  Future<AmaterasuPickedFile?> pick() async => AmaterasuPickedFile(
    name: 'IMG_0042.JPG',
    mimeType: 'image/jpeg',
    bytes: Uint8List.fromList([1, 2, 3]),
  );

  @override
  Future<String> upload({
    required String folderId,
    required List<String> path,
    required String fileName,
    required AmaterasuPickedFile file,
  }) async {
    calls.add((path, fileName));
    final next = results.removeAt(0);
    if (next is String) return next;
    throw next;
  }
}

List<Override> _overrides({
  TripRole role = TripRole.owner,
  TripCloudArchive? archive = _made,
  TripDriveUploader? uploader,
}) => [
  tripProvider.overrideWith((ref, id) => Stream.value(_trip(archive: archive))),
  tripAccessProvider.overrideWith((ref, id) => TripAccess(role: role)),
  if (uploader != null) tripDriveUploaderProvider.overrideWithValue(uploader),
];

Widget _app(List<Override> overrides, Widget child, {double scale = 1}) =>
    ProviderScope(
      overrides: overrides,
      child: MaterialApp(
        locale: const Locale('it'),
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, inner) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.linear(scale)),
          child: inner!,
        ),
        home: Scaffold(body: SingleChildScrollView(child: child)),
      ),
    );

Future<TripDriveUploadMode> _mode(List<Override> overrides) async {
  final container = ProviderContainer(overrides: overrides);
  addTearDown(container.dispose);
  final sub = container.listen(tripProvider('t1'), (_, _) {});
  addTearDown(sub.close);
  await container.read(tripProvider('t1').future);
  return container.read(tripDriveUploadModeProvider('t1'));
}

void main() {
  test('clear file name: date, title, extension', () {
    final day = DateTime(2027, 8, 18);
    String name(String title, [String original = 'IMG_1.JPG']) => driveFileName(
      date: day,
      title: title,
      originalName: original,
      extension: '.jpg',
    );
    expect(name('Cena Osaka'), '2027-08-18 Cena Osaka.jpg');
    expect(name('  Treno: Tokyo/Kyoto? '), '2027-08-18 Treno Tokyo Kyoto.jpg');
    expect(name(''), '2027-08-18 IMG_1.jpg');
    expect(name('', '.jpg'), '2027-08-18.jpg');
    expect(driveDayName(DateTime(2027, 1, 5)), '2027-01-05');
  });

  test('two uploads together: one folder only', () async {
    final lock = DriveFolderLock();
    var searches = 0;
    final gate = Completer<String>();
    Future<String> find() {
      searches++;
      return gate.future;
    }

    final a = lock.folderId('root', 'Spese', find);
    final b = lock.folderId('root', 'Spese', find);
    gate.complete('spese-id');
    expect(await a, 'spese-id');
    expect(await b, 'spese-id');
    // The saved id comes first, before searching by name.
    expect(await lock.folderId('root', 'Spese', find), 'spese-id');
    expect(searches, 1);
  });

  test('the uploaded link goes in the first empty row', () {
    final draft = AmaterasuLinksDraft(const []);
    addTearDown(draft.dispose);
    expect(draft.put('https://drive.google.com/file/d/1/view'), isTrue);
    expect(draft.links, ['https://drive.google.com/file/d/1/view']);
    expect(draft.put('https://drive.google.com/file/d/2/view'), isTrue);
    expect(draft.links.length, 2);
  });

  test('who can upload', () async {
    final on = amaterasuDriveCaricaEnabled;
    TripDriveUploadMode when(bool ok) =>
        ok ? TripDriveUploadMode.upload : TripDriveUploadMode.none;
    expect(await _mode(_overrides()), when(on));
    // Other travellers keep "Incolla un link" (H3 not proven).
    expect(
      await _mode(_overrides(role: TripRole.traveler)),
      TripDriveUploadMode.none,
    );
    expect(await _mode(_overrides(archive: null)), TripDriveUploadMode.none);
    const pasted = TripCloudArchive(
      provider: TripCloudProvider.googleDrive,
      folderId: '',
      folderName: '',
      folderUrl: 'https://drive.google.com/drive/folders/x',
    );
    expect(
      await _mode(_overrides(archive: pasted)),
      on ? TripDriveUploadMode.linkOnce : TripDriveUploadMode.none,
    );
  });

  for (final scale in [1.0, 2.0]) {
    testWidgets('upload, failure popup, retry at 390 px, text x$scale', (
      tester,
    ) async {
      await screenshotFonts();
      tester.view.physicalSize = const Size(390, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final uploader = _FakeUploader([
        StateError('offline'),
        'https://drive.google.com/file/d/42/view',
      ]);
      String? link;
      await tester.pumpWidget(
        _app(
          _overrides(uploader: uploader),
          TripDriveUploadButton(
            tripId: 't1',
            keyPrefix: 'spese-v2-receipt',
            path: () => const ['Spese'],
            date: () => DateTime(2027, 8, 18),
            title: () => 'Cena Osaka',
            onUploaded: (l) => link = l,
          ),
          scale: scale,
        ),
      );
      await tester.pumpAndSettle();
      const button = Key('spese-v2-receipt-drive-upload');
      if (!amaterasuDriveCaricaEnabled) {
        expect(find.byKey(button), findsNothing);
        return;
      }
      await tester.tap(find.byKey(button));
      await tester.pumpAndSettle();
      // Failure: centred popup with "Riprova" and "Incolla un link".
      expect(find.text('Riprova'), findsOneWidget);
      expect(find.text('Incolla un link'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.tap(
        find.byKey(const Key('spese-v2-receipt-drive-failed-ok')),
      );
      await tester.pumpAndSettle();
      expect(link, 'https://drive.google.com/file/d/42/view');
      expect(uploader.calls.last.$1, ['Spese']);
      expect(uploader.calls.last.$2, '2027-08-18 Cena Osaka.jpg');
      expect(uploader.calls.length, 2);
      expect(tester.takeException(), isNull);
    });
  }
}
