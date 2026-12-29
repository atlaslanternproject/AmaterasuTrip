// Giro 20 (punti 55 e 25): senza una cartella Drive usabile il pulsante
// ("Aggiungi un file", "Aggiungi foto") non sparisce più per chi può
// modificare: il tocco apre il popup al centro con il motivo e cosa fare.
// Spento l'interruttore, o per "Solo lettura", non si vede, come prima.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/features/trips/domain/access/trip_permission_table.dart';
import 'package:amaterasutrip/features/trips/providers/trip_can_provider.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_drive_folder_popups.dart';

class TripDriveUploadMissing extends ConsumerWidget {
  const TripDriveUploadMissing({
    super.key,
    required this.tripId,
    required this.keyPrefix,
    this.label,
    this.icon = Icons.upload_file_rounded,
  });

  final String tripId;
  final String keyPrefix;

  /// Text of the button ("Aggiungi un file" when null).
  final String? label;
  final IconData icon;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!amaterasuUsaCartellaEnabled || !amaterasuDriveCaricaEnabled) {
      return const SizedBox.shrink();
    }
    if (!ref.watch(tripCanProvider((tripId, TripAction.addEdit)))) {
      return const SizedBox.shrink();
    }
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.only(top: AmaterasuSpacing.sm),
      child: Align(
        alignment: Alignment.centerLeft,
        child: AmaterasuButton.secondary(
          key: Key('$keyPrefix-drive-missing'),
          icon: icon,
          label: label ?? l10n.driveUploadAdd,
          onPressed: () => tripDriveNoFolder(
            context,
            tripId: tripId,
            owner: ref.read(tripAccessProvider(tripId))?.isOwner ?? false,
          ),
        ),
      ),
    );
  }
}
