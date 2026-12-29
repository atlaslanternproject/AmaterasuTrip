// Voci della navigazione scritte UNA volta (passo 5a): le usano la barra in
// basso, la barra laterale stretta (tablet) e quella larga (computer), sia
// nella shell globale (Home, Viaggi, Impostazioni) sia in quella del viaggio.

import 'package:flutter/material.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';

import 'package:amaterasutrip/l10n/app_localizations.dart';

class AmaterasuNavDestination {
  const AmaterasuNavDestination({
    required this.icon,
    required this.selectedIcon,
    required this.label,
  });

  final IconData icon;
  final IconData selectedIcon;
  final String label;
}

/// Home, Viaggi, Impostazioni.
List<AmaterasuNavDestination> amaterasuGlobalDestinations(
  AppLocalizations l10n,
) => [
  AmaterasuNavDestination(
    icon: Icons.home_outlined,
    selectedIcon: (amaterasuRoundedIconsEnabled
        ? Icons.home_rounded
        : Icons.home),
    label: l10n.bottomBarHome,
  ),
  AmaterasuNavDestination(
    // P10: a suitcase says "trips" better than the splitting arrows.
    icon: amaterasuPiccoliEnabled
        ? Icons.luggage_outlined
        : Icons.alt_route_outlined,
    selectedIcon: amaterasuPiccoliEnabled
        ? Icons.luggage_rounded
        : (amaterasuRoundedIconsEnabled
              ? Icons.alt_route_rounded
              : Icons.alt_route),
    label: l10n.bottomBarTrips,
  ),
  AmaterasuNavDestination(
    icon: Icons.settings_outlined,
    selectedIcon: (amaterasuRoundedIconsEnabled
        ? Icons.settings_rounded
        : Icons.settings),
    label: l10n.bottomBarSettings,
  ),
];

/// Viaggio, Itinerario, Bucket list, Altro.
List<AmaterasuNavDestination> amaterasuTripDestinations(
  AppLocalizations l10n,
) => [
  AmaterasuNavDestination(
    icon: Icons.luggage_outlined,
    selectedIcon: Icons.luggage_rounded,
    // Giro 20 (punto 53): it opens this trip, as in the side bar.
    label: amaterasuDatiTestiEnabled ? l10n.tripSideBarTrip : l10n.tripNavTrips,
  ),
  AmaterasuNavDestination(
    icon: Icons.map_outlined,
    selectedIcon: Icons.map_rounded,
    label: l10n.tripNavItinerary,
  ),
  AmaterasuNavDestination(
    icon: Icons.favorite_border_rounded,
    selectedIcon: Icons.favorite_rounded,
    label: amaterasuFormattatoriEnabled
        ? l10n.glossBucketList
        : l10n.tripNavBucketList,
  ),
  AmaterasuNavDestination(
    icon: Icons.more_horiz_rounded,
    selectedIcon: Icons.more_horiz_rounded,
    label: l10n.tripNavMore,
  ),
];
