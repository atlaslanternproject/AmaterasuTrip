// Navigazione principale: UN solo componente che sceglie da solo la forma
// (passo 5a, soglie di AmaterasuLayout): telefono = barra in basso (come
// oggi); tablet = barra laterale stretta (icona e nome sotto); computer =
// barra laterale larga (icona e nome in riga, logo in alto). Con
// [adaptive] spento (amaterasuAdaptiveNavigationEnabled) è la barra in
// basso di oggi su ogni schermo.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';
import 'amaterasu_nav_destinations.dart';
import 'amaterasu_side_bar.dart';

class AmaterasuNavigation extends StatelessWidget {
  const AmaterasuNavigation({
    super.key,
    required this.destinations,
    required this.selectedIndex,
    required this.onSelected,
    required this.bottomBar,
    required this.child,
    this.backgroundColor,
    this.wideSideBar,
    this.adaptive = amaterasuAdaptiveNavigationEnabled,
  });

  final List<AmaterasuNavDestination> destinations;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  /// The bottom bar of today (phone, or every screen when not [adaptive]).
  final Widget bottomBar;
  final Widget child;
  final Color? backgroundColor;

  /// The side bar on the computer instead of the shared one (e.g. the
  /// trip side bar of step 6r); null: AmaterasuSideBar.
  final Widget? wideSideBar;
  final bool adaptive;

  @override
  Widget build(BuildContext context) {
    final format = AmaterasuLayout.formatOf(MediaQuery.sizeOf(context).width);
    if (!adaptive || format == AmaterasuFormat.phone) {
      return Scaffold(
        backgroundColor: backgroundColor,
        body: child,
        bottomNavigationBar: bottomBar,
      );
    }
    return Scaffold(
      backgroundColor: backgroundColor,
      body: Row(
        children: [
          if (format == AmaterasuFormat.desktop && wideSideBar != null)
            wideSideBar!
          else
            AmaterasuSideBar(
              destinations: destinations,
              selectedIndex: selectedIndex,
              onSelected: onSelected,
              wide: format == AmaterasuFormat.desktop,
            ),
          Expanded(child: child),
        ],
      ),
    );
  }
}
