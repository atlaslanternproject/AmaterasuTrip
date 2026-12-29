// Giro 20 (punto 55): il tocco su "Usa la cartella del Drive". Trova il
// link della cartella giusta (la crea se manca, per l'Organizzatore) o apre
// un popup al centro che dice il motivo e cosa fare. Il modulo sotto resta
// com'era: dopo "Collega la cartella" si torna lì e il link entra da solo.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/widgets/mascot/hikari_mood.dart';
import 'package:amaterasutrip/features/trips/data/models/trip_cloud_archive.dart';
import 'package:amaterasutrip/features/trips/data/services/google_drive_archive_service.dart';
import 'package:amaterasutrip/features/trips/data/services/trip_archive_management_service.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/settings/drive/trip_drive_folder_plan.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_drive_folder_link.dart';
import 'trip_drive_folder_popups.dart';

/// The link to put in the field, or null (closed, "Incolla un link").
Future<String?> tripDriveUseFolder(
  BuildContext context, {
  required String tripId,
  required List<String> path,
}) async {
  final read = ProviderScope.containerOf(context, listen: false).read;
  final l10n = AppLocalizations.of(context)!;
  for (var round = 0; round < 6; round++) {
    final archive = read(tripProvider(tripId)).asData?.value?.cloudArchive;
    final owner = read(tripAccessProvider(tripId))?.isOwner ?? false;
    switch (tripDriveFolderCase(archive, owner: owner)) {
      case TripDriveFolderCase.noFolderOwner:
      case TripDriveFolderCase.noFolderOther:
        if (!await tripDriveNoFolder(context, tripId: tripId, owner: owner) ||
            !context.mounted) {
          return null;
        }
        await Future<void>.delayed(Duration.zero);
        if (!context.mounted) return null;
        // Back from Cartella Drive without a folder: nothing to put.
        final now = read(tripProvider(tripId)).asData?.value?.cloudArchive;
        if (tripDriveFolderCase(now, owner: owner).index <= 1) return null;
        continue;
      case TripDriveFolderCase.link:
        final a = archive!;
        final url = a.folderUrl!.trim();
        return a.provider == TripCloudProvider.googleDrive
            ? tripDriveNamedLink(url, tripDriveFolderNameFor(const [], a))
            : url;
      case TripDriveFolderCase.google:
        final a = archive!;
        final name = tripDriveFolderNameFor(path, a);
        if (path.isEmpty) return tripDriveFolderLink(a.folderId, name);
        if (!owner) {
          // Who did not make the folder does not create subfolders.
          final sub = a.subfolderIds[tripDriveRoleOf(path)];
          return sub == null
              ? tripDriveFolderLink(
                  a.folderId,
                  tripDriveFolderNameFor(const [], a),
                )
              : tripDriveFolderLink(sub, name);
        }
        final linker = read(tripDriveFolderLinkerProvider);
        TripDriveChoice pick;
        try {
          return tripDriveFolderLink(
            await linker.folderAt(a.folderId, path),
            name,
          );
        } on GoogleDriveArchiveException {
          pick = await _closed(context, l10n);
        } on GoogleDriveNativeAuthorizationException {
          pick = await _closed(context, l10n);
        } catch (_) {
          if (!context.mounted) return null;
          pick = await _failed(context, l10n, linker, a);
        }
        if (!context.mounted) return null;
        switch (pick) {
          case TripDriveChoice.retry:
            continue;
          case TripDriveChoice.reconnect:
            try {
              await linker.reconnect(a);
            } catch (_) {}
            if (!context.mounted) return null;
            continue;
          case TripDriveChoice.connect:
            await tripDriveOpenFolderPage(context, tripId);
            if (!context.mounted) return null;
            continue;
          case TripDriveChoice.paste:
          case TripDriveChoice.cancel:
            return null;
        }
    }
  }
  return null;
}

/// The Google window was closed or blocked by the browser.
Future<TripDriveChoice> _closed(BuildContext context, AppLocalizations l10n) =>
    context.mounted
    ? tripDriveProblem(
        context,
        body: l10n.driveUseFolderPopupClosed,
        choices: const [TripDriveChoice.retry, TripDriveChoice.cancel],
      )
    : Future.value(TripDriveChoice.cancel);

/// Drive said no: the texts of Cartella Drive and what can be done.
Future<TripDriveChoice> _failed(
  BuildContext context,
  AppLocalizations l10n,
  TripDriveFolderLinker linker,
  TripCloudArchive archive,
) async {
  TripArchiveStatus status;
  try {
    status = await linker.check(archive);
  } catch (_) {
    status = TripArchiveStatus.error;
  }
  if (status == TripArchiveStatus.available ||
      status == TripArchiveStatus.unchecked) {
    status = TripArchiveStatus.error;
  }
  if (!context.mounted) return TripDriveChoice.cancel;
  return tripDriveProblem(
    context,
    mood: status == TripArchiveStatus.networkUnavailable
        ? HikariMoods.networkError
        : HikariMood.pensa,
    body: tripDriveFolderStatusText(
      l10n,
      linked: true,
      google: true,
      status: status,
    ),
    choices: switch (status) {
      TripArchiveStatus.authorizationRequired ||
      TripArchiveStatus.inaccessible => const [
        TripDriveChoice.reconnect,
        TripDriveChoice.cancel,
      ],
      TripArchiveStatus.notFound => const [
        TripDriveChoice.connect,
        TripDriveChoice.paste,
        TripDriveChoice.cancel,
      ],
      _ => const [TripDriveChoice.retry, TripDriveChoice.cancel],
    },
  );
}
