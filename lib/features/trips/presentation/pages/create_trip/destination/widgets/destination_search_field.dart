// Campo di ricerca della destinazione.

import 'package:flutter/material.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_legacy_tones.dart';

class DestinationSearchField extends StatelessWidget {
  const DestinationSearchField({
    super.key,
    required this.controller,
    required this.hint,
    required this.onChanged,
    this.autofocus = false,
  });

  /// Giro 20 (punto 36): the cursor already in the field.
  final bool autofocus;

  final TextEditingController controller;
  final String hint;
  final ValueChanged<String> onChanged;

  static const Color _surfaceColor = AmaterasuColors.surfaceNeutral;
  static const Color _borderColor = AmaterasuColors.borderWarm;
  static const Color _creamColor = AmaterasuColors.textPrimary;
  static const Color _secondaryTextColor = AmaterasuColors.textSecondary;
  static const Color _accentColor = AmaterasuLegacyTones.cFFD95C32;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      autofocus: autofocus,
      onChanged: onChanged,
      textInputAction: TextInputAction.search,
      style: const TextStyle(
        color: _creamColor,
        fontSize: AmaterasuTextSize.legacy15,
        fontWeight: FontWeight.w500,
      ),
      cursorColor: _accentColor,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(
          color: _secondaryTextColor.withValues(alpha: 0.62),
          fontSize: AmaterasuTextSize.legacy15,
          fontWeight: FontWeight.w400,
        ),
        prefixIcon: const Icon(
          Icons.search_rounded,
          color: _secondaryTextColor,
          size: 23,
        ),
        suffixIcon: controller.text.isNotEmpty
            ? IconButton(
                tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
                onPressed: () {
                  controller.clear();
                  onChanged('');
                },
                icon: const Icon(
                  Icons.close_rounded,
                  color: _secondaryTextColor,
                  size: 20,
                ),
              )
            : null,
        filled: true,
        fillColor: _surfaceColor,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AmaterasuSpacing.md,
          vertical: AmaterasuSpacing.legacy17,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AmaterasuRadius.legacy18),
          borderSide: const BorderSide(color: _borderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AmaterasuRadius.legacy18),
          borderSide: const BorderSide(color: _accentColor, width: 1.2),
        ),
      ),
    );
  }
}
