// Giro 19 (2.1.6): l'unica funzione che rinomina i file nel Drive quando
// cambiano titolo o data della voce. Solo i nomi dati dall'app (o, per i file
// di prima, il nome fatto con il titolo e la data di prima); nome già usato:
// " (2)", " (3)". Con [rootFolderId] (Organizzatore) sposta anche tra le
// cartelle Ricordi/<giorno>. Un errore (403, 404, rete) lascia il nome.

import 'package:flutter/foundation.dart';

import 'package:amaterasutrip/features/trips/data/services/drive_upload_naming.dart';
import 'package:amaterasutrip/features/trips/providers/trip_drive_upload_provider.dart';

/// Title, date and folder of an item, as its Drive files are named.
typedef TripDriveNaming = ({String title, DateTime date, List<String> path});

enum TripDriveRenameResult { nothing, done, kept }

bool tripDriveSameNaming(TripDriveNaming a, TripDriveNaming b) =>
    a.title.trim() == b.title.trim() &&
    driveDayName(a.date) == driveDayName(b.date) &&
    listEquals(a.path, b.path);

Future<TripDriveRenameResult> tripDriveRenameFiles({
  required TripDriveUploader uploader,
  required List<String> links,
  required TripDriveNaming before,
  required TripDriveNaming after,
  String? rootFolderId,
}) async {
  var result = TripDriveRenameResult.nothing;
  final move = rootFolderId != null && !listEquals(before.path, after.path);
  for (final link in links) {
    final id = driveFileIdOf(link);
    if (id == null) continue;
    try {
      final info = await uploader.fileInfo(id);
      final ext = driveExtensionOf(info.name);
      String nameOf(TripDriveNaming n) => driveFileName(
        date: n.date,
        title: n.title,
        originalName: info.name,
        extension: ext,
      );
      if (!driveMayRename(
        current: info.name,
        appName: info.appName,
        oldComputed: nameOf(before),
      )) {
        continue;
      }
      final from = info.parents.isEmpty ? null : info.parents.first;
      var to = from;
      if (move) to = await uploader.folderAt(rootFolderId, after.path);
      final moving = to != null && to != from;
      final target = nameOf(after);
      if (target == info.name && !moving) continue;
      final taken = to == null ? <String>{} : await uploader.fileNamesIn(to);
      if (!moving) taken.remove(info.name);
      await uploader.updateFile(
        id,
        name: driveUniqueName(target, taken),
        addParent: moving ? to : null,
        removeParent: moving ? from : null,
      );
      if (result == TripDriveRenameResult.nothing) {
        result = TripDriveRenameResult.done;
      }
    } catch (_) {
      result = TripDriveRenameResult.kept;
    }
  }
  return result;
}
