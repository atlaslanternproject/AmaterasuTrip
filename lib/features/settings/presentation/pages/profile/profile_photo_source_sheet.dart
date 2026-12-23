// Foglio in basso per scegliere la foto del profilo
// (galleria, fotocamera o rimozione).

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_choice_sheet.dart';

import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';

enum ProfilePhotoSourceAction { camera, gallery, remove }

Future<ProfilePhotoSourceAction?> showProfilePhotoSourceSheet({
  required BuildContext context,
  required bool hasCustomPhoto,
}) {
  final l10n = AppLocalizations.of(context)!;

  return showAmaterasuChoiceSheet<ProfilePhotoSourceAction>(
    context: context,
    backgroundColor: AmaterasuColors.surface,
    showDragHandle: true,
    builder: (sheetContext) {
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AmaterasuSpacing.md,
            AmaterasuSpacing.sm,
            AmaterasuSpacing.md,
            AmaterasuSpacing.legacy20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(
                  (amaterasuRoundedIconsEnabled
                      ? Icons.camera_alt_rounded
                      : Icons.camera_alt_outlined),
                  color: AmaterasuColors.accentSettings,
                ),
                title: Text(
                  l10n.profilePhotoCamera,
                  style: const TextStyle(color: AmaterasuColors.textPrimary),
                ),
                onTap: () {
                  Navigator.of(
                    sheetContext,
                  ).pop(ProfilePhotoSourceAction.camera);
                },
              ),
              ListTile(
                leading: const Icon(
                  (amaterasuRoundedIconsEnabled
                      ? Icons.photo_library_rounded
                      : Icons.photo_library_outlined),
                  color: AmaterasuColors.accentSettings,
                ),
                title: Text(
                  l10n.profilePhotoGallery,
                  style: const TextStyle(color: AmaterasuColors.textPrimary),
                ),
                onTap: () {
                  Navigator.of(
                    sheetContext,
                  ).pop(ProfilePhotoSourceAction.gallery);
                },
              ),
              if (hasCustomPhoto)
                ListTile(
                  leading: const Icon(
                    (amaterasuRoundedIconsEnabled
                        ? Icons.delete_rounded
                        : Icons.delete_outline),
                    color: AmaterasuColors.accentRose,
                  ),
                  title: Text(
                    l10n.profilePhotoRemove,
                    style: const TextStyle(color: AmaterasuColors.accentRose),
                  ),
                  onTap: () {
                    Navigator.of(
                      sheetContext,
                    ).pop(ProfilePhotoSourceAction.remove);
                  },
                ),
            ],
          ),
        ),
      );
    },
  );
}
