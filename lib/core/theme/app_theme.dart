// Tema Material 3 scuro dell'app, costruito dal colore primario, con i
// colori per ruolo (AmaterasuPalette, letti con context.amaterasu).

import 'package:flutter/material.dart';
import 'amaterasu_colors.dart';
import 'amaterasu_palette.dart';

final ThemeData appTheme = ThemeData(
  useMaterial3: true,
  scaffoldBackgroundColor: AmaterasuColors.background,
  colorScheme: ColorScheme.fromSeed(
    seedColor: AmaterasuColors.primary,
    brightness: Brightness.dark,
  ),
  extensions: const [AmaterasuPalette.dark],
);
