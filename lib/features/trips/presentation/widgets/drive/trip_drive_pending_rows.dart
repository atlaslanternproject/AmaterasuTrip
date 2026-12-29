// Giro 19 (2.1.6): una riga per ogni file scelto e non ancora caricato,
// "nome · si carica quando salvi", con "Togli".

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_unsaved_scan.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_drive_pending.dart';

class TripDrivePendingRows extends StatelessWidget {
  const TripDrivePendingRows({
    super.key,
    required this.keyPrefix,
    required this.pending,
    this.onChanged,
  });

  final String keyPrefix;
  final TripDrivePending pending;
  final VoidCallback? onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return ListenableBuilder(
      listenable: pending,
      builder: (context, _) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Giro 20: a file chosen and not saved is a change of the form.
          AmaterasuGuardValue(value: pending.files.length),
          for (final (i, file) in pending.files.indexed)
            Padding(
              key: Key('$keyPrefix-drive-pending-$i'),
              padding: const EdgeInsets.only(top: AmaterasuSpacing.xs),
              child: Row(
                children: [
                  const Icon(
                    Icons.attach_file_rounded,
                    size: 18,
                    color: AmaterasuColors.accentBudget,
                  ),
                  const SizedBox(width: AmaterasuSpacing.xs),
                  Expanded(
                    child: Text(
                      l10n.driveUploadOnSave(file.name),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AmaterasuColors.textSecondary,
                        fontSize: AmaterasuTextSize.bodySmall,
                      ),
                    ),
                  ),
                  TextButton(
                    key: Key('$keyPrefix-drive-pending-remove-$i'),
                    onPressed: pending.uploading
                        ? null
                        : () {
                            pending.removeAt(i);
                            onChanged?.call();
                          },
                    child: Text(l10n.driveUploadRemove),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
