// Pulsante comune "Aggiungi all'itinerario" (1.107.0) per le card di ogni
// sezione e per la finestra "Info": se l'elemento è già nell'Itinerario
// mostra "Già nell'itinerario" (un tocco apre l'Itinerario). Le voci si
// leggono una volta per pagina (un solo ascolto, chiuso uscendo).

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/features/trips/tools/search/trip_search_sources.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import '../data/trip_itinerary_repository.dart';
import 'trip_itinerary_add_element.dart';

/// "section/refId" of the elements already in the itinerary.
final tripItineraryLinkedProvider = StreamProvider.autoDispose
    .family<Set<String>, String>(
      (ref, tripId) => ref
          .watch(tripItineraryStoreProvider)
          .watch(tripId)
          .map(
            (items) => {for (final i in items) '${i.section?.name}/${i.refId}'},
          ),
    );

class TripItineraryAddButton extends ConsumerWidget {
  const TripItineraryAddButton({
    super.key,
    required this.tripId,
    required this.section,
    required this.refId,
    this.buttonKey,
    this.iconSize = 20,
    this.color = AmaterasuColors.accentGold,
    this.labeled = false,
  });

  final String tripId;
  final TripSearchSection section;
  final String refId;
  final Key? buttonKey;
  final double iconSize;
  final Color color;

  /// A button with its text (the Info window) instead of an icon.
  final bool labeled;

  TripItineraryAddButton asLabeled() => TripItineraryAddButton(
    tripId: tripId,
    section: section,
    refId: refId,
    labeled: true,
  );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final linked =
        ref
            .watch(tripItineraryLinkedProvider(tripId))
            .asData
            ?.value
            .contains('${section.name}/$refId') ??
        false;
    void open() => GoRouter.of(context).go('/trips/$tripId/itinerary');
    void add() => addElementToTripItinerary(
      context,
      tripId: tripId,
      section: section,
      refId: refId,
    );
    // Giro 20 (S23): already there is a state, not a button.
    if (labeled && linked && amaterasuPuntiMinoriEnabled) {
      return Row(
        key: Key('itinerary-info-status-$refId'),
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.playlist_add_check_rounded,
            size: 18,
            color: AmaterasuColors.success,
          ),
          const SizedBox(width: AmaterasuSpacing.xs),
          Text(
            l10n.itineraryAlreadyIn,
            style: const TextStyle(color: AmaterasuColors.success),
          ),
        ],
      );
    }
    if (labeled) {
      return AmaterasuButton.secondary(
        key: Key('itinerary-info-${linked ? 'open' : 'add'}-$refId'),
        icon: linked
            ? Icons.playlist_add_check_rounded
            : (amaterasuRoundedIconsEnabled
                  ? Icons.playlist_add_rounded
                  : Icons.playlist_add),
        label: linked ? l10n.itineraryAlreadyIn : l10n.itineraryAddThis,
        onPressed: linked ? open : add,
      );
    }
    return IconButton(
      key: buttonKey,
      tooltip: linked ? l10n.itineraryAlreadyIn : l10n.itineraryAddThis,
      iconSize: iconSize,
      padding: EdgeInsets.zero,
      constraints: const BoxConstraints.tightFor(width: 36, height: 36),
      icon: Icon(
        linked ? Icons.playlist_add_check_rounded : Icons.playlist_add_rounded,
        color: linked ? AmaterasuColors.success : color,
      ),
      onPressed: linked ? open : add,
    );
  }
}
