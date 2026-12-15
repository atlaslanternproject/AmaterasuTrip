// Pulsanti del tema completo (passo 1e): i 4 stili di AmaterasuButton
// (pieno arancio, contorno, solo testo, icona) più il contorno arancio del
// focus da tastiera. Usato solo con amaterasuNewThemeEnabled acceso.

import 'package:flutter/material.dart';

import '../../config/amaterasu_flags.dart';
import '../amaterasu_colors.dart';
import '../amaterasu_radius.dart';

final _shape = RoundedRectangleBorder(
  borderRadius: BorderRadius.circular(AmaterasuRadius.md),
);

/// Brand outline shown only when the button has keyboard focus.
WidgetStateProperty<BorderSide?> amaterasuFocusSide([BorderSide? normal]) =>
    WidgetStateProperty.resolveWith((states) {
      if (amaterasuKeyboardFocusEnabled &&
          states.contains(WidgetState.focused)) {
        return const BorderSide(color: AmaterasuColors.accentAmber, width: 2);
      }
      return normal;
    });

/// Filled (primary) button: the single orange of the app.
FilledButtonThemeData amaterasuFilledButtonTheme() => FilledButtonThemeData(
  style: FilledButton.styleFrom(
    backgroundColor: AmaterasuColors.accentBudget,
    foregroundColor: AmaterasuColors.onAccent,
    shape: _shape,
  ).copyWith(side: amaterasuFocusSide()),
);

/// Elevated button: same look as the filled one.
ElevatedButtonThemeData amaterasuElevatedButtonTheme() =>
    ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AmaterasuColors.accentBudget,
        foregroundColor: AmaterasuColors.onAccent,
        shape: _shape,
      ).copyWith(side: amaterasuFocusSide()),
    );

/// Outlined (secondary) button.
OutlinedButtonThemeData amaterasuOutlinedButtonTheme() =>
    OutlinedButtonThemeData(
      style:
          OutlinedButton.styleFrom(
            foregroundColor: AmaterasuColors.textPrimary,
            shape: _shape,
          ).copyWith(
            side: amaterasuFocusSide(
              const BorderSide(color: AmaterasuColors.borderAccent),
            ),
          ),
    );

/// Text (tertiary) button.
TextButtonThemeData amaterasuTextButtonTheme() => TextButtonThemeData(
  style: TextButton.styleFrom(
    foregroundColor: AmaterasuColors.textSecondary,
    shape: _shape,
  ).copyWith(side: amaterasuFocusSide()),
);

/// Icon button: minimum touch area 48.
IconButtonThemeData amaterasuIconButtonTheme() => IconButtonThemeData(
  style: IconButton.styleFrom(
    foregroundColor: AmaterasuColors.textSecondary,
    minimumSize: const Size(48, 48),
  ).copyWith(side: amaterasuFocusSide()),
);
