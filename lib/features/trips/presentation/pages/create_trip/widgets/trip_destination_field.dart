// Campo che apre la scelta della destinazione.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';

class TripDestinationField extends StatelessWidget {
  const TripDestinationField({
    super.key,
    required this.label,
    required this.hint,
    required this.destination,
    required this.onTap,
  });

  final String label;
  final String hint;
  final String? destination;
  final VoidCallback onTap;

  static const Color _surfaceColor = AmaterasuColors.surfaceNeutral;
  static const Color _borderColor = AmaterasuColors.surfaceHigh;
  static const Color _creamColor = AmaterasuColors.textPrimary;
  static const Color _secondaryTextColor = AmaterasuColors.textSecondary;

  @override
  Widget build(BuildContext context) {
    final hasDestination =
        destination != null && destination!.trim().isNotEmpty;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AmaterasuRadius.legacy17),
        child: Ink(
          padding: const EdgeInsets.symmetric(
            horizontal: AmaterasuSpacing.md,
            vertical: AmaterasuSpacing.legacy13,
          ),
          decoration: BoxDecoration(
            color: _surfaceColor,
            borderRadius: BorderRadius.circular(AmaterasuRadius.legacy17),
            border: Border.all(color: _borderColor),
          ),
          child: Row(
            children: [
              const Icon(
                (amaterasuRoundedIconsEnabled
                    ? Icons.location_on_rounded
                    : Icons.location_on_outlined),
                color: _creamColor,
                size: 24,
              ),
              const SizedBox(width: AmaterasuSpacing.legacy14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: const TextStyle(
                        color: _secondaryTextColor,
                        fontSize: AmaterasuTextSize.label,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: AmaterasuSpacing.xs),
                    Text(
                      hasDestination ? destination! : hint,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: hasDestination
                            ? _creamColor
                            : _secondaryTextColor.withValues(alpha: 0.55),
                        fontSize: AmaterasuTextSize.legacy16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AmaterasuSpacing.sm2),
              const Icon(
                Icons.chevron_right_rounded,
                color: _secondaryTextColor,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
