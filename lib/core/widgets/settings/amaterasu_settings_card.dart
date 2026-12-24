// Card espandibile usata nelle pagine delle impostazioni. Giro 11 (E1):
// con amaterasuImpostazioniUnicheEnabled è AmaterasuSettingsTile.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/widgets/cards/amaterasu_card_surface.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_legacy_surfaces.dart';
import 'package:amaterasutrip/core/theme/amaterasu_legacy_tones.dart';
import 'amaterasu_settings_tile.dart';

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
    this.danger = false,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final bool isExpanded;
  final List<Widget> children;
  final bool enabled;

  /// Giro 14 (punto 27): a destructive action (Elimina viaggio), red icon.
  final bool danger;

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
    // Giro 11 (E1): the one settings card for every page.
    if (amaterasuImpostazioniUnicheEnabled) {
      final open = enabled && isExpanded && children.isNotEmpty;
      return AmaterasuSettingsTile(
        icon: icon,
        title: title,
        subtitle: subtitle,
        onTap: onTap,
        enabled: enabled,
        danger: danger,
        expanded: open,
        below: open ? Column(children: _withSpacing(children)) : null,
      );
    }
    final effectiveCardColor = enabled ? _cardColor : _disabledCardColor;

    final effectiveBorderColor = enabled ? _borderColor : _disabledBorderColor;

    final effectiveIconColor = enabled
        ? (danger ? AmaterasuColors.error : _accentColor)
        : _disabledIconColor;

    final effectiveTitleColor = enabled ? _titleColor : _disabledTitleColor;

    final effectiveSubtitleColor = enabled
        ? _subtitleColor
        : _disabledSubtitleColor;

    final effectiveChevronColor = enabled
        ? _chevronColor
        : _disabledChevronColor;

    final showExpandedContent = enabled && isExpanded && children.isNotEmpty;

    // Card comune (decisione 7) quando è attiva; spenta resta com'è oggi.
    final look = AmaterasuCardSurface.lookOf(
      today: AmaterasuCardLook(
        color: effectiveCardColor,
        radius: AmaterasuRadius.md,
        border: effectiveBorderColor,
      ),
      common: enabled && amaterasuCommonCardsEnabled,
    );
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: enabled ? onTap : null,
        borderRadius: BorderRadius.circular(look.radius),
        child: Ink(
          decoration: look.decoration,
          child: AnimatedSize(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeInOut,
            alignment: Alignment.topCenter,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AmaterasuSpacing.md,
                    vertical: AmaterasuSpacing.legacy15,
                  ),
                  child: Row(
                    children: [
                      // Blocco D del sesto giro: quadrato pieno come le
                      // Impostazioni del viaggio e Altro.
                      if (amaterasuImpostazioniTavoleEnabled)
                        AmaterasuIconBadge(
                          icon: icon,
                          color: effectiveIconColor,
                          size: 44,
                          iconSize: 23,
                        )
                      else
                        Container(
                          width: 44,
                          height: 44,
                          decoration: ShapeDecoration(
                            shape: CircleBorder(
                              side: BorderSide(
                                color: effectiveIconColor.withValues(
                                  alpha: enabled ? 0.75 : 0.45,
                                ),
                              ),
                            ),
                          ),
                          child: Icon(
                            icon,
                            color: effectiveIconColor,
                            size: 23,
                          ),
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
                            ? (amaterasuRoundedIconsEnabled
                                  ? Icons.keyboard_arrow_down_rounded
                                  : Icons.keyboard_arrow_down)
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
