// Una voce di "Info paese" (valore con fonte, licenza e data) e, con il
// blocco F, le voci divise come la tavola InfoPaese: Prima di partire,
// Sul posto, Se serve aiuto (le voci senza dati non compaiono).

import 'package:flutter/material.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/features/trips/sections/editor/trip_section_block.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

/// The group of each entry id.
const tripCountryInfoGroupOf = {
  'plugs': 0,
  'voltage': 0,
  'zones': 0,
  'driving': 1,
  'calling': 1,
  'emergency': 2,
};

/// The entries in three blocks (empty groups are left out).
List<Widget> tripCountryInfoGroups(
  AppLocalizations l10n,
  List<(String, IconData, String, String)> entries,
  String source,
) => [
  for (final (g, title, icon) in [
    (0, l10n.countryInfoBefore, Icons.luggage_rounded),
    (1, l10n.countryInfoOnSite, Icons.place_rounded),
    (2, l10n.countryInfoHelp, Icons.health_and_safety_rounded),
  ])
    if (entries.where((e) => tripCountryInfoGroupOf[e.$1] == g).toList()
        case final list when list.isNotEmpty)
      TripSectionBlock(
        key: Key('country-info-group-$g'),
        title: title,
        icon: icon,
        children: [
          for (final (id, icon, title, value) in list)
            TripCountryInfoEntry(
              key: Key('country-info-$id'),
              icon: icon,
              title: title,
              value: value,
              // P46: the source once, under the last block.
              source: amaterasuPiccoliEnabled ? '' : source,
            ),
        ],
      ),
  if (amaterasuPiccoliEnabled)
    Text(
      source,
      key: const Key('country-info-source'),
      style: const TextStyle(
        color: AmaterasuColors.textMuted,
        fontSize: AmaterasuTextSize.label,
      ),
    ),
];

class TripCountryInfoEntry extends StatelessWidget {
  const TripCountryInfoEntry({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
    required this.source,
  });

  final IconData icon;
  final String title, value, source;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: AmaterasuSpacing.sm2),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: AmaterasuColors.accentGold, size: 20),
        const SizedBox(width: AmaterasuSpacing.legacy10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: AmaterasuColors.textSecondary,
                  fontSize: AmaterasuTextSize.bodySmall,
                ),
              ),
              Text(
                value,
                style: const TextStyle(
                  color: AmaterasuColors.textPrimary,
                  fontSize: AmaterasuTextSize.legacy15,
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (source.isNotEmpty)
                Text(
                  source,
                  style: const TextStyle(
                    color: AmaterasuColors.textMuted,
                    fontSize: AmaterasuTextSize.label,
                  ),
                ),
            ],
          ),
        ),
      ],
    ),
  );
}
