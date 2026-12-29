// Giro 20 (punto 55): "Usa la cartella del Drive" accanto ai link (Album,
// Link utili di ogni sezione, voce di Checklist). Si vede sempre a chi può
// modificare; sotto, la riga sulla condivisione. Lo stesso link non entra
// due volte. Resta sempre possibile incollare un link a mano.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_message.dart';
import 'package:amaterasutrip/features/trips/domain/access/trip_permission_table.dart';
import 'package:amaterasutrip/features/trips/presentation/widgets/trip_can_gate.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_drive_folder_link.dart';
import 'trip_drive_use_folder.dart';

class TripDriveUseFolderButton extends StatefulWidget {
  const TripDriveUseFolderButton({
    super.key,
    required this.tripId,
    required this.keyPrefix,
    required this.path,
    required this.links,
    required this.onLink,
  });

  final String tripId;
  final String keyPrefix;

  /// Subfolder of the section (read at the tap); [] = trip folder.
  final List<String> Function() path;

  /// The links already in the form.
  final List<String> Function() links;

  /// Puts the link in the form; false when there is no room.
  final bool Function(String link) onLink;

  @override
  State<TripDriveUseFolderButton> createState() => _State();
}

class _State extends State<TripDriveUseFolderButton> {
  bool _busy = false;

  Future<void> _use() async {
    final l10n = AppLocalizations.of(context)!;
    setState(() => _busy = true);
    final link = await tripDriveUseFolder(
      context,
      tripId: widget.tripId,
      path: widget.path(),
    );
    if (!mounted) return;
    setState(() => _busy = false);
    if (link == null) return;
    if (tripDriveFolderAlready(widget.links(), link)) {
      showAmaterasuMessage(context, l10n.driveUseFolderAlready);
      return;
    }
    showAmaterasuMessage(
      context,
      widget.onLink(link) ? l10n.driveUseFolderAdded : l10n.driveUseFolderFull,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (!amaterasuUsaCartellaEnabled) return const SizedBox.shrink();
    // A form shown outside the app (some tests) has no trip to read.
    try {
      ProviderScope.containerOf(context, listen: false);
    } on StateError {
      return const SizedBox.shrink();
    }
    final l10n = AppLocalizations.of(context)!;
    return TripCanGate(
      tripId: widget.tripId,
      action: TripAction.addEdit,
      child: Padding(
        padding: const EdgeInsets.only(top: AmaterasuSpacing.sm),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AmaterasuButton.secondary(
              key: Key('${widget.keyPrefix}-drive-folder'),
              icon: Icons.folder_shared_rounded,
              label: l10n.driveUseFolder,
              onPressed: _busy ? null : _use,
            ),
            const SizedBox(height: AmaterasuSpacing.xs),
            Text(
              l10n.driveUseFolderShareLine,
              style: const TextStyle(color: AmaterasuColors.textMuted),
            ),
          ],
        ),
      ),
    );
  }
}
