// Blocco H (2.1.0): chi può caricare un file nella cartella Drive del
// viaggio. Solo l'Organizzatore con la cartella creata dall'app (id salvato);
// con la cartella solo come link vede "Collega la cartella una volta"; gli
// altri continuano a incollare un link (H3 non provato: scelta prudente).

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/files/amaterasu_pick_file.dart';
import 'package:amaterasutrip/core/files/amaterasu_picked_file.dart';

import '../data/models/trip_cloud_archive.dart';
import '../data/services/google_drive_archive_service.dart';
import 'trip_cloud_archive_provider.dart';
import 'trip_provider.dart';

enum TripDriveUploadMode { none, upload, linkOnce }

final tripDriveUploadModeProvider =
    Provider.family<TripDriveUploadMode, String>((ref, tripId) {
      if (!amaterasuDriveCaricaEnabled) return TripDriveUploadMode.none;
      final access = ref.watch(tripAccessProvider(tripId));
      final archive = ref
          .watch(tripProvider(tripId))
          .asData
          ?.value
          ?.cloudArchive;
      if (access == null || !access.isOwner || archive == null) {
        return TripDriveUploadMode.none;
      }
      if (archive.provider == TripCloudProvider.googleDrive &&
          archive.folderId.trim().isNotEmpty) {
        return TripDriveUploadMode.upload;
      }
      return (archive.folderUrl ?? '').trim().isEmpty
          ? TripDriveUploadMode.none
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
}

final tripDriveUploaderProvider = Provider<TripDriveUploader>(
  (ref) => TripDriveUploader(ref.watch(googleDriveArchiveServiceProvider)),
);
