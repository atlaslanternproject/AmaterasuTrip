// "Salva" pieno a tutta larghezza in basso negli editor (passo 6e,
// amaterasuEditorLayoutEnabled), con "Annulla" testuale sotto.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

class TripSectionWideSave extends StatelessWidget {
  const TripSectionWideSave({
    super.key,
    required this.keyPrefix,
    required this.saving,
    required this.onSave,
  });

  final String keyPrefix;
  final bool saving;
  final VoidCallback onSave;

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
            label: l10n.sectionsSave,
            loading: saving,
            onPressed: onSave,
          ),
          AmaterasuButton.tertiary(
            label: l10n.sectionsCancel,
            onPressed: saving ? null : () => Navigator.pop(context, false),
          ),
        ],
      ),
    );
  }
}
