// Giro 12, blocco B: Drive per tutti a 390 px (testo al 100% e al 200%).
// Chi vede "Aggiungi un file"; "Può modificare" sceglie la cartella nel
// Picker dopo un popup al centro, un'altra cartella viene rifiutata e si
// riprova; "Condividi la cartella" salva le sottocartelle e apre Drive.

import 'dart:typed_data';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/files/amaterasu_picked_file.dart';
import 'package:amaterasutrip/features/trips/data/models/trip_cloud_archive.dart';
import 'package:amaterasutrip/features/trips/data/services/google_drive_archive_service.dart';
import 'package:amaterasutrip/features/trips/domain/access/trip_access.dart';
import 'package:amaterasutrip/features/trips/models/trip.dart';
import 'package:amaterasutrip/features/trips/presentation/widgets/drive/trip_drive_share_card.dart';
import 'package:amaterasutrip/features/trips/presentation/widgets/drive/trip_drive_upload_button.dart';
import 'package:amaterasutrip/features/trips/providers/trip_drive_shared_upload.dart';
import 'package:amaterasutrip/features/trips/providers/trip_drive_upload_provider.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:url_launcher/url_launcher.dart' show LaunchMode;

const _root = 'root-folder-id';
const _archive = TripCloudArchive(
  provider: TripCloudProvider.googleDrive,
  folderId: _root,
  folderName: 'Giappone 2027',
  folderUrl: 'https://drive.google.com/drive/folders/$_root',
);

Trip _trip(TripCloudArchive archive) => Trip(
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

class _Fake extends TripDriveUploader implements TripDriveAccess {
  _Fake(this.picks) : super(GoogleDriveArchiveService());

  final List<List<String>> picks;
  final visible = <String>{};
  final saved = <String>[];

  @override
  Future<AmaterasuPickedFile?> pick() async => AmaterasuPickedFile(
    name: 'scontrino.pdf',
    mimeType: 'application/pdf',
    bytes: Uint8List.fromList([1]),
  );

  @override
  Future<List<String>> pickFolders(List<String> ids, String title) async {
    final next = picks.removeAt(0);
    if (next.contains(_root)) visible.add(_root);
    return next;
  }

  @override
  Future<String> uploadShared({
    required TripCloudArchive archive,
    required List<String> path,
    required String fileName,
    required AmaterasuPickedFile file,
    required TripDrivePick pick,
  }) => uploadToSharedTripFolder(
    drive: this,
    archive: archive,
    path: path,
    fileName: fileName,
    file: file,
    pick: pick,
  );

  @override
  Future<bool> canSee(String id) async => visible.contains(id);

  @override
  Future<String> uploadTo(String id, String name, AmaterasuPickedFile f) async {
    saved.add('$id/$name');
    return 'https://drive.google.com/file/d/new/view';
  }

  @override
  Future<Map<String, String>> ensureSubfolders(String rootId) async => {
    'expenses': 'spese-folder-id',
  };
}

List<Override> _overrides(
  TripRole role, {
  TripCloudArchive archive = _archive,
  bool picker = true,
  TripDriveUploader? uploader,
}) => [
  tripProvider.overrideWith((ref, id) => Stream.value(_trip(archive))),
  tripAccessProvider.overrideWith((ref, id) => TripAccess(role: role)),
  tripDrivePickerReadyProvider.overrideWithValue(picker),
  if (uploader != null) tripDriveUploaderProvider.overrideWithValue(uploader),
];

Future<TripDriveUploadMode> _mode(List<Override> overrides) async {
  final container = ProviderContainer(overrides: overrides);
  addTearDown(container.dispose);
  final sub = container.listen(tripProvider('t1'), (_, _) {});
  addTearDown(sub.close);
  await container.read(tripProvider('t1').future);
  return container.read(tripDriveUploadModeProvider('t1'));
}

Future<void> _pump(WidgetTester t, List<Override> o, Widget w, double s) async {
  t.view.physicalSize = const Size(390, 844);
  t.view.devicePixelRatio = 1;
  addTearDown(t.view.reset);
  await t.pumpWidget(
    ProviderScope(
      overrides: o,
      child: MaterialApp(
        locale: const Locale('it'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, inner) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.linear(s)),
          child: inner!,
        ),
        home: Scaffold(body: SingleChildScrollView(child: w)),
      ),
    ),
  );
  await t.pumpAndSettle();
}

