// Vista "Linea" compatta dell'Itinerario (tavola ItinLinea, blocco E): i
// giorni raggruppati per alloggio ("Hotel · N notti"), una riga per giorno
// con numero, giorno della settimana, data e zone; il tocco apre il giorno.
// Correzioni 16/12 (E): le notti in volo sono "In viaggio · Volo X".
// Giro 11 (F4): in fondo le voci fuori dalle date del viaggio.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'package:amaterasutrip/core/appearance/amaterasu_dates.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/widgets/cards/amaterasu_card_surface.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import '../models/trip_itinerary_item.dart';
import '../models/trip_itinerary_logic.dart';
import 'trip_itinerary_day_content.dart';
import 'trip_itinerary_outside.dart';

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
    this.transitOf,
    this.actions,
  });

  /// Giro 11 (F4): to show and open the items outside the trip dates.
  final TripItineraryActions? actions;

  final List<TripItineraryItem> all;
  final List<DateTime> days;
  final String? Function(DateTime day) sleepOf;
  final ValueChanged<DateTime> onOpenDay;

  /// The transport of a night spent travelling (null: none).
  final String? Function(DateTime day)? transitOf;

  /// Transit nights are grouped under a key that no stay name has.
  static const _mark = '\u0000';

  /// Giro 20 (punto 40): the last day of the trip is the day you leave
  /// (check-out): it goes with the night before, not "Senza alloggio".
  String? _key(DateTime d) {
    final own = sleepOf(d) ?? _transit(d);
    if (own != null || !amaterasuDatiTestiEnabled) return own;
    if (days.length < 2 || d != days.last) return null;
    final before = days[days.length - 2];
    return sleepOf(before) ?? _transit(before);
  }

  String? _transit(DateTime d) {
    final t = transitOf?.call(d);
    return t == null ? null : '$_mark$t';
  }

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
        for (final (stay, group) in tripItineraryLineGroups(
          days,
          _key,
        )) ...[
          Padding(
            padding: const EdgeInsets.only(
              top: AmaterasuSpacing.md,
              bottom: AmaterasuSpacing.xs,
            ),
            child: Text(
              stay == null
                  ? l10n.itineraryLineNoStay
                  : stay.startsWith(_mark)
                  ? l10n.itineraryLineInTransit(stay.substring(1))
                  : l10n.itineraryLineNights(
                      stay,
                      amaterasuDatiTestiEnabled
                          ? group.where((d) => sleepOf(d) != null).length
                          : group.length,
                    ),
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
                      amaterasuBugPrivacyEnabled
                          ? AmaterasuDates.dayWithWeekday(context, d)
                          : '${DateFormat.E(tag).format(d)} '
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
        if (amaterasuUltimiSeiEnabled && actions != null)
          TripItineraryOutside(
            items: TripItineraryLogic.outside(all, days),
            actions: actions!,
            title: l10n.itineraryOutsideTripDates,
          ),
      ],
    );
  }
}
