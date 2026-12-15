// Vista "Linea" compatta dell'Itinerario (tavola ItinLinea, blocco E): i
// giorni raggruppati per alloggio ("Hotel · N notti"), una riga per giorno
// con numero, giorno della settimana, data e zone; il tocco apre il giorno.

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'package:amaterasutrip/core/appearance/amaterasu_dates.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/widgets/cards/amaterasu_card_surface.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import '../models/trip_itinerary_item.dart';
import '../models/trip_itinerary_logic.dart';

/// Consecutive days with the same stay (null: no stay), in order.
List<(String?, List<DateTime>)> tripItineraryLineGroups(
  List<DateTime> days,
  String? Function(DateTime day) sleepOf,
) {
  final groups = <(String?, List<DateTime>)>[];
  for (final d in days) {
    final s = sleepOf(d);
    if (groups.isNotEmpty && groups.last.$1 == s) {
      groups.last.$2.add(d);
    } else {
      groups.add((s, [d]));
    }
  }
  return groups;
}

/// The zones of a day, each once, in the order of the day.
List<String> tripItineraryDayZones(List<TripItineraryItem> all, DateTime d) => [
  ...{for (final i in TripItineraryLogic.ofDay(all, d)) ?i.zone},
];

class TripItineraryLine extends StatelessWidget {
  const TripItineraryLine({
    super.key,
    required this.all,
    required this.days,
    required this.sleepOf,
    required this.onOpenDay,
  });

  final List<TripItineraryItem> all;
  final List<DateTime> days;
  final String? Function(DateTime day) sleepOf;
  final ValueChanged<DateTime> onOpenDay;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final tag = Localizations.localeOf(context).toLanguageTag();
    final today = TripItineraryLogic.dateOnly(DateTime.now());
    return ListView(
      key: const Key('itinerary-line'),
      padding: const EdgeInsets.all(AmaterasuSpacing.md),
      children: [
        Text(
          l10n.itineraryLineHint,
          style: const TextStyle(color: AmaterasuColors.textSecondary),
        ),
        for (final (stay, group) in tripItineraryLineGroups(days, sleepOf)) ...[
          Padding(
            padding: const EdgeInsets.only(
              top: AmaterasuSpacing.md,
              bottom: AmaterasuSpacing.xs,
            ),
            child: Text(
              stay == null
                  ? l10n.itineraryLineNoStay
                  : l10n.itineraryLineNights(stay, group.length),
              style: const TextStyle(
                color: AmaterasuColors.accentGold,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          for (final d in group)
            Padding(
              padding: const EdgeInsets.only(bottom: AmaterasuSpacing.xs),
              child: AmaterasuCardSurface(
                key: Key('itinerary-line-${days.indexOf(d) + 1}'),
                inner: true,
                onTap: () => onOpenDay(d),
                padding: const EdgeInsets.all(AmaterasuSpacing.sm2),
                today: AmaterasuCardLook.common(inner: true),
                child: Row(
                  children: [
                    SizedBox(
                      width: 32,
                      child: Text(
                        '${days.indexOf(d) + 1}',
                        style: TextStyle(
                          color: d == today
                              ? AmaterasuColors.accentOrange
                              : AmaterasuColors.textPrimary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    Text(
                      '${DateFormat.E(tag).format(d)} '
                      '${AmaterasuDates.day(context, d)}',
                      style: const TextStyle(
                        color: AmaterasuColors.textPrimary,
                      ),
                    ),
                    const SizedBox(width: AmaterasuSpacing.sm2),
                    Expanded(
                      child: Text(
                        tripItineraryDayZones(all, d).join(' · '),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.end,
                        style: const TextStyle(
                          color: AmaterasuColors.textSecondary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ],
    );
  }
}
