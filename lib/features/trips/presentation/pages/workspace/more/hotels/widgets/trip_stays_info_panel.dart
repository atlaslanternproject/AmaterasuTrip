// Pannello info degli Alloggi sul computer (giro 2 del 16/12): lo stesso
// pannello comune delle altre sezioni (AmaterasuInfoLayout) con la scheda
// dell'alloggio (tripStayInfoEntry) e la riga d'azioni comune. Mai vuoto:
// mostra l'alloggio scelto o il primo dell'elenco.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/links/amaterasu_link_opener.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_info_panel.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_detail.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_detail_actions.dart';
import 'package:amaterasutrip/features/trips/stays/models/trip_stay.dart';
import 'trip_stay_info.dart';

class TripStaysInfoPanel extends StatelessWidget {
  const TripStaysInfoPanel({
    super.key,
    required this.list,
    required this.shown,
    required this.canDelete,
    this.guestNameOf,
    this.onEdit,
    this.onDelete,
    this.footerOf,
    this.launch,
  });

  final Widget list;
  final TripStay? shown;
  final bool Function(TripStay stay) canDelete;
  final String Function(String uid)? guestNameOf;
  final void Function(TripStay stay)? onEdit;
  final void Function(TripStay stay)? onDelete;
  final Widget? Function(TripStay stay)? footerOf;
  final AmaterasuLaunch? launch;

  @override
  Widget build(BuildContext context) {
    final stay = shown;
    final edit = onEdit;
    final remove = onDelete;
    final names = guestNameOf;
    final entry = stay == null
        ? null
        : tripStayInfoEntry(
            context,
            stay,
            guestNames: names == null
                ? const []
                : stay.guestUids.map(names).toList(),
          );
    return AmaterasuInfoLayout(
      keyPrefix: 'stays',
      list: list,
      panel: stay == null
          ? null
          : TripSectionDetail(
              key: Key('stays-info-${stay.id}'),
              keyPrefix: 'stay',
              entry: entry!,
              extra: footerOf?.call(stay),
              actions: [
                tripSectionDetailActions(
                  context,
                  keyPrefix: 'stay',
                  entry: entry,
                  onEdit: edit == null ? null : () => edit(stay),
                  onDelete: remove == null || !canDelete(stay)
                      ? null
                      : () => remove(stay),
                  itinerary: tripStayItineraryButton(stay),
                  launch: launch,
                ),
              ],
            ),
    );
  }
}
