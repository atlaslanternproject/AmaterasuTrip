// Barra di navigazione in basso del workspace del viaggio: la barra comune
// (AmaterasuBottomBar) con le voci del viaggio. La scelta della voce e il
// percorso di ogni voce servono anche alla barra laterale (passo 5a).

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:amaterasutrip/core/widgets/navigation/amaterasu_bottom_bar.dart';
import 'package:amaterasutrip/core/widgets/navigation/amaterasu_nav_destinations.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

enum TripWorkspaceSection { overview, itinerary, bucketList, more }

class TripWorkspaceBottomBar extends StatelessWidget {
  const TripWorkspaceBottomBar({
    super.key,
    required this.tripId,
    required this.currentSection,
  });

  final String tripId;
  final TripWorkspaceSection currentSection;

  @override
  Widget build(BuildContext context) => AmaterasuBottomBar(
    destinations: amaterasuTripDestinations(AppLocalizations.of(context)!),
    selectedIndex: currentSection.index,
    onDestinationSelected: (index) =>
        tripWorkspaceNavigate(context, tripId, currentSection, index),
  );
}

/// Opens the voice [index] of the trip navigation (bottom or side bar).
void tripWorkspaceNavigate(
  BuildContext context,
  String tripId,
  TripWorkspaceSection currentSection,
  int index,
) {
  switch (index) {
    case 0:
      if (currentSection == TripWorkspaceSection.overview) {
        context.go('/trips');
      } else {
        context.go('/trips/$tripId');
      }
      return;

    // 1.125.1: pressing again the voice you are in brings back to its
    // main page (e.g. from a section of "Altro" to the "Altro" list).
    case 1:
      context.go('/trips/$tripId/itinerary');
      return;

    case 2:
      context.go('/trips/$tripId/bucket-list');
      return;

    case 3:
      context.go('/trips/$tripId/more');
      return;
  }
}
