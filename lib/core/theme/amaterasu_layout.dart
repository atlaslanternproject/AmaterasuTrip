// Misure di pagina dell'app in un solo posto: formato (telefono, tablet,
// computer con soglie 600 e 1100), margini, larghezze massime e area di
// tocco. Solo calcoli; le schermate verranno migrate qui piano piano.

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

  /// Forms and editors (640 today).
  static const formMaxWidth = 640.0;

  /// Lists of cards (820 today).
  static const listMaxWidth = 820.0;

  /// Wide pages such as the trip home (1050 today).
  static const wideMaxWidth = 1050.0;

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
