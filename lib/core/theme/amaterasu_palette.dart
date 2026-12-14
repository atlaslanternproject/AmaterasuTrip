// Colori per ruolo (ThemeExtension) letti con context.amaterasu.<ruolo>:
// le schermate chiedono "testo secondario" o "superficie" e non un codice.
// Oggi c'è solo la tavolozza scura, presa da AmaterasuColors; un tema
// chiaro futuro avrà solo un'altra istanza di questa classe.

import 'package:flutter/material.dart';

import 'amaterasu_colors.dart';

@immutable
class AmaterasuPalette extends ThemeExtension<AmaterasuPalette> {
  const AmaterasuPalette({
    required this.brand,
    required this.accent,
    required this.background,
    required this.surface,
    required this.surfaceRaised,
    required this.surfaceCard,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.border,
    required this.borderStrong,
    required this.success,
    required this.warning,
    required this.error,
    required this.info,
  });

  final Color brand;
  final Color accent;
  final Color background;
  final Color surface;
  final Color surfaceRaised;
  final Color surfaceCard;
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;
  final Color border;
  final Color borderStrong;
  final Color success;
  final Color warning;
  final Color error;
  final Color info;

  /// The dark palette used today.
  static const dark = AmaterasuPalette(
    brand: AmaterasuColors.primary,
    accent: AmaterasuColors.accentBudget,
    background: AmaterasuColors.surfaceDeep,
    surface: AmaterasuColors.surface,
    surfaceRaised: AmaterasuColors.surfaceRaised,
    surfaceCard: AmaterasuColors.surfaceCard,
    textPrimary: AmaterasuColors.textPrimary,
    textSecondary: AmaterasuColors.textSecondary,
    textMuted: AmaterasuColors.textMuted,
    border: AmaterasuColors.borderWarm,
    borderStrong: AmaterasuColors.borderStrong,
    success: AmaterasuColors.success,
    warning: AmaterasuColors.accentAmber,
    error: AmaterasuColors.error,
    info: AmaterasuColors.accentGold,
  );

  @override
  AmaterasuPalette copyWith() => this;

  @override
  AmaterasuPalette lerp(ThemeExtension<AmaterasuPalette>? other, double t) =>
      this;
}

extension AmaterasuPaletteContext on BuildContext {
  /// The palette of the theme (dark when the theme has none, e.g. in tests).
  AmaterasuPalette get amaterasu =>
      Theme.of(this).extension<AmaterasuPalette>() ?? AmaterasuPalette.dark;
}
