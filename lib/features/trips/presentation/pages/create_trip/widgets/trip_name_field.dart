// Campo del nome del viaggio.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

class TripNameField extends StatelessWidget {
  const TripNameField({
    super.key,
    required this.controller,
    required this.label,
    required this.hint,
  });

  final TextEditingController controller;
  final String label;
  final String hint;

  static const Color _surfaceColor = AmaterasuColors.surfaceNeutral;
  static const Color _borderColor = AmaterasuColors.surfaceHigh;
  static const Color _creamColor = AmaterasuColors.textPrimary;
  static const Color _secondaryTextColor = AmaterasuColors.textSecondary;
  static const Color _accentColor = AmaterasuColors.accentBudget;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: _surfaceColor,
        borderRadius: BorderRadius.circular(AmaterasuRadius.legacy17),
        border: Border.all(color: _borderColor),
      ),
      padding: const EdgeInsets.fromLTRB(
        AmaterasuSpacing.md,
        AmaterasuSpacing.legacy10,
        AmaterasuSpacing.sm2,
        AmaterasuSpacing.legacy10,
      ),
      child: Row(
        children: [
          const Icon(
            (amaterasuRoundedIconsEnabled
                ? Icons.luggage_rounded
                : Icons.luggage_outlined),
            color: _creamColor,
            size: 24,
          ),
          const SizedBox(width: AmaterasuSpacing.legacy14),
          Expanded(
            child: TextField(
              controller: controller,
              cursorColor: _accentColor,
              style: const TextStyle(
                color: _creamColor,
                fontSize: AmaterasuTextSize.legacy16,
                fontWeight: FontWeight.w500,
              ),
              decoration: InputDecoration(
                border: InputBorder.none,
                // Giro 20 (S103): one border only, the one of the box (the
                // theme of the fields would draw a second one inside).
                enabledBorder: amaterasuPuntiMinoriEnabled
                    ? InputBorder.none
                    : null,
                focusedBorder: amaterasuPuntiMinoriEnabled
                    ? InputBorder.none
                    : null,
                filled: amaterasuPuntiMinoriEnabled ? false : null,
                isDense: true,
                labelText: label,
                labelStyle: const TextStyle(
                  color: _secondaryTextColor,
                  fontSize: AmaterasuTextSize.body,
                ),
                hintText: hint,
                hintStyle: TextStyle(
                  color: _secondaryTextColor.withValues(alpha: 0.55),
                ),
              ),
            ),
          ),
          if (controller.text.isNotEmpty)
            IconButton(
              tooltip: AppLocalizations.of(context)!.uiClear,
              onPressed: controller.clear,
              visualDensity: VisualDensity.compact,
              icon: const Icon(
                Icons.cancel_rounded,
                color: _secondaryTextColor,
                size: 19,
              ),
            ),
        ],
      ),
    );
  }
}
