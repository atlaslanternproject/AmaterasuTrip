// Giro 12, blocco B: "Condividi la cartella" per l'Organizzatore. Prepara
// Spese, Ricordi e Prenotazioni, ne salva gli id nel viaggio dal server
// (saveTripDriveFolders) e apre la cartella in Drive, dove si dà il ruolo
// Editor. L'app non cambia permessi da sola e non mostra email.

import 'package:cloud_functions/cloud_functions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/links/amaterasu_link_opener.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_message.dart';
import 'package:amaterasutrip/core/widgets/settings/amaterasu_settings_card.dart';
import 'package:amaterasutrip/features/trips/data/models/trip_cloud_archive.dart';
import 'package:amaterasutrip/features/trips/providers/trip_drive_upload_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

/// Saves the subfolder ids on the trip (faked in the tests).
final tripDriveFoldersSaverProvider =
    Provider<Future<void> Function(String tripId, Map<String, String> ids)>(
      (ref) =>
          (tripId, ids) => FirebaseFunctions.instanceFor(region: 'europe-west1')
              .httpsCallable('saveTripDriveFolders')
              .call<Object?>({'tripId': tripId, 'folders': ids}),
    );

class TripDriveShareCard extends ConsumerStatefulWidget {
  const TripDriveShareCard({
    super.key,
    required this.tripId,
    required this.archive,
    this.launch,
  });

  final String tripId;
  final TripCloudArchive archive;

  /// Replaces url_launcher in tests.
  final AmaterasuLaunch? launch;

  @override
  ConsumerState<TripDriveShareCard> createState() => _State();
}

class _State extends ConsumerState<TripDriveShareCard> {
  bool _busy = false;

  Future<void> _share() async {
    final l10n = AppLocalizations.of(context)!;
    setState(() => _busy = true);
    try {
      final root = widget.archive.folderId;
      final ids = await ref
          .read(tripDriveUploaderProvider)
          .ensureSubfolders(root);
      await ref.read(tripDriveFoldersSaverProvider)(widget.tripId, ids);
      if (!mounted) return;
      await AmaterasuLinkOpener.openWebLink(
        context,
        'https://drive.google.com/drive/folders/$root',
        invalidMessage: l10n.commonLinkInvalid,
        failedMessage: l10n.commonLinkOpenFailed,
        copyLabel: l10n.commonLinkCopy,
        launch: widget.launch ?? AmaterasuLinkOpener.defaultLaunch,
      );
    } catch (_) {
      if (mounted) showAmaterasuMessage(context, l10n.driveShareFailed);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AmaterasuSettingsCard(
          key: const Key('drive-share-card'),
          icon: Icons.folder_shared_rounded,
          title: l10n.driveShareTitle,
          subtitle: l10n.driveShareSubtitle,
          onTap: _share,
          enabled: !_busy,
        ),
        Padding(
          padding: const EdgeInsets.only(
            top: AmaterasuSpacing.xs,
            left: AmaterasuSpacing.sm,
            right: AmaterasuSpacing.sm,
          ),
          child: Text(
            l10n.driveShareEmails,
            key: const Key('drive-share-emails'),
            style: const TextStyle(color: AmaterasuColors.textSecondary),
          ),
        ),
      ],
    );
  }
}
