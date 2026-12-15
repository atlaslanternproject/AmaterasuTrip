// Popup, pannelli, messaggi, suggerimenti e menu del tema completo (passo
// 1e), con superfici, raggi e testi dai token. Usato solo con
// amaterasuNewThemeEnabled acceso.

import 'package:flutter/material.dart';

import '../amaterasu_colors.dart';
import '../amaterasu_radius.dart';
import '../amaterasu_text.dart';

RoundedRectangleBorder _rounded(double radius) => RoundedRectangleBorder(
  borderRadius: BorderRadius.circular(radius),
  side: const BorderSide(color: AmaterasuColors.borderWarm),
);

/// Centred popups.
DialogThemeData amaterasuDialogTheme() => DialogThemeData(
  backgroundColor: AmaterasuColors.surfaceSheet,
  shape: _rounded(AmaterasuRadius.lg2),
  titleTextStyle: AmaterasuText.title.copyWith(
    color: AmaterasuColors.textPrimary,
  ),
  contentTextStyle: AmaterasuText.body.copyWith(
    color: AmaterasuColors.textSecondary,
  ),
);

/// Panels (they will become centred cards in step 5f).
BottomSheetThemeData amaterasuBottomSheetTheme() => const BottomSheetThemeData(
  backgroundColor: AmaterasuColors.surfaceSheet,
  showDragHandle: true,
  dragHandleColor: AmaterasuColors.borderStrong,
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.vertical(
      top: Radius.circular(AmaterasuRadius.lg2),
    ),
  ),
);

/// Short messages still shown as a bar.
SnackBarThemeData amaterasuSnackBarTheme() => SnackBarThemeData(
  backgroundColor: AmaterasuColors.surfaceTooltip,
  contentTextStyle: AmaterasuText.body.copyWith(
    color: AmaterasuColors.textPrimary,
  ),
  behavior: SnackBarBehavior.floating,
  shape: _rounded(AmaterasuRadius.sm2),
);

/// Tooltips.
TooltipThemeData amaterasuTooltipTheme() => TooltipThemeData(
  decoration: BoxDecoration(
    color: AmaterasuColors.surfaceTooltip,
    borderRadius: BorderRadius.circular(AmaterasuRadius.sm),
  ),
  textStyle: AmaterasuText.label.copyWith(color: AmaterasuColors.textPrimary),
);

/// "Three dots" menus.
PopupMenuThemeData amaterasuPopupMenuTheme() => PopupMenuThemeData(
  color: AmaterasuColors.surfaceSheet,
  shape: _rounded(AmaterasuRadius.sm2),
  textStyle: AmaterasuText.body.copyWith(color: AmaterasuColors.textPrimary),
);
