// Giro 12, blocco B: i passi a schermo del Drive condiviso. Prima del
// Picker un popup al centro spiega cosa scegliere (solo la prima volta);
// se si sceglie un'altra cartella lo dice e fa riscegliere. "Collega la
// cartella" (H4): l'Organizzatore con la cartella solo come link la sceglie
// una volta nel Picker e l'app ne salva l'id con updateTripCloudArchive.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_confirm.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_message.dart';
import 'package:amaterasutrip/features/trips/data/models/trip_cloud_archive.dart';
import 'package:amaterasutrip/features/trips/providers/trip_drive_upload_provider.dart';
import 'package:amaterasutrip/features/trips/providers/trip_management_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

/// Explains the choice, then opens the Picker; [] when the person stops.
Future<List<String>> tripDrivePickWithIntro(
  BuildContext context,
  TripDriveUploader uploader,
  List<String> fileIds,
  String folderName,
) async {
  final l10n = AppLocalizations.of(context)!;
  final go = await confirmAmaterasuAction(
    context,
    title: l10n.drivePickIntroTitle,
    body: l10n.drivePickIntroBody(folderName),
    confirmLabel: l10n.drivePickIntroGo,
    icon: Icons.folder_shared_rounded,
    keyPrefix: 'drive-pick-intro',
  );
  if (!go) return const [];
  return uploader.pickFolders(fileIds, l10n.drivePickTitle);
}

/// The chosen folder was another one: true to choose again.
Future<bool> tripDriveWrongFolder(BuildContext context, String folderName) {
  final l10n = AppLocalizations.of(context)!;
  return confirmAmaterasuAction(
    context,
    title: l10n.driveWrongFolderTitle,
    body: l10n.driveWrongFolderBody(folderName),
    confirmLabel: l10n.driveChooseAgain,
    cancelLabel: l10n.driveUploadPasteLink,
    icon: Icons.folder_off_rounded,
    keyPrefix: 'drive-wrong-folder',
  );
}

/// Drive id inside a folder link, or null.
String? driveFolderIdOf(String? url) =>
    RegExp(r'/folders/([A-Za-z0-9_-]{10,})').firstMatch(url ?? '')?.group(1);

/// H4: the organiser links a folder that is only a pasted link.
Future<void> tripDriveConnectFolder(
  BuildContext context,
  WidgetRef ref, {
  required String tripId,
  required String tripName,
  required TripCloudArchive archive,
}) async {
  final l10n = AppLocalizations.of(context)!;
  final known = driveFolderIdOf(archive.folderUrl);
  final name = archive.folderName.trim().isEmpty
      ? tripName
      : archive.folderName;
  try {
    final picked = await tripDrivePickWithIntro(
      context,
      ref.read(tripDriveUploaderProvider),
      [?known],
      name,
    );
    if (picked.isEmpty || !context.mounted) return;
    final folderId = known ?? picked.first;
    if (!picked.contains(folderId)) {
      if (!await tripDriveWrongFolder(context, name) || !context.mounted) {
        return;
      }
      return tripDriveConnectFolder(
        context,
        ref,
        tripId: tripId,
        tripName: tripName,
        archive: archive,
      );
    }
    await ref
        .read(tripManagementRepositoryProvider)
        .updateCloudArchive(
          tripId: tripId,
          archive: TripCloudArchive(
            provider: TripCloudProvider.googleDrive,
            folderId: folderId,
            folderName: name,
            folderUrl: 'https://drive.google.com/drive/folders/$folderId',
            accountEmail: archive.accountEmail,
          ),
        );
    if (context.mounted) showAmaterasuMessage(context, l10n.driveConnectDone);
  } catch (_) {
    if (context.mounted) showAmaterasuMessage(context, l10n.driveConnectFailed);
  }
}
