// Testi del tema completo (passo 1e): la scala di AmaterasuText messa nei
// ruoli di Material, con i colori crema dei token. Usato solo con
// amaterasuNewThemeEnabled acceso. Titoli in Noto Serif (AmaterasuFonts.title,
// decisione 9 del 15/12/2026 notte) anche nella barra in alto.

import 'package:flutter/material.dart';

import '../amaterasu_colors.dart';
import '../amaterasu_fonts.dart';
import '../amaterasu_text.dart';

/// Text theme built only from AmaterasuText and AmaterasuColors.
TextTheme amaterasuTextTheme(TextTheme base) {
  const primary = AmaterasuColors.textPrimary;
  const secondary = AmaterasuColors.textSecondary;
  const serif = AmaterasuFonts.title;
  return base.copyWith(
    displaySmall: AmaterasuText.display.copyWith(
      color: primary,
      fontFamily: serif,
    ),
    headlineSmall: AmaterasuText.display.copyWith(
      color: primary,
      fontFamily: serif,
    ),
    titleLarge: AmaterasuText.title.copyWith(color: primary, fontFamily: serif),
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
