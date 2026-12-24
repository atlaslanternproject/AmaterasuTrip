// Tema Material 3 scuro dell'app, costruito dal colore primario, con i
// colori per ruolo (AmaterasuPalette, letti con context.amaterasu). Con
// amaterasuNewThemeEnabled si aggiunge il tema completo (components/).
// Giro 11: un solo AppBarTheme (barra del colore della pagina).

import 'package:flutter/material.dart';

import '../config/amaterasu_flags.dart';
import 'amaterasu_colors.dart';
import 'amaterasu_palette.dart';
import 'components/amaterasu_button_themes.dart';
import 'components/amaterasu_input_theme.dart';
import 'components/amaterasu_misc_themes.dart';
import 'components/amaterasu_overlay_themes.dart';
import 'components/amaterasu_text_theme.dart';
import 'components/amaterasu_toggle_themes.dart';

final ThemeData _baseTheme = ThemeData(
  useMaterial3: true,
  scaffoldBackgroundColor: AmaterasuColors.background,
  colorScheme: ColorScheme.fromSeed(
    seedColor: AmaterasuColors.primary,
    brightness: Brightness.dark,
  ),
  extensions: const [AmaterasuPalette.dark],
  // Giro 11 (B2): one bar for every page, the colour of the page, also
  // while the content scrolls under it (no Material 3 tint or shadow).
  appBarTheme: amaterasuPopupBarraEnabled
      ? const AppBarTheme(
          backgroundColor: AmaterasuColors.page,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          scrolledUnderElevation: 0,
        )
      : null,
);

/// The app theme: today's one, plus the full one when the switch is on.
final ThemeData appTheme = amaterasuNewThemeEnabled
    ? amaterasuFullTheme(_baseTheme)
    : _baseTheme;

/// Full theme (step 1e): every component takes its look from the tokens.
ThemeData amaterasuFullTheme(ThemeData base) => base.copyWith(
  textTheme: amaterasuTextTheme(base.textTheme),
  inputDecorationTheme: amaterasuInputThemeWithBorders(),
  filledButtonTheme: amaterasuFilledButtonTheme(),
  elevatedButtonTheme: amaterasuElevatedButtonTheme(),
  outlinedButtonTheme: amaterasuOutlinedButtonTheme(),
  textButtonTheme: amaterasuTextButtonTheme(),
  iconButtonTheme: amaterasuIconButtonTheme(),
  dialogTheme: amaterasuDialogTheme(),
  bottomSheetTheme: amaterasuBottomSheetTheme(),
  snackBarTheme: amaterasuSnackBarTheme(),
  tooltipTheme: amaterasuTooltipTheme(),
  popupMenuTheme: amaterasuPopupMenuTheme(),
  chipTheme: amaterasuChipTheme(),
  dividerTheme: amaterasuDividerTheme,
  navigationBarTheme: amaterasuNavigationBarTheme(),
  progressIndicatorTheme: amaterasuProgressTheme,
  segmentedButtonTheme: amaterasuSegmentedTheme(),
  datePickerTheme: amaterasuDatePickerTheme(),
  timePickerTheme: amaterasuTimePickerTheme(),
  switchTheme: amaterasuSwitchTheme(),
  checkboxTheme: amaterasuCheckboxTheme(),
  radioTheme: amaterasuRadioTheme(),
  focusColor: AmaterasuColors.accentAmber.withValues(alpha: 0.24),
);
