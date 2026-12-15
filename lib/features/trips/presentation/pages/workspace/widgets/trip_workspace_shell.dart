// Contenitore fisso di tutte le pagine di un viaggio:
// contenuto più barra di navigazione del workspace.

import 'package:amaterasutrip/core/web/amaterasu_app_ready.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:amaterasutrip/core/widgets/interaction/amaterasu_shortcuts.dart';

import 'package:amaterasutrip/core/widgets/navigation/amaterasu_nav_destinations.dart';
import 'package:amaterasutrip/core/widgets/navigation/amaterasu_navigation.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_workspace_bottom_bar.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';

/// Shell persistente di tutte le pagine appartenenti a un singolo viaggio.
///
/// La bottom bar del workspace viene montata qui una sola volta.
/// Le pagine interne cambiano nel [child], mentre la navigazione principale
/// del viaggio rimane nella shell.
class TripWorkspaceShell extends StatelessWidget {
  const TripWorkspaceShell({
    super.key,
    required this.tripId,
    required this.location,
    required this.child,
  });

  final String tripId;
  final String location;
  final Widget child;

  static const Color _backgroundColor = AmaterasuColors.surfaceDeep;

  @override
  Widget build(BuildContext context) {
    // A trip opened from a link is also a first real page (Extra G).
    WidgetsBinding.instance.addPostFrameCallback((_) => amaterasuAppReady());
    final section = _currentSection;
    // Phone: the bottom bar of today; tablet and computer: the side bar
    // (only with amaterasuAdaptiveNavigationEnabled).
    return AmaterasuNavigation(
      backgroundColor: _backgroundColor,
      destinations: amaterasuTripDestinations(AppLocalizations.of(context)!),
      selectedIndex: section.index,
      onSelected: (i) => tripWorkspaceNavigate(context, tripId, section, i),
      bottomBar: TripWorkspaceBottomBar(
        tripId: tripId,
        currentSection: section,
      ),
      // Ctrl/Cmd+K opens Cerca (step 5g, amaterasuDesktopPointerEnabled).
      child: AmaterasuShortcuts(
        onSearch: () => context.go('/trips/$tripId/more/search'),
        child: child,
      ),
    );
  }

  TripWorkspaceSection get _currentSection {
    if (location == '/trips/$tripId') {
      return TripWorkspaceSection.overview;
    }

    if (location == '/trips/$tripId/itinerary') {
      return TripWorkspaceSection.itinerary;
    }

    if (location == '/trips/$tripId/bucket-list') {
      return TripWorkspaceSection.bucketList;
    }

    // Tutto ciò che non appartiene alle tre sezioni principali
    // fa parte di "Altro":
    //
    // /more
    // /more/...
    // /settings
    // /settings/...
    return TripWorkspaceSection.more;
  }
}
