// Giro 12, blocco B: caricare un file nella cartella Drive del viaggio per
// chi NON l'ha creata. Prova la sottocartella salvata dall'Organizzatore
// (Spese, Ricordi, Prenotazioni), poi la cartella del viaggio; se l'app non
// ne vede nessuna apre il Picker una volta e controlla che la cartella
// scelta sia proprio quella del viaggio (stesso id). Non crea mai cartelle,
// così non nascono doppioni.

import 'package:amaterasutrip/core/files/amaterasu_picked_file.dart';

import '../data/models/trip_cloud_archive.dart';

/// The chosen folders are not the trip folder: choose again.
class DriveWrongFolder implements Exception {
  const DriveWrongFolder();
}

/// The person closed the Picker.
class DrivePickCancelled implements Exception {
  const DrivePickCancelled();
}

/// What the shared upload needs from Drive (faked in the tests).
abstract interface class TripDriveAccess {
  Future<bool> canSee(String folderId);

  Future<String> uploadTo(
    String folderId,
    String fileName,
    AmaterasuPickedFile file,
  );
}

/// Opens the Picker on [fileIds]; chosen ids, [] when closed.
typedef TripDrivePick = Future<List<String>> Function(List<String> fileIds);

/// Role of the first subfolder of [path] (block H names).
String? driveRoleOf(List<String> path) => switch (path.firstOrNull) {
  'Spese' => 'expenses',
  'Ricordi' => 'memories',
  'Prenotazioni' => 'bookings',
  _ => null,
};

Future<String> uploadToSharedTripFolder({
  required TripDriveAccess drive,
  required TripCloudArchive archive,
  required List<String> path,
  required String fileName,
  required AmaterasuPickedFile file,
  required TripDrivePick pick,
}) async {
  final root = archive.folderId;
  final role = driveRoleOf(path);
  final sub = role == null ? null : archive.subfolderIds[role];
  final targets = [?sub, root];

  Future<String?> tryUpload() async {
    for (final id in targets) {
      if (await drive.canSee(id)) return drive.uploadTo(id, fileName, file);
    }
    return null;
  }

  final first = await tryUpload();
  if (first != null) return first;
  final picked = await pick([root, ...archive.subfolderIds.values]);
  if (picked.isEmpty) throw const DrivePickCancelled();
  if (!picked.contains(root)) throw const DriveWrongFolder();
  final second = await tryUpload();
  if (second != null) return second;
  throw StateError('The trip folder is still not visible.');
}
