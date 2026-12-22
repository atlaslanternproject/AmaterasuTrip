// Tratto tra due tappe consecutive dell'Itinerario: distanza in linea
// d'aria (km o miglia secondo Aspetto) e "Apri a piedi su Google Maps"
// (nessuna API di percorso, AmaterasuLinkOpener.openMaps). Blocco E: minuti a
// piedi stimati e "Tempo stretto" (trip_itinerary_walk.dart). Correzioni
// 16/12 (E): niente tratto a piedi da o verso un trasporto, né oltre
// [tripItineraryWalkMaxKm] (lì non si va a piedi).

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';
import 'package:amaterasutrip/features/trips/itinerary/presentation/trip_itinerary_distance.dart';

import 'package:amaterasutrip/core/links/amaterasu_link_opener.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/features/trips/tools/search/trip_search_sources.dart';
import '../models/trip_itinerary_item.dart';
import '../models/trip_itinerary_logic.dart';
import '../models/trip_itinerary_walk.dart';
import 'trip_itinerary_day_content.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';

/// Walking route on Google Maps between two places (no route API).
Uri tripItineraryWalkUri(TripItineraryPlace a, TripItineraryPlace b) =>
    Uri.https('www.google.com', '/maps/dir/', {
      'api': '1',
      'origin': '${a.latitude},${a.longitude}',
      'destination': '${b.latitude},${b.longitude}',
      'travelmode': 'walking',
    });

/// Farther than this, two stops are not a walk (no leg, no warning).
const double tripItineraryWalkMaxKm = 3;

/// Whether the leg between [from] and [to] is shown (blocco E).
bool tripItineraryShowsLeg(TripItineraryItem from, TripItineraryItem to) {
  if (!amaterasuTripDataV2Enabled) return true;
  if (from.section == TripSearchSection.transports ||
      to.section == TripSearchSection.transports) {
    return false;
  }
  final km = TripItineraryLogic.distanceKm(from.place, to.place);
  return km != null && km <= tripItineraryWalkMaxKm;
}

class TripItineraryLeg extends StatelessWidget {
  const TripItineraryLeg({
    super.key,
    required this.from,
    required this.to,
    required this.actions,
  });

  final TripItineraryItem from, to;
  final TripItineraryActions actions;

  @override
  Widget build(BuildContext context) {
    if (!tripItineraryShowsLeg(from, to)) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context)!;
    final km = TripItineraryLogic.distanceKm(from.place, to.place)!;
    final distance = tripItineraryDistance(context, km, actions.units);
    final walk = tripItineraryWalkMinutes(km);
    final gap = tripItineraryGapMinutes(from, to);
    final v2 = amaterasuItineraryV2Enabled;
    final tight = v2 && gap != null && gap < walk;
    return Padding(
      key: Key('itinerary-leg-${from.id}'),
      padding: const EdgeInsets.fromLTRB(
        AmaterasuSpacing.legacy20,
        0,
        0,
        AmaterasuSpacing.sm,
      ),
      child: Wrap(
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 6,
        children: [
          const Icon(
            (amaterasuRoundedIconsEnabled
                ? Icons.directions_walk_rounded
                : Icons.directions_walk),
            size: 16,
            color: AmaterasuColors.textMuted,
          ),
          Text(
            tight
                ? l10n.itineraryTight(gap, walk, distance)
                : v2
                ? l10n.itineraryWalkMinutes(walk, distance)
                : l10n.itineraryLeg(distance, to.title),
            key: tight ? Key('itinerary-tight-${from.id}') : null,
            style: TextStyle(
              color: tight
                  ? AmaterasuColors.accentGold
                  : AmaterasuColors.textMuted,
              fontSize: AmaterasuTextSize.label,
            ),
          ),
          AmaterasuButton.tertiary(
            key: Key('itinerary-walk-${from.id}'),
            onPressed: () => AmaterasuLinkOpener.openMaps(
              context,
              tripItineraryWalkUri(from.place!, to.place!),
              failedMessage: l10n.itineraryMapsFailed,
              launch: actions.launch ?? AmaterasuLinkOpener.defaultLaunch,
            ),
            label: l10n.itineraryWalk,
          ),
        ],
      ),
    );
  }
}
