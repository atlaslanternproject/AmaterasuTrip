// Giro 12, blocco B: caricare per chi non ha creato la cartella. Prima la
// sottocartella salvata, poi la cartella del viaggio; il Picker solo se
// l'app non vede niente; un'altra cartella viene rifiutata; mai cartelle
// nuove (niente doppioni). Più gli id salvati nel viaggio e nei link.

import 'dart:typed_data';

import 'package:amaterasutrip/core/files/amaterasu_picked_file.dart';
import 'package:amaterasutrip/features/trips/data/models/trip_cloud_archive.dart';
import 'package:amaterasutrip/features/trips/presentation/widgets/drive/trip_drive_shared_flow.dart';
import 'package:amaterasutrip/features/trips/providers/trip_drive_shared_upload.dart';
import 'package:flutter_test/flutter_test.dart';

const _root = 'root-folder-id';
const _spese = 'spese-folder-id';

const _archive = TripCloudArchive(
  provider: TripCloudProvider.googleDrive,
  folderId: _root,
  folderName: 'Giappone 2027',
  subfolderIds: {'expenses': _spese, 'memories': 'ricordi-folder-id'},
);

final _file = AmaterasuPickedFile(
  name: 'scontrino.pdf',
  mimeType: 'application/pdf',
  bytes: Uint8List.fromList([1]),
);

class _Drive implements TripDriveAccess {
  _Drive(this.visible);

  final Set<String> visible;
  final uploads = <String>[];

  @override
  Future<bool> canSee(String folderId) async => visible.contains(folderId);

  @override
  Future<String> uploadTo(
    String folderId,
    String fileName,
    AmaterasuPickedFile file,
  ) async {
    uploads.add('$folderId/$fileName');
    return 'https://drive.google.com/file/d/new/view';
  }
}

Future<String> _upload(
  _Drive drive, {
  List<String> path = const ['Spese'],
  Future<List<String>> Function(List<String>)? pick,
}) => uploadToSharedTripFolder(
  drive: drive,
  archive: _archive,
  path: path,
  fileName: 'x.pdf',
  file: _file,
  pick: pick ?? (_) async => fail('no Picker expected'),
);

void main() {
  test('the saved subfolder first, no Picker', () async {
    final drive = _Drive({_root, _spese});
    await _upload(drive);
    expect(drive.uploads, ['$_spese/x.pdf']);
  });

  test('only the trip folder visible: the file goes there', () async {
    final drive = _Drive({_root});
    await _upload(drive);
    expect(drive.uploads, ['$_root/x.pdf']);
  });

  test('Ricordi/<day> goes into Ricordi, never a new day folder', () async {
    final drive = _Drive({_root, 'ricordi-folder-id'});
    await _upload(drive, path: const ['Ricordi', '2027-08-18']);
    expect(drive.uploads, ['ricordi-folder-id/x.pdf']);
  });

  test('nothing visible: the Picker once, on the trip folders', () async {
    final drive = _Drive({});
    List<String>? asked;
    await _upload(
      drive,
      pick: (ids) async {
        asked = ids;
        drive.visible.addAll([_root, _spese]);
        return [_root, _spese];
      },
    );
    expect(asked, [_root, _spese, 'ricordi-folder-id']);
    expect(drive.uploads, ['$_spese/x.pdf']);
  });

  test('another folder chosen: refused, nothing uploaded', () async {
    final drive = _Drive({});
    await expectLater(
      _upload(drive, pick: (_) async => ['some-other-folder']),
      throwsA(isA<DriveWrongFolder>()),
    );
    expect(drive.uploads, isEmpty);
  });

  test('Picker closed: cancelled, nothing uploaded', () async {
    final drive = _Drive({});
    await expectLater(
      _upload(drive, pick: (_) async => []),
      throwsA(isA<DrivePickCancelled>()),
    );
    expect(drive.uploads, isEmpty);
  });

  test('roles, saved ids and folder links', () {
    expect(driveRoleOf(const ['Spese']), 'expenses');
    expect(driveRoleOf(const ['Prenotazioni']), 'bookings');
    expect(driveRoleOf(const ['Altro']), isNull);
    final read = TripCloudArchive.fromMap({
      'provider': 'google_drive',
      'folderId': _root,
      'folderName': 'G',
      'subfolderIds': {'expenses': _spese, 'bad': 3},
    });
    expect(read.subfolderIds, {'expenses': _spese});
    expect(read.toMap().containsKey('subfolderIds'), isFalse);
    expect(
      driveFolderIdOf('https://drive.google.com/drive/folders/abcdefghij12?x'),
      'abcdefghij12',
    );
    expect(driveFolderIdOf('https://example.com'), isNull);
  });
}
