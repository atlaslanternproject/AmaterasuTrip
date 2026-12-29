// Pannello "info" a destra dell'elenco sul computer (correzioni del 16/12,
// giro 2): UN solo componente per tutte le sezioni. Larghezza fissa
// (AmaterasuLayout.infoPanelWidth), alto quanto la pagina, mai vuoto: la
// sezione passa sempre un contenuto (il primo elemento o quello scelto).
// Sul telefono e sul tablet resta solo l'elenco.
// Settimo giro: Elimina in una riga sua, a destra. Giro 11: una griglia
// ordinata (AmaterasuActionGrid), Elimina mai da solo.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'amaterasu_action_grid.dart';
import 'amaterasu_more_actions.dart';

class AmaterasuInfoLayout extends StatelessWidget {
  const AmaterasuInfoLayout({
    super.key,
    required this.keyPrefix,
    required this.list,
    required this.panel,
    this.edgeGap = false,
  });

  /// Giro 20 (punto 39): room between the panel and the window edge, for
  /// a list that reaches the edge (the map).
  final bool edgeGap;

  final String keyPrefix;
  final Widget list;

  /// Content of the panel; null (empty list): only the list.
  final Widget? panel;

  /// Whether the panel is shown at this width (computer only).
  static bool shows(BuildContext context) =>
      AmaterasuLayout.formatOf(MediaQuery.sizeOf(context).width) ==
      AmaterasuFormat.desktop;

  @override
  Widget build(BuildContext context) {
    final content = panel;
    if (content == null || !shows(context)) return list;
    return LayoutBuilder(
      builder: (context, box) => Row(
        crossAxisAlignment: box.hasBoundedHeight
            ? CrossAxisAlignment.stretch
            : CrossAxisAlignment.start,
        children: [
          Expanded(child: list),
          const SizedBox(width: AmaterasuSpacing.md),
          AmaterasuInfoPanel(key: Key('$keyPrefix-info-panel'), child: content),
          if (edgeGap) const SizedBox(width: AmaterasuSpacing.md),
        ],
      ),
    );
  }
}

/// The panel itself: fixed width, theme surface, content that scrolls.
class AmaterasuInfoPanel extends StatelessWidget {
  const AmaterasuInfoPanel({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: AmaterasuSpacing.sm2),
    child: Container(
      width: AmaterasuLayout.infoPanelWidth,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AmaterasuColors.surfaceSheet,
        border: Border.all(color: AmaterasuColors.borderWarm),
        borderRadius: BorderRadius.circular(AmaterasuRadius.lg),
      ),
      // Rows and buttons draw their tap effects on this Material.
      child: Material(
        type: MaterialType.transparency,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AmaterasuSpacing.md),
          child: child,
        ),
      ),
    ),
  );
}

/// Picture at the top of a sheet: the real photo when there is one,
/// otherwise the icon of the section, big and centred on a tinted ground.
class AmaterasuInfoPlaceholder extends StatelessWidget {
  const AmaterasuInfoPlaceholder({
    super.key,
    required this.icon,
    required this.height,
    this.color = AmaterasuColors.accentBudget,
  });

  final IconData icon;
  final double height;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    height: height,
    decoration: BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [color.withValues(alpha: 0.22), AmaterasuColors.surfaceRaised],
      ),
    ),
    alignment: Alignment.center,
    child: Icon(icon, size: height * 0.36, color: color),
  );
}

/// One row of actions at the bottom of a sheet, the same in every section:
/// the main one filled on the left, the others outlined, Elimina red last.
/// Every button has the same height; no loose icons.
class AmaterasuInfoActions extends StatelessWidget {
  const AmaterasuInfoActions({
    super.key,
    this.primary,
    this.secondary = const [],
    this.delete,
    this.fold = false,
  });

  /// Giro 20 (S77): at most 3 in view, the others under "Altre azioni"
  /// (the sections of TripSectionList; not the approved modules).
  final bool fold;

  static const double height = 44;

  final Widget? primary;
  final List<Widget> secondary;
  final Widget? delete;

  @override
  Widget build(BuildContext context) {
    final remove = delete;
    // Giro 11 (B3): one tidy grid, Elimina last and never alone.
    final all = [?primary, ...secondary, ?remove];
    // Giro 20 (S77): at most 3 in view, the others under "Altre azioni".
    if (amaterasuPopupBarraEnabled &&
        fold &&
        all.length > amaterasuActionsInView) {
      return AmaterasuMoreActions(key: key, minHeight: height, buttons: all);
    }
    if (amaterasuPopupBarraEnabled) {
      return AmaterasuActionGrid(
        key: key,
        minHeight: height,
        buttons: [?primary, ...secondary, ?remove],
      );
    }
    // Settimo giro (P51): Elimina always on its own line at the right,
    // instead of wrapping alone by chance.
    if (amaterasuModuliAllineatiEnabled && remove != null) {
      return Column(
        key: key,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _wrap([?primary, ...secondary]),
          const SizedBox(height: AmaterasuSpacing.sm2),
          Align(
            alignment: Alignment.centerRight,
            child: SizedBox(height: height, child: remove),
          ),
        ],
      );
    }
    return _wrap([?primary, ...secondary, ?delete], key: key);
  }

  Widget _wrap(List<Widget> buttons, {Key? key}) => Wrap(
    key: key,
    spacing: AmaterasuSpacing.sm,
    runSpacing: AmaterasuSpacing.sm,
    children: [for (final b in buttons) SizedBox(height: height, child: b)],
  );
}
