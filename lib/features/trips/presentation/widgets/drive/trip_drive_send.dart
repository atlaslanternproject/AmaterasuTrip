// Giro 19 (2.1.6): manda un file nella cartella Drive del viaggio. Unico
// punto per l'Organizzatore e per chi "Può modificare" (Picker la prima
// volta, "cartella sbagliata" fa riscegliere). Lo usano la ricevuta e il
// salvataggio delle schede.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/files/amaterasu_picked_file.dart';
import 'package:amaterasutrip/features/trips/providers/trip_drive_shared_upload.dart';
import 'package:amaterasutrip/features/trips/providers/trip_drive_upload_provider.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_confirm.dart';
import 'package:amaterasutrip/core/widgets/mascot/hikari_mood.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_drive_shared_flow.dart';

/// Sends [file] to the trip folder ([path]) as [fileName]: the Drive link,
/// or null when the person closed the Picker. Throws when it fails.
Future<String?> tripDriveSend(
  BuildContext context, {
  required String tripId,
  required List<String> path,
  required String fileName,
  required AmaterasuPickedFile file,
}) async {
  final read = ProviderScope.containerOf(context, listen: false).read;
  final archive = read(tripProvider(tripId)).asData?.value?.cloudArchive;
  final owner = read(tripAccessProvider(tripId))?.isOwner ?? false;
  final uploader = read(tripDriveUploaderProvider);
  final folderId = archive?.folderId ?? '';
  if (archive == null || folderId.isEmpty) throw StateError('no folder');
  while (true) {
    try {
      return owner
          ? await uploader.upload(
              folderId: folderId,
              path: path,
              fileName: fileName,
              file: file,
            )
          : await uploader.uploadShared(
              archive: archive,
              path: path,
              fileName: fileName,
              file: file,
              pick: (ids) => tripDrivePickWithIntro(
                context,
                uploader,
                ids,
                archive.folderName,
              ),
            );
    } on DrivePickCancelled {
      return null;
    } on DriveWrongFolder {
      if (!context.mounted ||
          !await tripDriveWrongFolder(context, archive.folderName)) {
        return null;
      }
    }
  }
}

/// The upload of a file chosen now (receipt of a saved expense) did not
/// work: true for "Riprova", false for "Incolla un link".
Future<bool> tripDriveAskRetry(BuildContext context, String keyPrefix) {
  final l10n = AppLocalizations.of(context)!;
  return confirmAmaterasuAction(
    context,
    title: l10n.driveUploadFailedTitle,
    body: l10n.driveUploadFailedBody,
    confirmLabel: l10n.driveUploadRetry,
    cancelLabel: l10n.driveUploadPasteLink,
    icon: Icons.cloud_off_rounded,
    mascot: HikariMoods.networkError,
    keyPrefix: '$keyPrefix-drive-failed',
  );
}
