// Contenitore fisso di tutte le pagine di un viaggio:
// contenuto più barra di navigazione del workspace. Con
// amaterasuPhaseNavigationEnabled la barra segue la fase (passo 6j).

import 'package:amaterasutrip/core/web/amaterasu_app_ready.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/domain/access/trip_permission_table.dart';
import 'package:amaterasutrip/features/trips/providers/trip_can_provider.dart';
import 'package:amaterasutrip/core/widgets/navigation/amaterasu_bottom_bar.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/overview/phases/trip_home_phase.dart';
import 'package:amaterasutrip/features/trips/providers/trip_missing_provider.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'trip_not_found_view.dart';
import 'trip_phase_destinations.dart';
import 'trip_quick_add.dart';
import 'trip_side_bar.dart';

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
class TripWorkspaceShell extends ConsumerWidget {
  const TripWorkspaceShell({
    super.key,
    required this.tripId,
    required this.location,
    required this.child,
  });

  final String tripId;
  final String location;
  final Widget child;

  static const Color _backgroundColor = AmaterasuColors.page;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // A trip opened from a link is also a first real page (Extra G).
    WidgetsBinding.instance.addPostFrameCallback((_) => amaterasuAppReady());
    // Nono giro, blocco B (G17): a trip that is gone, never the endless sun.
    if (amaterasuViaggioNonTrovatoEnabled &&
        ref.watch(tripMissingProvider(tripId)).asData?.value == true) {
      return const TripNotFoundView();
    }
    final section = _currentSection;
    final voices = amaterasuPhaseNavigationEnabled
        ? _phaseVoices(context, ref)
        : null;
    if (voices != null) return _phaseShell(context, voices);
    // Phone: the bottom bar of today; tablet and computer: the side bar
    // (only with amaterasuAdaptiveNavigationEnabled).
    return AmaterasuNavigation(
      backgroundColor: _backgroundColor,
      destinations: amaterasuTripDestinations(AppLocalizations.of(context)!),
      selectedIndex: section.index,
      onSelected: (i) => tripWorkspaceNavigate(context, tripId, section, i),
      wideSideBar: _sideBar(
        amaterasuTripDestinations(AppLocalizations.of(context)!),
        section.index,
        (i) => tripWorkspaceNavigate(context, tripId, section, i),
      ),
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

  /// The voices of the phase of the trip; null before it (today's bar).
  List<TripPhaseVoice>? _phaseVoices(BuildContext context, WidgetRef ref) {
    final trip = ref.watch(tripProvider(tripId)).asData?.value;
    if (trip == null) return null;
    final voices = tripPhaseVoices(
      AppLocalizations.of(context)!,
      tripHomePhaseOf(trip, DateTime.now()),
      tripId,
    );
    // Giro 20 (punto 52): no "Al volo" for Solo lettura.
    return tripPhaseVoicesFor(
      voices,
      canAdd:
          !amaterasuDatiTestiEnabled ||
          ref.watch(tripCanProvider((tripId, TripAction.addEdit))),
    );
  }

  /// Step 6j: the bar of "Durante" or "Dopo".
  Widget _phaseShell(BuildContext context, List<TripPhaseVoice> voices) {
    final selected = tripPhaseSelected(voices, location);
    final destinations = [for (final v in voices) v.destination];
    void open(int i) {
      final voice = voices[i];
      if (voice.quickAdd) {
        showTripQuickAdd(context, tripId);
      } else {
        context.go(voice.route!);
      }
    }

    return AmaterasuNavigation(
      backgroundColor: _backgroundColor,
      destinations: destinations,
      selectedIndex: selected,
      onSelected: open,
      wideSideBar: _sideBar(destinations, selected, open),
      bottomBar: AmaterasuBottomBar(
        destinations: destinations,
        selectedIndex: selected,
        onDestinationSelected: open,
      ),
      child: AmaterasuShortcuts(
        onSearch: () => context.go('/trips/$tripId/more/search'),
        child: child,
      ),
    );
  }

  /// Step 6r: the trip side bar on the computer (behind a switch).
  Widget? _sideBar(
    List<AmaterasuNavDestination> destinations,
    int selected,
    ValueChanged<int> onSelected,
  ) => amaterasuTripSideBarEnabled
      ? TripSideBar(
          tripId: tripId,
          location: location,
          destinations: destinations,
          selectedIndex: selected,
          onSelected: onSelected,
        )
      : null;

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
