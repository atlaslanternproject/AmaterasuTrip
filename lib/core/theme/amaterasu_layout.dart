// Misure di pagina dell'app in un solo posto: formato (telefono, tablet,
// computer con soglie 600 e 1100), margini, larghezze massime e area di
// tocco. Solo calcoli; nessuna soglia o larghezza va scritta nei file
// (guardiano test/guardians/layout_tokens_test.dart).

import 'package:flutter/painting.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';

/// Screen format from the available width.
enum AmaterasuFormat { phone, tablet, desktop }

abstract final class AmaterasuLayout {
  static const tabletFrom = 600.0;
  static const desktopFrom = 1100.0;

  /// Width of the side bar on the computer.
  static const sideBarWidth = 240.0;

  /// Width of the narrow side bar on the tablet.
  static const railWidth = 80.0;

  /// Smallest touch area.
  static const minTouch = 48.0;

  /// Empty states and short messages (420 today).
  static const messageMaxWidth = 420.0;

  /// Popups and centred windows (560 today).
  static const popupMaxWidth = 560.0;

  /// Height of the range calendar popup (nono giro, blocco G).
  static const calendarMaxHeight = 640.0;

  /// Forms and editors (640 today).
  static const formMaxWidth = 640.0;

  /// Sign-in, new trip and short forms in the page frame (decision 1 of
  /// 15/12/2026: 480-560).
  static const pageFormMaxWidth = 520.0;

  /// Toasts (360 today).
  static const toastMaxWidth = 360.0;

  /// Narrow pages: invite, empty stays, placeholders (520 today).
  static const narrowMaxWidth = 520.0;

  /// Traveller questionnaire (660 today).
  static const questionnaireMaxWidth = 660.0;

  /// Cards put their photo beside the text from this width (620 today).
  static const cardSideBySideFrom = 620.0;

  /// Lists of cards (820 today).
  static const listMaxWidth = 820.0;

  /// Wide pages such as the trip home (1050 today).
  static const wideMaxWidth = 1050.0;

  /// Two-column grids of small cards ("Altro", step 6h) from this width.
  static const twoColumnsFrom = 480.0;

  /// Info panel beside the list on the computer (step 6w).
  static const infoPanelWidth = amaterasuInfoPanelV2Enabled ? 400.0 : 380.0;

  /// Settimo giro, blocco C: lists and Filtri rows start at the left edge
  /// of the page column (same edge as the title), not centred in it.
  static const listAlignment = amaterasuMarginiEnabled
      ? Alignment.topLeft
      : Alignment.topCenter;

  /// Card grids put 3 cards in a row from this width (2 from tabletFrom).
  static const gridThreeFrom = 960.0;

  /// Cards in a row for the available [width] (1, 2 or 3; step 5c).
  static int cardColumns(double width) => width >= gridThreeFrom
      ? 3
      : width >= tabletFrom
      ? 2
      : 1;

  /// Ottavo giro, blocco E (R3): as many cards as fit at least
  /// [cardMinWidth] wide each, from 1 to 3.
  static const cardMinWidth = 360.0;
  static int cardColumnsMin(double width, {double gap = 16}) =>
      ((width + gap) / (cardMinWidth + gap)).floor().clamp(1, 3);

  static AmaterasuFormat formatOf(double width) => width >= desktopFrom
      ? AmaterasuFormat.desktop
      : width >= tabletFrom
      ? AmaterasuFormat.tablet
      : AmaterasuFormat.phone;

  /// Side margin of a page for [width].
  static double pagePadding(double width) => switch (formatOf(width)) {
    AmaterasuFormat.phone => 16,
    AmaterasuFormat.tablet => 24,
    AmaterasuFormat.desktop => 32,
  };
}
