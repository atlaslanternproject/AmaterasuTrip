// Giro 19 (2.1.6): il nome nel Drive segue la voce. Solo i nomi dati
// dall'app (o, per i file di prima, quello fatto con titolo e data di prima),
// nomi doppi con " (2)", spostamento tra Ricordi/<giorno> per
// l'Organizzatore e nessun cambio se Google dice di no.

import 'package:amaterasutrip/features/trips/data/services/drive_upload_naming.dart';
import 'package:amaterasutrip/features/trips/data/services/google_drive_archive_service.dart';
import 'package:amaterasutrip/features/trips/presentation/widgets/drive/trip_drive_rename.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/fake_drive.dart';

final _before = (
  title: 'Cena',
  date: DateTime(2027, 8, 18),
  path: const ['Ricordi', '2027-08-18'],
);
final _after = (
  title: 'Cena Osaka',
  date: DateTime(2027, 8, 18),
  path: const ['Ricordi', '2027-08-18'],
);

void main() {
  test('file id, extension, free name, when renaming is allowed', () {
    expect(driveFileIdOf(driveLink('ABCDEFGHIJ12')), 'ABCDEFGHIJ12');
    expect(
      driveFileIdOf('https://drive.google.com/open?id=ABCDEFGHIJ12'),
      'ABCDEFGHIJ12',
    );
    expect(
      driveFileIdOf('https://example.com/file/d/ABCDEFGHIJ12/view'),
      isNull,
    );
    expect(driveExtensionOf('2027-08-18 Cena.jpg'), '.jpg');
    expect(driveUniqueName('a.jpg', {}), 'a.jpg');
    expect(driveUniqueName('a.jpg', {'a.jpg'}), 'a (2).jpg');
    expect(driveUniqueName('a.jpg', {'a.jpg', 'a (2).jpg'}), 'a (3).jpg');
    expect(
      driveMayRename(current: 'x.jpg', appName: 'x.jpg', oldComputed: 'y'),
      isTrue,
    );
    // Renamed by hand in Drive: it stays.
    expect(
      driveMayRename(current: 'mia.jpg', appName: 'x.jpg', oldComputed: 'x'),
      isFalse,
    );
    // Uploaded before giro 19 (no app name): only the computed name.
    expect(
      driveMayRename(current: 'x.jpg', appName: null, oldComputed: 'x.jpg'),
      isTrue,
    );
    expect(
      driveMayRename(current: 'IMG.jpg', appName: null, oldComputed: 'x.jpg'),
      isFalse,
    );
  });

  test(
    'app name follows the new title; hand name and other links stay',
    () async {
      final drive = FakeDrive()
        ..files['APPFILE0001'] = const DriveFileInfo(
          id: 'APPFILE0001',
          name: '2027-08-18 Cena.jpg',
          appName: '2027-08-18 Cena.jpg',
          parents: ['day'],
        )
        ..files['HANDFILE001'] = const DriveFileInfo(
          id: 'HANDFILE001',
          name: 'la mia cena.jpg',
          appName: '2027-08-18 Cena.jpg',
          parents: ['day'],
        )
        ..files['OLDFILE0001'] = const DriveFileInfo(
          id: 'OLDFILE0001',
          name: '2027-08-18 Cena.pdf',
          parents: ['day'],
        )
        ..folders['day'] = {'2027-08-18 Cena Osaka.jpg'};
      final result = await tripDriveRenameFiles(
        uploader: drive,
        links: [
          driveLink('APPFILE0001'),
          driveLink('HANDFILE001'),
          driveLink('OLDFILE0001'),
          'https://example.com/menu',
        ],
        before: _before,
        after: _after,
      );
      expect(result, TripDriveRenameResult.done);
      expect(drive.renamed, [
        // The same name is already there: " (2)".
        ('APPFILE0001', '2027-08-18 Cena Osaka (2).jpg', null, null),
        ('OLDFILE0001', '2027-08-18 Cena Osaka.pdf', null, null),
      ]);
    },
  );

  test('Ricordi, new day: the organiser moves the file too', () async {
    final drive = FakeDrive()
      ..files['APPFILE0001'] = const DriveFileInfo(
        id: 'APPFILE0001',
        name: '2027-08-18 Cena.jpg',
        appName: '2027-08-18 Cena.jpg',
        parents: ['folder:Ricordi/2027-08-18'],
      );
    final later = (
      title: 'Cena',
      date: DateTime(2027, 8, 19),
      path: const ['Ricordi', '2027-08-19'],
    );
    await tripDriveRenameFiles(
      uploader: drive,
      links: [driveLink('APPFILE0001')],
      before: _before,
      after: later,
      rootFolderId: 'root',
    );
    expect(drive.renamed.single, (
      'APPFILE0001',
      '2027-08-19 Cena.jpg',
      'folder:Ricordi/2027-08-19',
      'folder:Ricordi/2027-08-18',
    ));
    // Without the organiser's root: only the name.
    drive.renamed.clear();
    await tripDriveRenameFiles(
      uploader: drive,
      links: [driveLink('APPFILE0001')],
      before: _before,
      after: later,
    );
    expect(drive.renamed.single.$3, isNull);
  });

  test('Google says no (403, 404): the old name stays', () async {
    final drive = FakeDrive()..infoError = Exception('403');
    final result = await tripDriveRenameFiles(
      uploader: drive,
      links: [driveLink('APPFILE0001')],
      before: _before,
      after: _after,
    );
    expect(result, TripDriveRenameResult.kept);
    expect(drive.renamed, isEmpty);
  });
}
