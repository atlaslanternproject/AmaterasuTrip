// Testi del tema completo (passo 1e): la scala di AmaterasuText messa nei
// ruoli di Material, con i colori crema dei token. Usato solo con
// amaterasuNewThemeEnabled acceso.

import 'package:flutter/material.dart';

import '../amaterasu_colors.dart';
import '../amaterasu_text.dart';

/// Text theme built only from AmaterasuText and AmaterasuColors.
TextTheme amaterasuTextTheme(TextTheme base) {
  const primary = AmaterasuColors.textPrimary;
  const secondary = AmaterasuColors.textSecondary;
  return base.copyWith(
    displaySmall: AmaterasuText.display.copyWith(color: primary),
    headlineSmall: AmaterasuText.display.copyWith(color: primary),
    titleLarge: AmaterasuText.title.copyWith(color: primary),
    titleMedium: AmaterasuText.section.copyWith(color: primary),
    titleSmall: AmaterasuText.body.copyWith(
      color: primary,
      fontWeight: FontWeight.w600,
    ),
    bodyLarge: AmaterasuText.body.copyWith(color: primary),
    bodyMedium: AmaterasuText.body.copyWith(color: primary),
    bodySmall: AmaterasuText.bodySmall.copyWith(color: secondary),
    labelLarge: AmaterasuText.body.copyWith(fontWeight: FontWeight.w600),
    labelMedium: AmaterasuText.label.copyWith(color: secondary),
    labelSmall: AmaterasuText.label.copyWith(color: secondary),
  );
}
