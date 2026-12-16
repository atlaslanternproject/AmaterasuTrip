// Selettore dell'archivio cloud nella creazione del viaggio.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';

class TripCloudSelector extends StatelessWidget {
  const TripCloudSelector({
    super.key,
    required this.sectionLabel,
    required this.title,
    required this.subtitle,
    required this.configuredLabel,
    required this.onTap,
    this.selectedProvider,
  });

  final String sectionLabel;
  final String title;
  final String subtitle;
  final String configuredLabel;
  final String? selectedProvider;
  final VoidCallback onTap;

  static const Color _surfaceColor = AmaterasuColors.surfaceNeutral;
  static const Color _borderColor = AmaterasuColors.surfaceHigh;
  static const Color _creamColor = AmaterasuColors.textPrimary;
  static const Color _secondaryTextColor = AmaterasuColors.textSecondary;
  static const Color _accentColor = AmaterasuColors.accentBudget;

  @override
  Widget build(BuildContext context) {
    final hasProvider =
        selectedProvider != null && selectedProvider!.trim().isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(
            left: AmaterasuSpacing.xs,
            bottom: AmaterasuSpacing.legacy9,
          ),
          child: Text(
            sectionLabel,
            style: const TextStyle(
              color: _secondaryTextColor,
              fontSize: AmaterasuTextSize.legacy11,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.2,
            ),
          ),
        ),
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(AmaterasuRadius.legacy17),
            child: Ink(
              padding: const EdgeInsets.all(AmaterasuSpacing.md),
              decoration: BoxDecoration(
                color: _surfaceColor,
                borderRadius: BorderRadius.circular(AmaterasuRadius.legacy17),
                border: Border.all(
                  color: hasProvider
                      ? _accentColor.withValues(alpha: 0.75)
                      : _borderColor,
                  width: hasProvider ? 1.4 : 1,
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 46,
                    height: 46,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: hasProvider
                          ? _accentColor.withValues(alpha: 0.16)
                          : AmaterasuColors.surfaceRaised,
                      borderRadius: BorderRadius.circular(
                        AmaterasuRadius.legacy13,
                      ),
                    ),
                    child: Icon(
                      hasProvider
                          ? Icons.cloud_done_rounded
                          : (amaterasuRoundedIconsEnabled
                                ? Icons.cloud_rounded
                                : Icons.cloud_outlined),
                      color: hasProvider ? _accentColor : _creamColor,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: AmaterasuSpacing.legacy14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (hasProvider) ...[
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AmaterasuSpacing.sm,
                              vertical: AmaterasuSpacing.xs,
                            ),
                            decoration: BoxDecoration(
                              color: _accentColor.withValues(alpha: 0.14),
                              borderRadius: BorderRadius.circular(
                                AmaterasuRadius.lg2,
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.check_circle_rounded,
                                  color: _accentColor,
                                  size: 14,
                                ),
                                SizedBox(width: AmaterasuSpacing.legacy5),
                                Text(
                                  configuredLabel,
                                  style: const TextStyle(
                                    color: _accentColor,
                                    fontSize: AmaterasuTextSize.legacy10,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 0.8,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: AmaterasuSpacing.legacy7),
                        ],
                        Text(
                          hasProvider ? selectedProvider! : title,
                          style: TextStyle(
                            color: _creamColor,
                            fontSize: hasProvider ? 16 : 15,
                            fontWeight: hasProvider
                                ? FontWeight.w700
                                : FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: AmaterasuSpacing.xs),
                        Text(
                          subtitle,
                          style: const TextStyle(
                            color: _secondaryTextColor,
                            fontSize: AmaterasuTextSize.label,
                            height: 1.35,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AmaterasuSpacing.sm2),
                  Icon(
                    hasProvider
                        ? (amaterasuRoundedIconsEnabled
                              ? Icons.edit_rounded
                              : Icons.edit_outlined)
                        : Icons.chevron_right_rounded,
                    color: hasProvider ? _accentColor : _secondaryTextColor,
                    size: hasProvider ? 20 : 24,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
