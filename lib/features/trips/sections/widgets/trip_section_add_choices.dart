// Pannello "Aggiungi" a strade (passo 6d, amaterasuAddChoicesEnabled) nelle
// sezioni che cercano luoghi: "Cerca su Google Maps" (ricerca col focus) o
// "Inserisci a mano". Con amaterasuSectionsV2Enabled (tavola PopAggiungi):
// titolo della sezione, frase, "Incolla un link" (nome già nella ricerca) e
// Annulla.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/places/widgets/amaterasu_place_search_first.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_sheet.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_section_add_link.dart';

/// Asks how to add, then runs [onAdd] (with the search focused or not).
Future<void> tripSectionAddWithChoices(
  BuildContext context,
  VoidCallback onAdd, {
  String? title,
}) async {
  final v2 = amaterasuSectionsV2Enabled;
  final l10n = AppLocalizations.of(context)!;
  final choice = await showAmaterasuSheet<String>(
    context,
    builder: (sheet) => Padding(
      padding: const EdgeInsets.all(AmaterasuSpacing.md),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            v2
                ? title ?? l10n.sectionsAddChoiceTitle
                : l10n.sectionsAddChoiceTitle,
            style: const TextStyle(
              color: AmaterasuColors.textPrimary,
              fontSize: AmaterasuTextSize.title,
              fontWeight: FontWeight.w700,
            ),
          ),
          if (v2)
            Text(
              l10n.sectionsAddChoiceHint,
              style: const TextStyle(color: AmaterasuColors.textSecondary),
            ),
          const SizedBox(height: AmaterasuSpacing.sm2),
          TripSectionAddChoice(
            key: const Key('add-choice-search'),
            icon: Icons.travel_explore_rounded,
            title: l10n.sectionsAddSearchMaps,
            subtitle: l10n.sectionsAddSearchMapsHint,
            onTap: () => Navigator.pop(sheet, 'search'),
          ),
          TripSectionAddChoice(
            key: const Key('add-choice-manual'),
            icon: Icons.edit_note_rounded,
            title: l10n.sectionsAddManual,
            subtitle: l10n.sectionsAddManualHint,
            onTap: () => Navigator.pop(sheet, 'manual'),
          ),
          if (v2) ...[
            TripSectionAddChoice(
              key: const Key('add-choice-link'),
              icon: Icons.link_rounded,
              title: l10n.sectionsAddPasteLink,
              subtitle: l10n.sectionsAddPasteLinkHint,
              onTap: () => Navigator.pop(sheet, 'link'),
            ),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                key: const Key('add-choice-cancel'),
                onPressed: () => Navigator.pop(sheet),
                child: Text(l10n.sectionsCancel),
              ),
            ),
          ],
        ],
      ),
    ),
  );
  if (choice == null) return;
  if (choice == 'link') {
    if (!context.mounted) return;
    final query = await tripSectionAskLink(context);
    if (query == null) return;
    amaterasuPlaceSearchFirst(query: query);
  } else if (choice == 'search') {
    amaterasuPlaceSearchFirst();
  }
  onAdd();
}

/// Una strada del pannello Aggiungi (usata anche dalle Note).
class TripSectionAddChoice extends StatelessWidget {
  const TripSectionAddChoice({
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
