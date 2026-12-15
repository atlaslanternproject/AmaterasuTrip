// Card espandibile usata nelle pagine delle impostazioni.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_legacy_surfaces.dart';
import 'package:amaterasutrip/core/theme/amaterasu_legacy_tones.dart';

class AmaterasuSettingsCard extends StatelessWidget {
  const AmaterasuSettingsCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.isExpanded = false,
    this.children = const [],
    this.enabled = true,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final bool isExpanded;
  final List<Widget> children;
  final bool enabled;

  static const Color _cardColor = AmaterasuColors.surface;
  static const Color _borderColor = AmaterasuColors.borderWarm;
  static const Color _accentColor = AmaterasuColors.accentSettings;
  static const Color _titleColor = AmaterasuColors.textPrimary;
  static const Color _subtitleColor = AmaterasuColors.textMuted;
  static const Color _chevronColor = AmaterasuColors.textWarm;

  static const Color _disabledCardColor = AmaterasuLegacySurfaces.cFF171412;
  static const Color _disabledBorderColor = AmaterasuLegacySurfaces.cFF2B2724;
  static const Color _disabledIconColor = AmaterasuLegacyTones.cFF6D6761;
  static const Color _disabledTitleColor = AmaterasuLegacyTones.cFF77716B;
  static const Color _disabledSubtitleColor = AmaterasuLegacyTones.cFF5F5A55;
  static const Color _disabledChevronColor = AmaterasuLegacyTones.cFF5F5A55;

  @override
  Widget build(BuildContext context) {
    final effectiveCardColor = enabled ? _cardColor : _disabledCardColor;

    final effectiveBorderColor = enabled ? _borderColor : _disabledBorderColor;

    final effectiveIconColor = enabled ? _accentColor : _disabledIconColor;

    final effectiveTitleColor = enabled ? _titleColor : _disabledTitleColor;

    final effectiveSubtitleColor = enabled
        ? _subtitleColor
        : _disabledSubtitleColor;

    final effectiveChevronColor = enabled
        ? _chevronColor
        : _disabledChevronColor;

    final showExpandedContent = enabled && isExpanded && children.isNotEmpty;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: enabled ? onTap : null,
        borderRadius: BorderRadius.circular(AmaterasuRadius.md),
        child: Ink(
          decoration: BoxDecoration(
            color: effectiveCardColor,
            borderRadius: BorderRadius.circular(AmaterasuRadius.md),
            border: Border.all(color: effectiveBorderColor, width: 1),
          ),
          child: AnimatedSize(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeInOut,
            alignment: Alignment.topCenter,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AmaterasuSpacing.md,
                    vertical: 15,
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: effectiveIconColor.withValues(
                              alpha: enabled ? 0.75 : 0.45,
                            ),
                          ),
                        ),
                        child: Icon(icon, color: effectiveIconColor, size: 23),
                      ),
                      const SizedBox(width: AmaterasuSpacing.legacy14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              title,
                              style: TextStyle(
                                color: effectiveTitleColor,
                                fontSize: AmaterasuTextSize.legacy16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: AmaterasuSpacing.xs),
                            Text(
                              subtitle,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: effectiveSubtitleColor,
                                fontSize: AmaterasuTextSize.label,
                                height: 1.25,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: AmaterasuSpacing.legacy10),
                      Icon(
                        enabled && isExpanded
                            ? Icons.keyboard_arrow_down
                            : (amaterasuRoundedIconsEnabled
                                  ? Icons.chevron_right_rounded
                                  : Icons.chevron_right),
                        color: effectiveChevronColor,
                        size: 24,
                      ),
                    ],
                  ),
                ),
                if (showExpandedContent)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      AmaterasuSpacing.md,
                      0,
                      AmaterasuSpacing.md,
                      AmaterasuSpacing.md,
                    ),
                    child: Column(children: _withSpacing(children)),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _withSpacing(List<Widget> widgets) {
    final result = <Widget>[];

    for (var i = 0; i < widgets.length; i++) {
      result.add(widgets[i]);

      if (i < widgets.length - 1) {
        result.add(const SizedBox(height: AmaterasuSpacing.sm));
      }
    }

    return result;
  }
}
