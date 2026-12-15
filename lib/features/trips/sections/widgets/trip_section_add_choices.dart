// Pannello "Aggiungi" a strade (passo 6d, amaterasuAddChoicesEnabled) nelle
// sezioni che cercano luoghi: "Cerca su Google Maps" (l'editor si apre col
// focus sulla ricerca) o "Inserisci a mano". "Incolla un link" resta
// nascosto: l'importazione da link oggi non esiste.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/places/widgets/amaterasu_place_search_first.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_sheet.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

/// Asks how to add, then runs [onAdd] (with the search focused or not).
Future<void> tripSectionAddWithChoices(
  BuildContext context,
  VoidCallback onAdd,
) async {
  final l10n = AppLocalizations.of(context)!;
  final search = await showAmaterasuSheet<bool>(
    context,
    builder: (sheet) => Padding(
      padding: const EdgeInsets.all(AmaterasuSpacing.md),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.sectionsAddChoiceTitle,
            style: const TextStyle(
              color: AmaterasuColors.textPrimary,
              fontSize: AmaterasuTextSize.title,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AmaterasuSpacing.sm2),
          _Choice(
            key: const Key('add-choice-search'),
            icon: Icons.travel_explore_rounded,
            title: l10n.sectionsAddSearchMaps,
            subtitle: l10n.sectionsAddSearchMapsHint,
            onTap: () => Navigator.pop(sheet, true),
          ),
          _Choice(
            key: const Key('add-choice-manual'),
            icon: Icons.edit_note_rounded,
            title: l10n.sectionsAddManual,
            subtitle: l10n.sectionsAddManualHint,
            onTap: () => Navigator.pop(sheet, false),
          ),
        ],
      ),
    ),
  );
  if (search == null) return;
  if (search) amaterasuPlaceSearchFirst();
  onAdd();
}

class _Choice extends StatelessWidget {
  const _Choice({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => ListTile(
    contentPadding: EdgeInsets.zero,
    onTap: onTap,
    leading: CircleAvatar(
      backgroundColor: AmaterasuColors.accentBudget.withValues(alpha: 0.15),
      child: Icon(icon, color: AmaterasuColors.accentBudget),
    ),
    title: Text(
      title,
      style: const TextStyle(
        color: AmaterasuColors.textPrimary,
        fontWeight: FontWeight.w600,
      ),
    ),
    subtitle: Text(
      subtitle,
      style: const TextStyle(color: AmaterasuColors.textSecondary),
    ),
    trailing: const Icon(
      Icons.chevron_right_rounded,
      color: AmaterasuColors.textSecondary,
    ),
  );
}
