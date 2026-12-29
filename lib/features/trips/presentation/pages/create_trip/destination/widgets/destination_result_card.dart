// Card di un risultato della ricerca destinazioni.

import 'package:flutter/material.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_legacy_surfaces.dart';
import 'package:amaterasutrip/core/theme/amaterasu_legacy_tones.dart';
import 'package:amaterasutrip/core/theme/amaterasu_legacy_veils.dart';

class DestinationResultCard extends StatelessWidget {
  const DestinationResultCard({
    super.key,
    required this.flag,
    required this.title,
    required this.subtitle,
    required this.isSelected,
    required this.onTap,
  });

  final String flag;
  final String title;
  final String subtitle;
  final bool isSelected;
  final VoidCallback onTap;

  static const Color _surfaceColor = AmaterasuColors.surfaceNeutral;
  static const Color _selectedSurfaceColor = AmaterasuLegacySurfaces.cFF211611;
  static const Color _borderColor = AmaterasuColors.surfaceHigh;
  static const Color _selectedBorderColor = AmaterasuLegacyTones.cFF9E452C;
  static const Color _creamColor = AmaterasuColors.textPrimary;
  static const Color _secondaryTextColor = AmaterasuColors.textSecondary;
  static const Color _accentColor = AmaterasuLegacyTones.cFFF07845;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AmaterasuRadius.legacy18),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOut,
          padding: const EdgeInsets.symmetric(
            horizontal: AmaterasuSpacing.md,
            vertical: AmaterasuSpacing.legacy15,
          ),
          decoration: BoxDecoration(
            color: isSelected ? _selectedSurfaceColor : _surfaceColor,
            borderRadius: BorderRadius.circular(AmaterasuRadius.legacy18),
            border: Border.all(
              color: isSelected ? _selectedBorderColor : _borderColor,
              width: isSelected ? 1.2 : 1,
            ),
            boxShadow: isSelected
                ? const [
                    BoxShadow(
                      color: AmaterasuLegacyVeils.c262F0B00,
                      blurRadius: 18,
                      spreadRadius: 1,
                    ),
                  ]
                : null,
          ),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AmaterasuLegacySurfaces.cFF120E0C,
                  borderRadius: BorderRadius.circular(AmaterasuRadius.md),
                  border: Border.all(
                    color: isSelected
                        ? AmaterasuLegacyTones.cFF653322
                        : _borderColor,
                  ),
                ),
                // Giro 20 (D2): a neutral icon, never an empty black box
                // (and Windows does not draw the flags).
                child: amaterasuPuntiMinoriEnabled
                    ? const Icon(
                        Icons.place_rounded,
                        key: Key('destination-result-icon'),
                        color: AmaterasuColors.accentBudget,
                      )
                    : Text(
                        flag,
                        style: const TextStyle(
                          fontSize: AmaterasuTextSize.legacy25,
                        ),
                      ),
              ),
              const SizedBox(width: AmaterasuSpacing.legacy14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: _creamColor,
                        fontSize: AmaterasuTextSize.legacy16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: AmaterasuSpacing.xs),
                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: _secondaryTextColor,
                        fontSize: AmaterasuTextSize.legacy12_5,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AmaterasuSpacing.sm2),
              AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                width: 26,
                height: 26,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isSelected ? _accentColor : Colors.transparent,
                  border: Border.all(
                    color: isSelected
                        ? _accentColor
                        : _secondaryTextColor.withValues(alpha: 0.45),
                  ),
                ),
                child: isSelected
                    ? const Icon(
                        Icons.check_rounded,
                        color: AmaterasuLegacySurfaces.cFF160C08,
                        size: 17,
                        weight: 700,
                      )
                    : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