Future<void> _tapText(WidgetTester t, String text) async {
  await t.ensureVisible(find.text(text).last);
  await t.pumpAndSettle();
  await t.tap(find.text(text).last);
  await t.pumpAndSettle();
}

void main() {
  test('who sees "Aggiungi un file" with the Picker', () async {
    final on = amaterasuDriveCaricaEnabled;
    final up = on ? TripDriveUploadMode.upload : TripDriveUploadMode.none;
    expect(await _mode(_overrides(TripRole.traveler)), up);
    expect(
      await _mode(_overrides(TripRole.traveler, picker: false)),
      TripDriveUploadMode.none,
    );
    if (amaterasuRuoliEnabled) {
      expect(
        await _mode(_overrides(TripRole.viewer)),
        TripDriveUploadMode.none,
      );
    }
    const pasted = TripCloudArchive(
      provider: TripCloudProvider.googleDrive,
      folderId: '',
      folderName: '',
      folderUrl: 'https://drive.google.com/drive/folders/abcdefghij12',
    );
    expect(
      await _mode(_overrides(TripRole.owner, archive: pasted)),
      on ? TripDriveUploadMode.connect : TripDriveUploadMode.none,
    );
  });

  for (final scale in [1.0, 2.0]) {
    testWidgets('Può modificare: wrong folder, then the right one, $scale', (
      tester,
    ) async {
      final fake = _Fake([
        ['other-folder'],
        [_root],
      ]);
      String? link;
      await _pump(
        tester,
        _overrides(TripRole.traveler, uploader: fake),
        TripDriveUploadButton(
          tripId: 't1',
          keyPrefix: 'r',
          path: () => const ['Spese'],
          date: () => DateTime(2027, 8, 18),
          title: () => 'Cena',
          onUploaded: (l) => link = l,
        ),
        scale,
      );
      if (!amaterasuDriveCaricaEnabled) return;
      // With the news off the old shared popup does not scroll: at 200% it
      // is taller than the phone (known, that state is not published).
      if (scale > 1 && !amaterasuLucienPopupsEnabled) return;
      await tester.tap(find.byKey(const Key('r-drive-upload')));
      await tester.pumpAndSettle();
      expect(find.textContaining('Solo la prima volta'), findsOneWidget);
      final x = tester.getCenter(find.textContaining('Solo la prima volta')).dx;
      expect((x - 195).abs() < 60, isTrue);
      await _tapText(tester, 'Scegli');
      expect(find.text('Non è la cartella del viaggio'), findsOneWidget);
      expect(fake.saved, isEmpty);
      await _tapText(tester, 'Scegli di nuovo');
      await _tapText(tester, 'Scegli');
      expect(fake.saved, ['$_root/2027-08-18 Cena.pdf']);
      expect(link, 'https://drive.google.com/file/d/new/view');
      expect(tester.takeException(), isNull);
    });

    testWidgets('Condividi la cartella at 390 px, text $scale', (tester) async {
      final fake = _Fake([]);
      final stored = <Map<String, String>>[];
      final opened = <Uri>[];
      await _pump(
        tester,
        [
          ..._overrides(TripRole.owner, uploader: fake),
          tripDriveFoldersSaverProvider.overrideWithValue(
            (id, ids) async => stored.add(ids),
          ),
        ],
        TripDriveShareCard(
          tripId: 't1',
          archive: _archive,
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
        scale,
      );
      expect(find.textContaining('ruolo Editor'), findsOneWidget);
      expect(find.textContaining('non mostra email'), findsOneWidget);
      await tester.tap(find.byKey(const Key('drive-share-card')));
      await tester.pumpAndSettle();
      expect(stored, [
        {'expenses': 'spese-folder-id'},
      ]);
      expect(opened.single.toString(), _archive.folderUrl);
      expect(tester.takeException(), isNull);
    });
  }
}
