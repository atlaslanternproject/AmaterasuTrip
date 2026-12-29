// "+" delle Note (blocco D, decisione 15): chiede "Nota vuota" o "Da
// modello" con le stesse righe del pannello Aggiungi delle sezioni.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_sheet.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_add_choices.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

/// true = da modello, false = vuota, null = chiuso.
Future<bool?> askTripNoteKind(BuildContext context) {
  final l10n = AppLocalizations.of(context)!;
  return showAmaterasuSheet<bool>(
    context,
    builder: (sheet) => Padding(
      padding: const EdgeInsets.all(AmaterasuSpacing.md),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.noteAdd,
            style: const TextStyle(
              color: AmaterasuColors.textPrimary,
              fontSize: AmaterasuTextSize.title,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AmaterasuSpacing.sm2),
          TripSectionAddChoice(
            key: const Key('note-add-empty'),
            icon: Icons.note_add_rounded,
            title: l10n.noteAddEmpty,
            subtitle: l10n.noteAddEmptyHint,
            onTap: () => Navigator.pop(sheet, false),
          ),
          TripSectionAddChoice(
            key: const Key('note-add-template'),
            icon: Icons.auto_awesome_motion_rounded,
            title: l10n.noteAddTemplate,
            // Giro 20 (punto 48): there is no "to do" template.
            subtitle: amaterasuDatiTestiEnabled
                ? l10n.noteAddTemplateHintV2
                : l10n.noteAddTemplateHint,
            onTap: () => Navigator.pop(sheet, true),
          ),
        ],
      ),
    ),
  );
}
