// Giro 19: un Drive finto per i test. Registra caricamenti, nomi, spostamenti
// e cestino; i risultati dei caricamenti si scelgono in anticipo.

import 'dart:typed_data';

import 'package:amaterasutrip/core/files/amaterasu_picked_file.dart';
import 'package:amaterasutrip/features/trips/data/services/google_drive_archive_service.dart';
import 'package:amaterasutrip/features/trips/providers/trip_drive_upload_provider.dart';

String driveLink(String id) => 'https://drive.google.com/file/d/$id/view';

class FakeDrive extends TripDriveUploader {
  FakeDrive({List<Object>? uploads})
    : uploads = uploads ?? [],
      super(GoogleDriveArchiveService());

  /// What each upload gives: a link, or an error to throw.
  final List<Object> uploads;
  final sent = <(List<String>, String)>[];
  final files = <String, DriveFileInfo>{};
  final folders = <String, Set<String>>{};
  final renamed = <(String, String, String?, String?)>[];
  final trashed = <String>[];
  var prepared = 0;
  var preloaded = 0;
  Object? infoError;

  @override
  Future<AmaterasuPickedFile?> pick() async => AmaterasuPickedFile(
    name: 'IMG_0042.JPG',
    mimeType: 'image/jpeg',
    bytes: Uint8List.fromList([1, 2, 3]),
  );

  @override
  void preload() => preloaded++;

  @override
  Future<void> prepare() async => prepared++;

  @override
  Future<String> upload({
    required String folderId,
    required List<String> path,
    required String fileName,
    required AmaterasuPickedFile file,
  }) async {
    sent.add((path, fileName));
    final next = uploads.isEmpty
        ? driveLink('FILE${sent.length}0000000')
        : uploads.removeAt(0);
    if (next is Future<String>) return next;
    if (next is String) return next;
    throw next;
  }

  @override
  Future<DriveFileInfo> fileInfo(String fileId) async {
    if (infoError case final e?) throw e;
    return files[fileId]!;
  }

  @override
  Future<Set<String>> fileNamesIn(String folderId) async => {
    ...?folders[folderId],
  };

  @override
  Future<void> updateFile(
    String fileId, {
    required String name,
    String? addParent,
    String? removeParent,
  }) async => renamed.add((fileId, name, addParent, removeParent));

  @override
  Future<void> trash(String fileId) async => trashed.add(fileId);

  @override
  Future<String> folderAt(String rootFolderId, List<String> path) async =>
      'folder:${path.join('/')}';
}
