// Corpo dell'Itinerario: stato vuoto comune con l'invito ad aggiungere
// (l'itinerario lo costruisce l'utente), invito a impostare le date se il
// viaggio non le ha, oppure la vista scelta (linea del tempo, giorno per
// giorno, mappa delle voci con posizione).

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/widgets/common/amaterasu_loader.dart';
import 'package:amaterasutrip/features/trips/map/trip_map_point.dart';
import 'package:amaterasutrip/features/trips/map/trip_map_view.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_empty.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import '../models/trip_itinerary_item.dart';
import '../models/trip_itinerary_logic.dart';
import 'trip_itinerary_day_content.dart';
import 'trip_itinerary_day_map.dart';
import 'trip_itinerary_day_view.dart';
import 'trip_itinerary_line.dart';
import 'trip_itinerary_wide.dart';
import 'trip_itinerary_timeline.dart';
import 'trip_itinerary_view.dart';

class TripItineraryBody extends StatelessWidget {
  const TripItineraryBody({
    super.key,
    required this.tripId,
    required this.loading,
    required this.view,
    required this.all,
    required this.shown,
    required this.days,
    required this.actions,
    required this.filtered,
    required this.onAdd,
    required this.onReorder,
    this.onOpenDay,
  });

  final String tripId;

  /// The trip is still loading (its days are not known yet).
  final bool loading;
  final TripItineraryView view;
  final List<TripItineraryItem> all, shown;
  final List<DateTime> days;
  final TripItineraryActions actions;
  final bool filtered;
  final VoidCallback onAdd;
  final ValueChanged<List<TripItineraryItem>> onReorder;

  /// Blocco E: la vista Linea compatta apre il giorno toccato.
  final ValueChanged<DateTime>? onOpenDay;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    if (loading) return const Center(child: AmaterasuLoader());
    if (days.isEmpty) {
      return TripSectionEmpty(
        keyPrefix: 'itinerary-dates',
        keepButton: true,
        icon: Icons.event_rounded,
        text: l10n.itineraryNoDates,
        addLabel: l10n.itineraryNoDatesAction,
        onAdd: () => context.push('/trips/$tripId/settings/information'),
      );
    }
    if (all.isEmpty) {
      return TripSectionEmpty(
        keyPrefix: 'itinerary',
        icon: Icons.route_rounded,
        // Giro 20 (D20): the button is not always below the text.
        text: amaterasuPuntiMinoriEnabled
            ? l10n.itineraryEmptyStateNamed
            : l10n.itineraryEmptyState,
        addLabel: l10n.itineraryAdd,
        onAdd: onAdd,
      );
    }
    // Pins in the one true order of each day, numbered like the cards; a
    // stay has one pin (its first item), not one per item (1.105.0).
    final stayPins = <String>{};
    bool pinned(TripItineraryItem i) =>
        (i.part != TripItineraryPart.checkIn &&
            i.part != TripItineraryPart.checkOut) ||
        stayPins.add('${i.section?.name}/${i.refId}');
    final points = [
      for (final d in days)
        if (TripItineraryLogic.ofDay(shown, d) case final day
            when day.isNotEmpty)
          for (final (n, i) in tripItineraryNumbered(day).indexed)
            if (pinned(i)) ?TripMapPoint.ofItem(i, number: n + 1),
    ];
    // Blocco E (ItinComputer): su schermo largo l'elenco dei giorni a
    // sinistra e il giorno scelto a destra.
    final wide =
        amaterasuItineraryV2Enabled &&
        onOpenDay != null &&
        view == TripItineraryView.day &&
        MediaQuery.sizeOf(context).width >= tripItineraryWideMin;
    final wideBoard =
        amaterasuItinerarioComputerEnabled &&
        amaterasuItineraryV2Enabled &&
        onOpenDay != null &&
        MediaQuery.sizeOf(context).width >= tripItineraryWideMin;
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: view == TripItineraryView.map
              ? double.infinity
              : wide || wideBoard
              ? 1600
              : 820,
        ),
        child: switch (view) {
          // Sesto giro (G16): on a computer the line is the board too.
          TripItineraryView.timeline when wideBoard => TripItineraryWide(
            tripId: tripId,
            all: all,
            shown: shown,
            days: days,
            points: points,
            actions: actions,
            filtered: filtered,
            onReorder: onReorder,
            onOpenDay: onOpenDay!,
          ),
          TripItineraryView.timeline
              when amaterasuItineraryV2Enabled && onOpenDay != null =>
            TripItineraryLine(
              all: all,
              days: days,
              sleepOf: actions.sleepOf ?? (_) => null,
              transitOf: actions.transitOf,
              onOpenDay: onOpenDay!,
              actions: actions,
            ),
          TripItineraryView.timeline => TripItineraryTimeline(
            all: all,
            shown: shown,
            days: days,
            actions: actions,
          ),
          TripItineraryView.day when wide => TripItineraryWide(
            tripId: tripId,
            all: all,
            shown: shown,
            days: days,
            points: points,
            actions: actions,
            filtered: filtered,
            onReorder: onReorder,
            onOpenDay: onOpenDay!,
          ),
          TripItineraryView.day => TripItineraryDayView(
            tripId: tripId,
            all: all,
            shown: shown,
            days: days,
            actions: actions,
            filtered: filtered,
            onReorder: onReorder,
          ),
          TripItineraryView.map when amaterasuItineraryV2Enabled =>
            TripItineraryDayMap(
              tripId: tripId,
              points: points,
              all: all,
              days: days,
              units: actions.units,
            ),
          TripItineraryView.map => TripMapView(
            tripId: tripId,
            points: points,
            routes: tripMapRoutes(points),
          ),
        },
      ),
    );
  }
}
