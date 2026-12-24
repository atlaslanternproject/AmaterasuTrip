// Superfici e bordi scuri "legacy" (token del tema).
// Colori scritti a mano nei file fino al 15/12/2026, raccolti qui con il
// loro codice: spento il tema nuovo restano identici, acceso diventano il
// ruolo più vicino di AmaterasuColors (i trasparenti restano uguali).

import 'package:flutter/material.dart';

import '../config/amaterasu_flags.dart';
import 'amaterasu_colors.dart';

abstract final class AmaterasuLegacySurfaces {
  static const cFF090605 = amaterasuNewThemeEnabled
      ? AmaterasuColors.surfaceBlack
      : Color(0xFF090605);
  static const cFF0C0807 = amaterasuNewThemeEnabled
      ? AmaterasuColors.surfaceBlack
      : Color(0xFF0C0807);
  static const cFF0D0908 = amaterasuNewThemeEnabled
      ? AmaterasuColors.surfaceDeep
      : Color(0xFF0D0908);
  static const cFF0F0B09 = amaterasuNewThemeEnabled
      ? AmaterasuColors.surfaceDeep
      : Color(0xFF0F0B09);
  static const cFF100907 = amaterasuNewThemeEnabled
      ? AmaterasuColors.surfaceDeep
      : Color(0xFF100907);
  static const cFF120E0B = amaterasuNewThemeEnabled
      ? AmaterasuColors.surfaceDeep
      : Color(0xFF120E0B);
  static const cFF120E0C = amaterasuNewThemeEnabled
      ? AmaterasuColors.surfaceDeep
      : Color(0xFF120E0C);
  static const cFF14100E = amaterasuNewThemeEnabled
      ? AmaterasuColors.surfaceDeep
      : Color(0xFF14100E);
  static const cFF160B07 = amaterasuNewThemeEnabled
      ? AmaterasuColors.background
      : Color(0xFF160B07);
  static const cFF160C08 = amaterasuNewThemeEnabled
      ? AmaterasuColors.background
      : Color(0xFF160C08);
  static const cFF160D0A = amaterasuNewThemeEnabled
      ? AmaterasuColors.background
      : Color(0xFF160D0A);
  static const cFF17100D = amaterasuNewThemeEnabled
      ? AmaterasuColors.surfaceWarm
      : Color(0xFF17100D);
  static const cFF171412 = amaterasuNewThemeEnabled
      ? AmaterasuColors.surface
      : Color(0xFF171412);
  static const cFF18100D = amaterasuNewThemeEnabled
      ? AmaterasuColors.surfaceWarm
      : Color(0xFF18100D);
  static const cFF1C100D = amaterasuNewThemeEnabled
      ? AmaterasuColors.surfaceWarm
      : Color(0xFF1C100D);
  static const cFF1C1E26 = amaterasuNewThemeEnabled
      ? AmaterasuColors.surfaceRaised
      : Color(0xFF1C1E26);
  static const cFF1D100C = amaterasuNewThemeEnabled
      ? AmaterasuColors.surfaceWarm
      : Color(0xFF1D100C);
  static const cFF21100C = amaterasuNewThemeEnabled
      ? AmaterasuColors.surfaceWarm
      : Color(0xFF21100C);
  static const cFF211611 = amaterasuNewThemeEnabled
      ? AmaterasuColors.surfaceSheet
      : Color(0xFF211611);
  static const cFF211812 = amaterasuNewThemeEnabled
      ? AmaterasuColors.surfaceSheet
      : Color(0xFF211812);
  static const cFF211A16 = amaterasuNewThemeEnabled
      ? AmaterasuColors.surfaceSheet
      : Color(0xFF211A16);
  static const cFF221915 = amaterasuNewThemeEnabled
      ? AmaterasuColors.surfaceCard
      : Color(0xFF221915);
  static const cFF281D17 = amaterasuNewThemeEnabled
      ? AmaterasuColors.surfaceRaised
      : Color(0xFF281D17);
  static const cFF2A1711 = amaterasuNewThemeEnabled
      ? AmaterasuColors.surfaceCard
      : Color(0xFF2A1711);
  static const cFF2B2724 = amaterasuNewThemeEnabled
      ? AmaterasuColors.borderWarm
      : Color(0xFF2B2724);
  static const cFF302018 = amaterasuNewThemeEnabled
      ? AmaterasuColors.surfaceRaised
      : Color(0xFF302018);
  static const cFF30231B = amaterasuNewThemeEnabled
      ? AmaterasuColors.borderWarm
      : Color(0xFF30231B);
  static const cFF30231C = amaterasuNewThemeEnabled
      ? AmaterasuColors.borderWarm
      : Color(0xFF30231C);
  static const cFF35160F = amaterasuNewThemeEnabled
      ? AmaterasuColors.backgroundSecondary
      : Color(0xFF35160F);
  static const cFF351711 = amaterasuNewThemeEnabled
      ? AmaterasuColors.backgroundSecondary
      : Color(0xFF351711);
  static const cFF352820 = amaterasuNewThemeEnabled
      ? AmaterasuColors.borderWarm
      : Color(0xFF352820);
  static const cFF36271E = amaterasuNewThemeEnabled
      ? AmaterasuColors.borderWarm
      : Color(0xFF36271E);
  static const cFF38271E = amaterasuNewThemeEnabled
      ? AmaterasuColors.borderWarm
      : Color(0xFF38271E);
  static const cFF3A1A12 = amaterasuNewThemeEnabled
      ? AmaterasuColors.backgroundSecondary
      : Color(0xFF3A1A12);
  static const cFF3A211B = amaterasuNewThemeEnabled
      ? AmaterasuColors.borderWarm
      : Color(0xFF3A211B);
  static const cFF3A302B = amaterasuNewThemeEnabled
      ? AmaterasuColors.borderWarm
      : Color(0xFF3A302B);

  /// Popup "Idea già presente" della bucket list (giro 14: stesso colore
  /// di prima, spostato qui dal file dell'editor).
  static const cFF261C17 = Color(0xFF261C17);
}
