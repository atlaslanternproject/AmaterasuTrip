// Domande frequenti del Supporto (terzo giro, blocco D, tavola Supporto):
// gruppi con domande e risposte scritte a mano in lib/l10n (faq...), come
// le FAQ di AtlasLantern; testi APPROVATI il 16/12 (docs/v2.0.0/FAQ-BOZZA.md).
// "Senza rete" segue i Dati offline; la modifica in attesa la regola dei 3 giorni.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/widgets/settings/amaterasu_group_label.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

typedef SupportFaqGroup = (String title, List<(String q, String a)> items);

/// The groups in the order of the mockup; [offline] and [revisionRule]
/// follow the switches of the offline copy and of the 3-day rule.
List<SupportFaqGroup> supportFaq(
  AppLocalizations l, {
  bool offline = amaterasuOfflineEnabled,
  bool revisionRule = amaterasuSpeseV2Enabled,
  bool faqTrue = amaterasuDatiTestiEnabled,
}) => [
  (
    l.faqGroup1,
    [
      (l.faqQ1, l.faqA1),
      (l.faqQ2, l.faqA2),
      (l.faqQ3, l.faqA3),
      (l.faqQ4, l.faqA4),
    ],
  ),
  (
    l.faqGroup2,
    [
      // Giro 20 (punto 49): the answers that were no longer true.
      (l.faqQ5, faqTrue ? l.faqA5V2 : l.faqA5),
      (l.faqQ6, faqTrue ? l.faqA6V2 : l.faqA6),
      (l.faqQ7, faqTrue ? l.faqA7V2 : l.faqA7),
      (l.faqQ8, l.faqA8),
    ],
  ),
  (
    l.faqGroup3,
    [
      (l.faqQ9, l.faqA9),
      (l.faqQ10, faqTrue ? l.faqA10V2 : l.faqA10),
      (l.faqQ11, l.faqA11),
      (l.faqQ12, l.faqA12),
      if (revisionRule) (l.faqQ20, l.faqA20),
    ],
  ),
  (
    l.faqGroup4,
    [
      (l.faqQ13, l.faqA13),
      (l.faqQ14, faqTrue ? l.faqA14V2 : l.faqA14),
      (l.faqQ15, l.faqA15),
      (l.faqQ16, l.faqA16),
    ],
  ),
  (
    l.faqGroup5,
    [
      (l.faqQ17, offline ? l.faqA17Offline : l.faqA17),
      (l.faqQ18, l.faqA18),
      (l.faqQ19, l.faqA19),
    ],
  ),
];

/// Groups with only the questions or answers containing [query].
List<SupportFaqGroup> supportFaqFilter(
  List<SupportFaqGroup> groups,
  String query,
) {
  final q = query.trim().toLowerCase();
  if (q.isEmpty) return groups;
  return [
    for (final (title, items) in groups)
      if (items.where((i) => '${i.$1} ${i.$2}'.toLowerCase().contains(q))
          case final found when found.isNotEmpty)
        (title, found.toList()),
  ];
}

class SupportFaqSection extends StatefulWidget {
  const SupportFaqSection({super.key});

  @override
  State<SupportFaqSection> createState() => _SupportFaqSectionState();
}

class _SupportFaqSectionState extends State<SupportFaqSection> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final groups = supportFaqFilter(supportFaq(l10n), _query);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          key: const Key('support-faq-search'),
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.search_rounded),
            hintText: l10n.supportFaqSearch,
          ),
          onChanged: (v) => setState(() => _query = v),
        ),
        if (groups.isEmpty)
          Padding(
            padding: const EdgeInsets.only(top: AmaterasuSpacing.md),
            child: Text(
              l10n.supportFaqNone,
              key: const Key('support-faq-none'),
              style: const TextStyle(color: AmaterasuColors.textSecondary),
            ),
          ),
        for (final (title, items) in groups) ...[
          AmaterasuGroupLabel(title),
          for (final (q, a) in items)
            ExpansionTile(
              key: Key('support-faq-$q'),
              tilePadding: EdgeInsets.zero,
              childrenPadding: const EdgeInsets.only(
                bottom: AmaterasuSpacing.sm2,
              ),
              expandedCrossAxisAlignment: CrossAxisAlignment.start,
              title: Text(
                q,
                style: const TextStyle(
                  color: AmaterasuColors.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              children: [
                Text(
                  a,
                  style: const TextStyle(
                    color: AmaterasuColors.textSecondary,
                    fontSize: AmaterasuTextSize.bodySmall,
                  ),
                ),
              ],
            ),
        ],
      ],
    );
  }
}
