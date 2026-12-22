// Colori dell'app: colori del tema e tavolozza delle schermate
// (testi crema, superfici brune, bordi e accenti arancio).
// Usare questi token invece di scrivere i colori a mano.

import 'package:flutter/material.dart';

import '../config/amaterasu_flags.dart';

class AmaterasuColors {
  AmaterasuColors._();
  static const background = Color(0xFF1A0B08);
  static const backgroundSecondary = Color(0xFF3A120D);
  static const primary = Color(0xFFE5482E);
  static const card = Color(0x0DFFFFFF);
  static const border = Color(0x26FFFFFF);
  static const white = Colors.white;
  static const white54 = Colors.white54;
  // Ottavo giro, blocco I (P35, R5): "done" and "booked" in a warm
  // Amaterasu tone, no green outside the palette.
  static const success = amaterasuAncoraVeriEnabled
      ? Color(0xFFF2B45C)
      : Color(0xFF3DBE6C);
  static const error = Color(0xFFE25555);

  // ---------------------------------------------------------------
  // Tavolozza delle schermate (audit 2026-11).
  // Stessi valori esatti dei colori che prima erano scritti a mano
  // in più file (almeno 3 usi). I colori usati 1-2 volte restano
  // scritti nel file che li usa.
  // ---------------------------------------------------------------

  // Testi
  static const textPrimary = Color(0xFFF2E7D5);
  static const textCream = Color(0xFFF5E9DA);
  static const textSecondary = Color(0xFFB7A99B);
  static const textMuted = Color(0xFF9E9287);
  static const textWarm = Color(0xFFB89B7A);

  /// Icon of the info pills (AmaterasuPill), as in the bucket list card.
  static const textPill = Color(0xFFC4B2A3);

  // Sfondi e superfici
  static const surfaceBlack = Color(0xFF080605);
  static const surfaceDeep = Color(0xFF100C0A);

  /// Page background (blocco A, 16/12): the shell colour, edge to edge,
  /// when amaterasuSpacesV2Enabled is on; the old dark page otherwise.
  static const page = amaterasuSpacesV2Enabled ? background : surfaceDeep;
  static const pageBlack = amaterasuSpacesV2Enabled ? background : surfaceBlack;

  /// Popups of block B (tavola PopElimina): border, Hikari's bubble, the
  /// veil behind and the shadow.
  static const popupBorder = Color(0xFF68402B);
  static const popupBubble = Color(0xFF2A1E18);
  static const popupBubbleBorder = Color(0xFF49352A);
  static const popupVeil = Color(0xB8050302);
  static const popupShadow = Color(0x99000000);
  static const surfaceDeepOverlay = Color(0xE6100C0A);
  static const surface = Color(0xFF1A1512);
  static const surfaceNeutral = Color(0xFF1A1715);
  static const surfaceWarm = Color(0xFF1A1310);
  static const surfaceSheet = Color(0xFF211914);
  static const surfaceCard = Color(0xFF231915);
  static const surfaceRaised = Color(0xFF241A16);
  static const surfaceTooltip = Color(0xFF30231E);
  static const surfaceHigh = Color(0xFF332824);

  /// Background of the info pills (AmaterasuPill).
  static const surfacePill = Color(0xFF30241D);

  // Bordi e tracce
  static const borderWarm = Color(0xFF3A2A20);
  static const borderTrack = Color(0xFF49312B);
  static const borderStrong = Color(0xFF49352A);
  static const borderAccent = Color(0xFF5A3023);
  static const borderOrange = Color(0xFF68402B);

  // Accenti. Con il tema nuovo (amaterasuNewThemeEnabled) gli arancioni
  // quasi uguali diventano uno solo (accentOrange); i loro nomi si tolgono
  // dopo l'ok sull'anteprima, perché spenti devono restare identici.
  static const accentBudget = Color(0xFFD96C32);

  /// Text on the filled orange buttons (step 6b): dark 1A0B08 (5.6:1) with
  /// amaterasuReadableButtonsEnabled, white as today otherwise.
  static const onAccent = amaterasuReadableButtonsEnabled
      ? Color(0xFF1A0B08)
      : Color(0xFFFFFFFF);
  static const accentSettings = amaterasuNewThemeEnabled
      ? accentOrange
      : Color(0xFFE28A32);
  static const accentGold = Color(0xFFE3A66C);
  static const accentGoldLight = Color(0xFFE8A552);
  static const accentGoldDark = Color(0xFFD49A52);
  static const accentAmber = Color(0xFFF2B45C);
  static const accentFlame = amaterasuNewThemeEnabled
      ? accentOrange
      : Color(0xFFE86A3A);
  static const accentOrange = Color(0xFFE17A43);
  static const accentOrangeSoft = amaterasuNewThemeEnabled
      ? accentOrange
      : Color(0xFFE9783D);
  static const accentOrangeBright = amaterasuNewThemeEnabled
      ? accentOrange
      : Color(0xFFFF7A3D);
  static const accentOrangeLight = amaterasuNewThemeEnabled
      ? accentOrange
      : Color(0xFFFF8A4C);
  static const accentVermilion = Color(0xFFE35B28);
  static const accentRose = Color(0xFFD66A5E);

  /// Cool colours only for the charts (blocco D: the slices of the donut
  /// must be told apart; the warm ones alone look the same).
  static const chartBlue = Color(0xFF6FA8DC);
  static const chartViolet = Color(0xFFA98BD6);
  static const chartTeal = Color(0xFF4DB6AC);
  static const accentSalmon = Color(0xFFFF9B80);
  static const accentPeach = Color(0xFFFFB4A2);

  // Avvisi di errore nei dialoghi del budget (stesso valore di prima).
  static const accentErrorSoft = Color(0xFFFFA78A);
}
