// Giro 19 (2.1.6): i file Drive di una scheda (Prenotazioni, Trasporti,
// Ricordi). Tiene i file scelti fino a Salva, il nome e la cartella di
// prima e, dopo il salvataggio di una modifica, rinomina (e per
// l'Organizzatore sposta) i file con la funzione unica tripDriveRenameFiles.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/links/amaterasu_links_field.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_message.dart';
import 'package:amaterasutrip/features/trips/presentation/widgets/drive/trip_drive_pending.dart';
import 'package:amaterasutrip/features/trips/presentation/widgets/drive/trip_drive_rename.dart';
import 'package:amaterasutrip/features/trips/providers/trip_drive_upload_provider.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/features/trips/sections/models/trip_section_item.dart';
import 'trip_section_links_block.dart';

class TripSectionDriveFiles {
  /// [initial]: the item being edited (null when new). [creator]: the
  /// person saving ([authorUid]) created it, or it is new; only then the
  /// app asks Google to rename its files.
  TripSectionDriveFiles({
    required this.upload,
    required this.links,
    required TripSectionItem? initial,
    required String authorUid,
  }) : before = initial == null || initial.id.isEmpty
           ? null
           : _naming(upload),
       creator = initial == null || initial.createdByUid == authorUid,
       pending = TripDrivePending(max: links.max);

  final TripSectionLinksUpload upload;
  final AmaterasuLinksDraft links;
  final bool creator;

  /// Title, date and folder when the form opened (null for a new item).
  final TripDriveNaming? before;
  final TripDrivePending pending;

  static TripDriveNaming _naming(TripSectionLinksUpload u) =>
      (title: u.title(), date: u.date(), path: u.path());

  /// Room for one more file: links and files together, at most 10.
  bool get canAdd => links.links.length + pending.files.length < links.max;

  void dispose() => pending.dispose();

  /// After an edit is saved: the files follow the new title and date.
  Future<void> renameAfterSave(BuildContext context) async {
    final from = before;
    if (!amaterasuDriveAlSalvataggioEnabled || from == null || !creator) {
      return;
    }
    final after = _naming(upload);
    if (tripDriveSameNaming(from, after)) return;
    final read = ProviderScope.containerOf(context, listen: false).read;
    if (read(tripDriveUploadModeProvider(upload.tripId)) !=
        TripDriveUploadMode.upload) {
      return;
    }
    final owner = read(tripAccessProvider(upload.tripId))?.isOwner ?? false;
    final root = read(
      tripProvider(upload.tripId),
    ).asData?.value?.cloudArchive?.folderId;
    final result = await tripDriveRenameFiles(
      uploader: read(tripDriveUploaderProvider),
      links: links.links,
      before: from,
      after: after,
      rootFolderId: owner && (root ?? '').isNotEmpty ? root : null,
    );
    if (result == TripDriveRenameResult.kept && context.mounted) {
      showAmaterasuMessage(
        context,
        AppLocalizations.of(context)!.driveRenameKept,
      );
    }
  }
}
