// Pillole, divisori, barra di navigazione, caricamento, selettori a
// segmenti e calendari del tema completo (passo 1e), dai token. Usato solo
// con amaterasuNewThemeEnabled acceso.

import 'package:flutter/material.dart';

import '../amaterasu_colors.dart';
import '../amaterasu_radius.dart';
import '../amaterasu_text.dart';

/// Chips (same colours as AmaterasuPill).
ChipThemeData amaterasuChipTheme() => ChipThemeData(
  backgroundColor: AmaterasuColors.surfacePill,
  selectedColor: AmaterasuColors.borderAccent,
  labelStyle: AmaterasuText.label.copyWith(color: AmaterasuColors.textPrimary),
  side: const BorderSide(color: AmaterasuColors.borderWarm),
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(AmaterasuRadius.pill),
  ),
);

/// Dividers.
const amaterasuDividerTheme = DividerThemeData(
  color: AmaterasuColors.borderWarm,
  thickness: 1,
  space: 1,
);

/// Bottom navigation bar.
NavigationBarThemeData amaterasuNavigationBarTheme() => NavigationBarThemeData(
  backgroundColor: AmaterasuColors.surfaceDeep,
  indicatorColor: AmaterasuColors.borderAccent,
  labelTextStyle: WidgetStatePropertyAll(
    AmaterasuText.label.copyWith(color: AmaterasuColors.textSecondary),
  ),
);

/// Loading indicators.
const amaterasuProgressTheme = ProgressIndicatorThemeData(
  color: AmaterasuColors.accentBudget,
  linearTrackColor: AmaterasuColors.borderTrack,
  circularTrackColor: AmaterasuColors.borderTrack,
);

/// Segmented buttons (Card / List and similar).
SegmentedButtonThemeData amaterasuSegmentedTheme() => SegmentedButtonThemeData(
  style: SegmentedButton.styleFrom(
    backgroundColor: AmaterasuColors.surfaceRaised,
    foregroundColor: AmaterasuColors.textSecondary,
    selectedBackgroundColor: AmaterasuColors.borderAccent,
    selectedForegroundColor: AmaterasuColors.textPrimary,
    side: const BorderSide(color: AmaterasuColors.borderWarm),
  ),
);

/// Date picker.
DatePickerThemeData amaterasuDatePickerTheme() => DatePickerThemeData(
  backgroundColor: AmaterasuColors.surfaceSheet,
  headerBackgroundColor: AmaterasuColors.surfaceRaised,
  headerForegroundColor: AmaterasuColors.textPrimary,
  todayBorder: const BorderSide(color: AmaterasuColors.accentBudget),
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(AmaterasuRadius.lg2),
  ),
);

/// Time picker.
TimePickerThemeData amaterasuTimePickerTheme() => TimePickerThemeData(
  backgroundColor: AmaterasuColors.surfaceSheet,
  dialBackgroundColor: AmaterasuColors.surfaceRaised,
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(AmaterasuRadius.lg2),
  ),
);
