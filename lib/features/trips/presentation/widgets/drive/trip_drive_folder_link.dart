// Giro 20 (punto 55): "Usa la cartella del Drive", la parte senza schermo.
// Che caso è (nessuna cartella, solo link, altro servizio, Google Drive),
// il link con il nome leggibile dopo il # e la cartella giusta per sezione.
// Le chiamate a Google passano da TripDriveFolderLinker (finto nei test).

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/features/trips/data/models/trip_cloud_archive.dart';
import 'package:amaterasutrip/features/trips/data/services/trip_archive_management_service.dart';
import 'package:amaterasutrip/features/trips/providers/trip_cloud_archive_provider.dart';
import 'package:amaterasutrip/features/trips/providers/trip_drive_upload_provider.dart';
import 'trip_drive_shared_flow.dart';

/// What the tap finds before any call to Google.
enum TripDriveFolderCase { noFolderOwner, noFolderOther, link, google }

TripDriveFolderCase tripDriveFolderCase(
  TripCloudArchive? archive, {
  required bool owner,
}) {
  final id = archive?.folderId.trim() ?? '';
  final url = archive?.folderUrl?.trim() ?? '';
  final google = archive?.provider == TripCloudProvider.googleDrive;
  if (archive == null || (url.isEmpty && (id.isEmpty || !google))) {
    return owner
        ? TripDriveFolderCase.noFolderOwner
        : TripDriveFolderCase.noFolderOther;
  }
  // Only a link, or a folder on OneDrive / Dropbox: its link.
  if (!google || id.isEmpty) return TripDriveFolderCase.link;
  return TripDriveFolderCase.google;
}

/// The readable name: the first subfolder, or the trip folder.
String tripDriveFolderNameFor(List<String> path, TripCloudArchive archive) =>
    path.isNotEmpty
    ? path.first
    : (archive.folderName.trim().isEmpty ? '' : archive.folderName.trim());

/// Drive folder address with the name after # (Drive ignores it; the
/// app shows "Cartella Drive · name" instead of the address).
String tripDriveFolderLink(String folderId, String name) {
  final base = 'https://drive.google.com/drive/folders/$folderId';
  return name.isEmpty ? base : '$base#${Uri.encodeComponent(name)}';
}

/// [link] with the name after #, unless it already has one.
String tripDriveNamedLink(String link, String name) =>
    link.contains('#') || name.isEmpty
    ? link
    : '$link#${Uri.encodeComponent(name)}';

/// The same folder is already among [links] (by Drive id, or address).
bool tripDriveFolderAlready(List<String> links, String link) {
  String key(String l) =>
      driveFolderIdOf(l) ?? l.split('#').first.trim().toLowerCase();
  final k = key(link);
  return links.any((l) => key(l) == k);
}

/// Role of a first subfolder in TripCloudArchive.subfolderIds.
String? tripDriveRoleOf(List<String> path) => switch (path.firstOrNull) {
  'Ricordi' => 'memories',
  'Prenotazioni' => 'bookings',
  'Spese' => 'expenses',
  _ => null,
};

/// The Google calls of the button; a fake in the tests.
class TripDriveFolderLinker {
  TripDriveFolderLinker(this._uploader, this._archives);

  final TripDriveUploader _uploader;
  final TripArchiveManagementService _archives;

  /// The id of [path] inside [rootId], made when missing (organiser).
  Future<String> folderAt(String rootId, List<String> path) =>
      _uploader.folderAt(rootId, path);

  Future<TripArchiveStatus> check(TripCloudArchive archive) async =>
      (await _archives.verify(archive)).status;

  Future<TripArchiveStatus> reconnect(TripCloudArchive archive) async =>
      (await _archives.reconnect(archive)).status;
}

final tripDriveFolderLinkerProvider = Provider<TripDriveFolderLinker>(
  (ref) => TripDriveFolderLinker(
    ref.watch(tripDriveUploaderProvider),
    ref.watch(tripArchiveManagementServiceProvider),
  ),
);
