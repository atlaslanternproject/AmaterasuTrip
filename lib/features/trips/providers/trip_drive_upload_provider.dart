// Blocco H (2.1.0): chi può caricare un file nella cartella Drive del
// viaggio. L'Organizzatore con la cartella creata dall'app (id salvato);
// con la cartella solo come link: "Collega la cartella" (giro 12, H4, con il
// Picker) o, senza Picker, il testo di prima. Giro 12 (H3): con il Picker
// anche chi è in "Può modificare"; Solo lettura mai. Giro 19: anche
// rinominare, spostare e mettere nel cestino i file caricati.

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/files/amaterasu_pick_file.dart';
import 'package:amaterasutrip/core/files/amaterasu_picked_file.dart';

import '../data/models/trip_cloud_archive.dart';
import '../data/services/drive_picker.dart';
import '../data/services/drive_web_authorization.dart';
import '../data/services/google_drive_archive_service.dart';
import '../domain/access/trip_permission_table.dart';
import 'trip_drive_shared_upload.dart';
import 'trip_cloud_archive_provider.dart';
import 'trip_provider.dart';

enum TripDriveUploadMode { none, upload, linkOnce, connect }

/// Giro 12 (B): the Picker key and project number are in this build.
final tripDrivePickerReadyProvider = Provider<bool>(
  (ref) => amaterasuDrivePerTuttiEnabled && drivePickerConfigured,
);

final tripDriveUploadModeProvider =
    Provider.family<TripDriveUploadMode, String>((ref, tripId) {
      if (!amaterasuDriveCaricaEnabled) return TripDriveUploadMode.none;
      final access = ref.watch(tripAccessProvider(tripId));
      final archive = ref
          .watch(tripProvider(tripId))
          .asData
          ?.value
          ?.cloudArchive;
      if (access == null || archive == null) return TripDriveUploadMode.none;
      final picker = ref.watch(tripDrivePickerReadyProvider);
      final made =
          archive.provider == TripCloudProvider.googleDrive &&
          archive.folderId.trim().isNotEmpty;
      if (!access.isOwner) {
        // H3: "Può modificare" with the Picker; never Read only.
        return picker && made && access.canDo(TripAction.addEdit)
            ? TripDriveUploadMode.upload
            : TripDriveUploadMode.none;
      }
      if (made) return TripDriveUploadMode.upload;
      if ((archive.folderUrl ?? '').trim().isEmpty) {
        return TripDriveUploadMode.none;
      }
      return picker
          ? TripDriveUploadMode.connect
          : TripDriveUploadMode.linkOnce;
    });

/// Picks a file and sends it to Drive; replaced by a fake in the tests.
class TripDriveUploader {
  TripDriveUploader(this._service);

  final GoogleDriveArchiveService _service;

  Future<AmaterasuPickedFile?> pick() => amaterasuPickFile();

  Future<String> upload({
    required String folderId,
    required List<String> path,
    required String fileName,
    required AmaterasuPickedFile file,
  }) => _service.uploadToTripFolder(
    rootFolderId: folderId,
    path: path,
    fileName: fileName,
    mimeType: file.mimeType,
    bytes: file.bytes,
  );

  /// Giro 12 (H3): upload for who did not create the folder.
  Future<String> uploadShared({
    required TripCloudArchive archive,
    required List<String> path,
    required String fileName,
    required AmaterasuPickedFile file,
    required TripDrivePick pick,
  }) => uploadToSharedTripFolder(
    drive: _ServiceAccess(_service),
    archive: archive,
    path: path,
    fileName: fileName,
    file: file,
    pick: pick,
  );

  /// The Picker on [fileIds] with [title]; chosen ids, [] when closed.
  Future<List<String>> pickFolders(List<String> fileIds, String title) async =>
      pickDriveFolders(
        token: await _service.driveToken(),
        fileIds: fileIds,
        title: title,
      );

  /// Giro 19: the Google permission, asked right after the tap on Save.
  Future<void> prepare() => _service.prepareDrive();

  /// Giro 19: the Google script is loaded when a file is chosen.
  void preload() => preloadGoogleDriveWeb();

  Future<DriveFileInfo> fileInfo(String fileId) => _service.fileInfo(fileId);

  Future<Set<String>> fileNamesIn(String folderId) =>
      _service.fileNamesIn(folderId);

  Future<void> updateFile(
    String fileId, {
    required String name,
    String? addParent,
    String? removeParent,
  }) => _service.updateTripFile(
    fileId,
    name: name,
    addParent: addParent,
    removeParent: removeParent,
  );

  Future<void> trash(String fileId) => _service.trashTripFile(fileId);

  Future<String> folderAt(String rootFolderId, List<String> path) =>
      _service.tripFolderAt(rootFolderId, path);

  /// Organiser: the three subfolders (found or created); role -> id.
  Future<Map<String, String>> ensureSubfolders(String rootId) =>
      _service.ensureTripSubfolders(rootId);
}

class _ServiceAccess implements TripDriveAccess {
  _ServiceAccess(this._service);

  final GoogleDriveArchiveService _service;

  @override
  Future<bool> canSee(String folderId) => _service.canSeeFolder(folderId);

  @override
  Future<String> uploadTo(
    String folderId,
    String fileName,
    AmaterasuPickedFile file,
  ) => _service.uploadToTripFolder(
    rootFolderId: folderId,
    path: const [],
    fileName: fileName,
    mimeType: file.mimeType,
    bytes: file.bytes,
  );
}

final tripDriveUploaderProvider = Provider<TripDriveUploader>(
  (ref) => TripDriveUploader(ref.watch(googleDriveArchiveServiceProvider)),
);
