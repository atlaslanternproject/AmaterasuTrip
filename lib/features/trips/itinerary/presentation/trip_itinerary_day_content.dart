// Contenuto di un giorno dell'Itinerario (linea del tempo e giorno per
// giorno) nell'unico ordine vero (ora, poi ordine a mano): avvisi di
// sovrapposizione, giornate libere in cima, poi le voci numerate 1, 2, 3
// (stessi numeri dei pin) con la zona come sola etichetta; tra una voce e
// la successiva distanza in linea d'aria e "Apri a piedi"; frecce su/giù
// per le voci senza ora (quando non ci sono filtri).

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/links/amaterasu_link_opener.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import '../models/trip_itinerary_item.dart';
import '../models/trip_itinerary_logic.dart';
import 'trip_itinerary_leg.dart';
import 'trip_itinerary_notice.dart';
import 'trip_itinerary_tile.dart';

/// What the item rows can do, shared by the views.
class TripItineraryActions {
  const TripItineraryActions({
    required this.onEdit,
    required this.onDelete,
    required this.units,
    required this.canDelete,
    this.launch,
    this.onReorder,
    this.onInfo,
    this.sleepOf,
    this.transitOf,
  });

  /// Blocco E: "Dormi a" del giorno (null: nessun alloggio).
  final String? Function(DateTime day)? sleepOf;

  /// Blocco E (16/12): the transport of a night spent travelling.
  final String? Function(DateTime day)? transitOf;

  final ValueChanged<TripItineraryItem> onEdit;
  final ValueChanged<TripItineraryItem> onDelete;

  /// Author or trip owner (same as the rules).
  final bool Function(TripItineraryItem item) canDelete;

  /// "km" or "mi" from Aspetto.
  final String units;
  final AmaterasuLaunch? launch;

  /// The items without time of a day in their new order (null: filters
  /// are on, no quick reorder).
  final ValueChanged<List<TripItineraryItem>>? onReorder;

  /// "Info": the important data without opening the editor.
  final ValueChanged<TripItineraryItem>? onInfo;
}

/// Items of a day in the one true order, without free days, numbered from 1
/// (the same numbers on the cards and on the map pins).
List<TripItineraryItem> tripItineraryNumbered(List<TripItineraryItem> day) =>
    TripItineraryLogic.ofDay(
      day,
      day.first.day,
    ).where((i) => i.kind != TripItineraryKind.freeDay).toList();

class TripItineraryDayContent extends StatelessWidget {
  const TripItineraryDayContent({
    super.key,
    required this.items,
    required this.actions,
  });

  /// Items of one day, already filtered.
  final List<TripItineraryItem> items;
  final TripItineraryActions actions;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final ordered = TripItineraryLogic.ofDay(items, items.first.day);
    final freeDays = ordered
        .where((i) => i.kind == TripItineraryKind.freeDay)
        .toList();
    final numbered = tripItineraryNumbered(items);
    final untimed = numbered.where((i) => i.time == null).toList();
    // The distance goes to the NEXT item with a position.
    TripItineraryItem? nextOf(TripItineraryItem i) => numbered
        .skip(numbered.indexOf(i) + 1)
        .where((n) => n.place?.hasPosition ?? false)
        .firstOrNull;
    VoidCallback? move(TripItineraryItem i, int by) {
      final reorder = actions.onReorder;
      final k = untimed.indexOf(i);
      if (reorder == null || k < 0 || k + by < 0 || k + by >= untimed.length) {
        return null;
      }
      return () {
        final list = [...untimed];
        list.insert(k + by, list.removeAt(k));
        reorder(list);
      };
    }

    Widget tile(TripItineraryItem i, [int? number]) => TripItineraryTile(
      item: i,
      number: number,
      onEdit: () => actions.onEdit(i),
      onInfo: actions.onInfo == null ? null : () => actions.onInfo!(i),
      onDelete: actions.canDelete(i) ? () => actions.onDelete(i) : null,
      onUp: move(i, -1),
      onDown: move(i, 1),
    );
    final sleep = amaterasuItineraryV2Enabled
        ? actions.sleepOf?.call(items.first.day)
        : null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (sleep != null)
          Padding(
            key: const Key('itinerary-sleep'),
            padding: const EdgeInsets.only(bottom: AmaterasuSpacing.sm),
            child: Row(
              children: [
                const Icon(
                  Icons.bed_rounded,
                  size: 18,
                  color: AmaterasuColors.accentAmber,
                ),
                const SizedBox(width: AmaterasuSpacing.sm),
                Expanded(
                  child: Text(
                    l10n.itinerarySleepAt(sleep),
                    style: const TextStyle(color: AmaterasuColors.textPrimary),
                  ),
                ),
              ],
            ),
          ),
        for (final (a, b) in TripItineraryLogic.overlaps(numbered))
          TripItineraryNotice(
            key: Key('itinerary-overlap-${a.id}'),
            text: l10n.itineraryOverlap(a.title, b.title),
          ),
        for (final f in freeDays) tile(f),
        for (final (n, i) in numbered.indexed) ...[
          tile(i, n + 1),
          if ((i.place?.hasPosition ?? false) && nextOf(i) != null)
            TripItineraryLeg(from: i, to: nextOf(i)!, actions: actions),
        ],
      ],
    );
  }
}
