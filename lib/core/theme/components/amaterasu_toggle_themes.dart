// Interruttori, caselle e pallini (giro 14, punto 6): acceso = arancio
// dell'app. Prima mancavano e Flutter li faceva rosa (dal colore primario).

import 'package:flutter/material.dart';

import '../amaterasu_colors.dart';

WidgetStateProperty<Color?> _when(Color on, Color? off) =>
    WidgetStateProperty.resolveWith(
      (s) => s.contains(WidgetState.selected) ? on : off,
    );

SwitchThemeData amaterasuSwitchTheme() => SwitchThemeData(
  thumbColor: _when(AmaterasuColors.textPrimary, AmaterasuColors.textSecondary),
  trackColor: _when(AmaterasuColors.accentOrange, AmaterasuColors.surfaceDeep),
  trackOutlineColor: _when(
    AmaterasuColors.accentOrange,
    AmaterasuColors.borderStrong,
  ),
);

CheckboxThemeData amaterasuCheckboxTheme() => CheckboxThemeData(
  fillColor: _when(AmaterasuColors.accentOrange, null),
  checkColor: WidgetStatePropertyAll(AmaterasuColors.background),
);

RadioThemeData amaterasuRadioTheme() => RadioThemeData(
  fillColor: _when(AmaterasuColors.accentOrange, AmaterasuColors.textSecondary),
);
