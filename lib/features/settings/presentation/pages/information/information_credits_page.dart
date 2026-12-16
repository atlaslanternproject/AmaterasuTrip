// Riconoscimenti: team e tecnologie usate.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';

import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';

class InformationCreditsPage extends StatelessWidget {
  const InformationCreditsPage({super.key});

  static const Color _sectionColor = AmaterasuColors.surface;
  static const Color _borderColor = AmaterasuColors.borderWarm;
  static const Color _accentColor = AmaterasuColors.accentSettings;
  static const Color _titleColor = AmaterasuColors.textPrimary;
  static const Color _subtitleColor = AmaterasuColors.textMuted;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      children: [
        _InformationCreditsSubItem(
          icon: (amaterasuRoundedIconsEnabled
              ? Icons.groups_rounded
              : Icons.groups_outlined),
          title: l10n.informationCreditsDevelopedBy,
          subtitle: l10n.informationCreditsTeam,
        ),
        const SizedBox(height: AmaterasuSpacing.legacy10),
        _InformationCreditsSubItem(
          icon: (amaterasuRoundedIconsEnabled
              ? Icons.code_rounded
              : Icons.code_outlined),
          title: l10n.informationCreditsTechnologies,
          subtitle: l10n.informationCreditsTechnologiesSubtitle,
        ),
      ],
    );
  }
}

class _InformationCreditsSubItem extends StatelessWidget {
  const _InformationCreditsSubItem({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: InformationCreditsPage._sectionColor,
        borderRadius: BorderRadius.circular(AmaterasuRadius.sm2),
        border: Border.all(
          color: InformationCreditsPage._borderColor,
          width: 1,
        ),
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: AmaterasuSpacing.legacy14,
        vertical: AmaterasuSpacing.legacy13,
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: InformationCreditsPage._accentColor.withValues(
                  alpha: 0.65,
                ),
              ),
            ),
            child: Icon(
              icon,
              color: InformationCreditsPage._accentColor,
              size: 20,
            ),
          ),
          const SizedBox(width: AmaterasuSpacing.legacy14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: InformationCreditsPage._titleColor,
                    fontSize: AmaterasuTextSize.legacy15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: AmaterasuSpacing.xs),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: InformationCreditsPage._subtitleColor,
                    fontSize: AmaterasuTextSize.label,
                    height: 1.25,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
