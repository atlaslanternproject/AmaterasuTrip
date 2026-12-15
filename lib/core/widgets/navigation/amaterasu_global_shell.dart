// Contenitore globale delle pagine principali: contenuto più barra in basso.

import 'package:amaterasutrip/core/web/amaterasu_app_ready.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'amaterasu_bottom_bar.dart';
import 'amaterasu_nav_destinations.dart';
import 'amaterasu_navigation.dart';

/// Shell globale dell'app.
///
/// Gestisce esclusivamente:
/// - HOME
/// - VIAGGI
/// - IMPOSTAZIONI
///
/// Il workspace di un singolo viaggio NON appartiene a questa shell:
/// possiede una propria TripWorkspaceShell e una propria bottom bar.
class AmaterasuGlobalShell extends StatelessWidget {
  const AmaterasuGlobalShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    // First real page: the web loading screen can go (Extra G).
    WidgetsBinding.instance.addPostFrameCallback((_) => amaterasuAppReady());
    // Phone: the bottom bar of today; tablet and computer: the side bar
    // (only with amaterasuAdaptiveNavigationEnabled).
    return AmaterasuNavigation(
      destinations: amaterasuGlobalDestinations(AppLocalizations.of(context)!),
      selectedIndex: navigationShell.currentIndex,
      onSelected: _onDestinationSelected,
      bottomBar: AmaterasuBottomBar(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: _onDestinationSelected,
      ),
      child: navigationShell,
    );
  }

  void _onDestinationSelected(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }
}
