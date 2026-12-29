// Azioni dell'Itinerario passate a giorni, linea del tempo e card
// (modifica, elimina, riordino, info, "Dormi a", "In viaggio") e, giro 2
// del 16/12, la scelta della voce nel pannello info sul computer.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';

import 'package:amaterasutrip/core/links/amaterasu_link_opener.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import '../models/trip_itinerary_item.dart';

/// [child] that, on the computer, shows [i] in the info panel when tapped.
Widget tripItineraryPickable(
  TripItineraryActions actions,
  TripItineraryItem i,
  Widget child,
) {
  final pick = actions.onPick;
  if (pick == null) {
    // Giro 20 (punto 21): on the phone the whole row opens the item, as
    // in the other sections (detail, or the editor without one).
    if (!amaterasuPulsantiVeriEnabled) return child;
    final info = actions.onInfo;
    return InkWell(
      key: Key('itinerary-open-${i.id}'),
      borderRadius: BorderRadius.circular(AmaterasuRadius.md),
      onTap: () => info == null ? actions.onEdit(i) : info(i),
      child: child,
    );
  }
  return GestureDetector(
    key: Key('itinerary-pick-${i.id}'),
    onTap: () => pick(i),
    child: actions.picked != i.id
        ? child
        : DecoratedBox(
            position: DecorationPosition.foreground,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AmaterasuRadius.legacy18),
              border: Border.all(color: AmaterasuColors.primary, width: 2),
            ),
            child: child,
          ),
  );
}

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
    this.onPick,
    this.picked,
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

  /// Giro 2 (computer): a tap on the card shows it in the info panel;
  /// [picked] is the item in the panel (outlined).
  final ValueChanged<TripItineraryItem>? onPick;
  final String? picked;

  /// The same actions with the info panel choice.
  TripItineraryActions withPick(
    String? picked,
    ValueChanged<TripItineraryItem> onPick,
  ) => TripItineraryActions(
    onEdit: onEdit,
    onDelete: onDelete,
    units: units,
    canDelete: canDelete,
    launch: launch,
    onReorder: onReorder,
    onInfo: onInfo,
    sleepOf: sleepOf,
    transitOf: transitOf,
    onPick: onPick,
    picked: picked,
  );
}
