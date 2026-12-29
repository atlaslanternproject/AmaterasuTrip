// Cornice unica delle pagine (decisione 1 del 15/12/2026 notte): sul
// computer e sul tablet nessuna pagina si allarga a tutto lo schermo; il
// contenuto sta in una colonna centrata con la larghezza massima del suo
// tipo e i margini di pagina 16/24/32. Sul telefono non cambia nulla. Con
// amaterasuPageColumnEnabled spento restituisce la pagina com'è.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';

/// Kind of page, from the narrowest to the widest.
enum AmaterasuPageKind {
  /// Sign-in, new trip, short forms (AmaterasuLayout.pageFormMaxWidth).
  form,

  /// Lists and simple pages (AmaterasuLayout.wideMaxWidth).
  list,

  /// Card grids (3 columns) and pages with the info panel on the right.
  wide,

  /// Maps and the three-column itinerary: all the room there is.
  full,
}

class AmaterasuPageFrame extends StatelessWidget {
  const AmaterasuPageFrame({
    super.key,
    required this.kind,
    required this.child,
    this.enabled = amaterasuPageColumnEnabled,
    this.popup = false,
  });

  final AmaterasuPageKind kind;
  final Widget child;
  final bool enabled;

  /// Blocco D (16/12, tavola DesktopPopup): on the computer the page sits
  /// in a centred card like the popups (Nuovo viaggio).
  final bool popup;

  /// Largest width of a [kind] of page.
  static double maxWidthOf(AmaterasuPageKind kind) => switch (kind) {
    AmaterasuPageKind.form => AmaterasuLayout.pageFormMaxWidth,
    // Blocco A (16/12): elenchi e impostazioni tutti nella stessa colonna.
    AmaterasuPageKind.list =>
      amaterasuSpacesV2Enabled
          ? AmaterasuLayout.listMaxWidth
          : AmaterasuLayout.wideMaxWidth,
    AmaterasuPageKind.wide =>
      AmaterasuLayout.wideMaxWidth + AmaterasuLayout.infoPanelWidth,
    AmaterasuPageKind.full => double.infinity,
  };

  /// Giro 20 (S62, S114, D36): lists sit in the same column as the wide
  /// pages, from its left edge, so titles never jump from page to page.
  double get _outer =>
      amaterasuPuntiMinoriEnabled && kind == AmaterasuPageKind.list
      ? maxWidthOf(AmaterasuPageKind.wide)
      : maxWidthOf(kind);

  @override
  Widget build(BuildContext context) {
    if (!enabled || kind == AmaterasuPageKind.full) return child;
    final width = MediaQuery.sizeOf(context).width;
    if (popup &&
        amaterasuSpacesV2Enabled &&
        AmaterasuLayout.formatOf(width) == AmaterasuFormat.desktop) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(AmaterasuSpacing.xl),
          child: ConstrainedBox(
            key: const Key('amaterasu-page-frame-popup'),
            constraints: const BoxConstraints(
              maxWidth: AmaterasuLayout.formMaxWidth,
            ),
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AmaterasuRadius.lg),
                border: Border.all(color: AmaterasuColors.popupBorder),
                boxShadow: const [
                  BoxShadow(
                    color: AmaterasuColors.popupShadow,
                    blurRadius: 60,
                    offset: Offset(0, 24),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(AmaterasuRadius.lg),
                child: child,
              ),
            ),
          ),
        ),
      );
    }
    if (AmaterasuLayout.formatOf(width) == AmaterasuFormat.phone &&
        kind != AmaterasuPageKind.form) {
      return child;
    }
    // Le pagine hanno già il margine del telefono: qui si aggiunge solo la
    // differenza fino al margine del tablet o del computer.
    final extra =
        AmaterasuLayout.pagePadding(width) -
        AmaterasuLayout.pagePadding(AmaterasuLayout.tabletFrom - 1);
    return Align(
      alignment: Alignment.topCenter,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: extra),
        child: ConstrainedBox(
          key: Key('amaterasu-page-frame-${kind.name}'),
          constraints: BoxConstraints(maxWidth: _outer),
          child: _outer == maxWidthOf(kind)
              ? child
              : Align(
                  alignment: Alignment.topLeft,
                  child: ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: maxWidthOf(kind)),
                    child: child,
                  ),
                ),
        ),
      ),
    );
  }
}
