// Campi del tema completo (passo 1e): stesso aspetto di AmaterasuTextField
// (fondo leggero, nessun bordo, bordo arancio quando il campo è attivo).
// Usato solo con amaterasuNewThemeEnabled acceso.

import 'package:flutter/material.dart';

import '../amaterasu_colors.dart';
import '../amaterasu_radius.dart';
import '../amaterasu_spacing.dart';

OutlineInputBorder _border([BorderSide side = BorderSide.none]) =>
    OutlineInputBorder(
      borderRadius: BorderRadius.circular(AmaterasuRadius.md),
      borderSide: side,
    );

/// Input decoration theme taken from the tokens.
const amaterasuInputTheme = InputDecorationThemeData(
  filled: true,
  fillColor: AmaterasuColors.card,
  hintStyle: TextStyle(color: AmaterasuColors.white54),
  labelStyle: TextStyle(color: AmaterasuColors.textSecondary),
  floatingLabelStyle: TextStyle(color: AmaterasuColors.accentBudget),
  helperStyle: TextStyle(color: AmaterasuColors.textMuted),
  errorStyle: TextStyle(color: AmaterasuColors.error),
  prefixIconColor: AmaterasuColors.white54,
  suffixIconColor: AmaterasuColors.white54,
  contentPadding: EdgeInsets.symmetric(
    horizontal: AmaterasuSpacing.md,
    vertical: AmaterasuSpacing.sm2,
  ),
);

/// The theme with its borders (they cannot be const).
InputDecorationThemeData amaterasuInputThemeWithBorders() =>
    amaterasuInputTheme.copyWith(
      border: _border(),
      enabledBorder: _border(),
      disabledBorder: _border(),
      focusedBorder: _border(
        const BorderSide(color: AmaterasuColors.primary, width: 1.5),
      ),
      errorBorder: _border(const BorderSide(color: AmaterasuColors.error)),
      focusedErrorBorder: _border(
        const BorderSide(color: AmaterasuColors.error, width: 1.5),
      ),
    );
