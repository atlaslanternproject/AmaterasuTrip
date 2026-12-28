// "Salva" pieno a tutta larghezza in basso negli editor (passo 6e,
// amaterasuEditorLayoutEnabled), con "Annulla" testuale sotto.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_unsaved_guard.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

class TripSectionWideSave extends StatelessWidget {
  const TripSectionWideSave({
    super.key,
    required this.keyPrefix,
    required this.saving,
    required this.onSave,
    this.savingLabel,
  });

  final String keyPrefix;
  final bool saving;
  final VoidCallback onSave;

  /// Giro 19: "Caricamento nel Drive…" while the files upload.
  final String? savingLabel;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AmaterasuSpacing.md,
        AmaterasuSpacing.sm,
        AmaterasuSpacing.md,
        AmaterasuSpacing.sm2,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AmaterasuButton.large(
            key: Key('$keyPrefix-save'),
            label: savingLabel ?? l10n.sectionsSave,
            loading: saving && savingLabel == null,
            // Never a second tap while saving (giro 19).
            onPressed: saving ? null : onSave,
          ),
          AmaterasuButton.tertiary(
            label: l10n.sectionsCancel,
            onPressed: saving
                ? null
                : () => AmaterasuUnsavedGuard.close(context),
          ),
        ],
      ),
    );
  }
}
