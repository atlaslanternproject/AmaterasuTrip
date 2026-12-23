// Superficie unica delle card (decisione 7 del 15/12/2026 notte): ogni card
// che compare in più punti prende sfondo, bordo, raggio e ombra da qui.
// Con amaterasuCommonCardsEnabled tutte hanno lo stile delle tavole (fondo
// 231915, bordo 3A2A20 o 5A3023 se ha la foto, raggio 20, niente ombra);
// spento, ognuna resta com'è oggi ([today]). Anche il riquadro dell'icona
// delle voci (AmaterasuIconBadge) sta qui.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';

/// The look of a card: today's values of each card, kept while the switch
/// is off.
class AmaterasuCardLook {
  const AmaterasuCardLook({
    this.color,
    required this.radius,
    this.border,
    this.borderWidth = 1,
    this.shadows = const [],
  });

  final Color? color;
  final double radius;
  final Color? border;
  final double borderWidth;
  final List<BoxShadow> shadows;

  /// The look of the boards: [photo] cards have the warmer border, [inner]
  /// boxes (a row inside a card) are raised and smaller.
  static AmaterasuCardLook common({
    bool photo = false,
    bool inner = false,
  }) => AmaterasuCardLook(
    color: inner ? AmaterasuColors.surfaceRaised : AmaterasuColors.surfaceCard,
    radius: inner ? AmaterasuRadius.md2 : AmaterasuRadius.lg2,
    border: photo ? AmaterasuColors.borderAccent : AmaterasuColors.borderWarm,
  );

  BoxDecoration get decoration => BoxDecoration(
    color: color,
    borderRadius: BorderRadius.circular(radius),
    border: border == null
        ? null
        : Border.all(color: border!, width: borderWidth),
    boxShadow: shadows.isEmpty ? null : shadows,
  );
}

class AmaterasuCardSurface extends StatelessWidget {
  const AmaterasuCardSurface({
    super.key,
    required this.today,
    required this.child,
    this.photo = false,
    this.inner = false,
    this.padding,
    this.margin,
    this.width,
    this.onTap,
    this.common = amaterasuCommonCardsEnabled,
  });

  final AmaterasuCardLook today;
  final Widget child;
  final bool photo;
  final bool inner;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double? width;

  /// Tappable card: ink on the card colour, border on top (as today).
  final VoidCallback? onTap;
  final bool common;

  /// The look in use (also for the ink of a tappable card).
  AmaterasuCardLook get look =>
      lookOf(today: today, photo: photo, inner: inner, common: common);

  /// The look for cards that paint their own ink (e.g. with Ink).
  static AmaterasuCardLook lookOf({
    required AmaterasuCardLook today,
    bool photo = false,
    bool inner = false,
    bool common = amaterasuCommonCardsEnabled,
  }) => common ? AmaterasuCardLook.common(photo: photo, inner: inner) : today;

  @override
  Widget build(BuildContext context) {
    final l = look;
    final tap = onTap;
    if (tap == null) {
      return Container(
        width: width,
        margin: margin,
        padding: padding,
        decoration: l.decoration,
        // Photo cards: the picture follows the rounded corners.
        clipBehavior: photo && common ? Clip.antiAlias : Clip.none,
        child: child,
      );
    }
    final radius = BorderRadius.circular(l.radius);
    final card = Material(
      color: l.color ?? Colors.transparent,
      borderRadius: radius,
      clipBehavior: photo && common ? Clip.antiAlias : Clip.none,
      child: InkWell(
        onTap: tap,
        borderRadius: radius,
        child: Builder(
          builder: (context) {
            final edge = AmaterasuCardLook(
              radius: l.radius,
              border: l.border,
              borderWidth: l.borderWidth,
            ).decoration;
            // Photo cards: the border is drawn over the picture.
            return Container(
              width: width,
              padding: padding,
              decoration: photo && common ? null : edge,
              foregroundDecoration: photo && common ? edge : null,
              child: child,
            );
          },
        ),
      ),
    );
    return margin == null ? card : Padding(padding: margin!, child: card);
  }
}

/// Square with the icon of a voice (Altro, the trip workspace).
class AmaterasuIconBadge extends StatelessWidget {
  const AmaterasuIconBadge({
    super.key,
    required this.icon,
    required this.color,
    this.size = 46,
    this.iconSize = 24,
  });

  final IconData icon;
  final Color color;
  final double size;
  final double iconSize;

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.12),
      borderRadius: BorderRadius.circular(AmaterasuRadius.md),
    ),
    child: Icon(icon, color: color, size: iconSize),
  );
}
