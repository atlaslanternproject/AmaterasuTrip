// Vista "Linea del tempo" dell'Itinerario: tutti i giorni del viaggio in
// una lista unica, intestazione per giorno ("Giorno 2 · 12 apr", "Oggi") e
// dentro i gruppi per zona; avviso dei giorni senza voci in cima e, in
// fondo, il gruppo "Fuori dalle date".

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/appearance/amaterasu_dates.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import '../models/trip_itinerary_item.dart';
import '../models/trip_itinerary_logic.dart';
import 'trip_itinerary_day_content.dart';
import 'trip_itinerary_outside.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';

String tripItineraryDayTitle(
  BuildContext context,
  List<DateTime> days,
  DateTime day, {
  bool withDate = true,
}) {
  final l10n = AppLocalizations.of(context)!;
  // Giro 20 (S54): where the strip already shows the date, only the day.
  final title = !withDate && amaterasuPuntiMinoriEnabled
      ? l10n.itineraryDayNumberK2(days.indexOf(day) + 1)
      : l10n.itineraryDayTitle(
          days.indexOf(day) + 1,
          AmaterasuDates.day(context, day, full: amaterasuGiorniDataEnabled),
        );
  final today = TripItineraryLogic.dateOnly(DateTime.now());
  return day == today ? '$title · ${l10n.itineraryToday}' : title;
}

/// Notice of the trip days without items (unfiltered), or nothing. With the
/// v2 trip data it is one short line ("3 giorni senza voci") that opens and
/// closes the list of dates.
class TripItineraryEmptyDays extends StatefulWidget {
  const TripItineraryEmptyDays({
    super.key,
    required this.all,
    required this.days,
  });

  final List<TripItineraryItem> all;
  final List<DateTime> days;

  @override
  State<TripItineraryEmptyDays> createState() => _EmptyDaysState();
}

class _EmptyDaysState extends State<TripItineraryEmptyDays> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    final empty = TripItineraryLogic.emptyDays(widget.all, widget.days);
    if (empty.isEmpty) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context)!;
    final dates = empty.map((d) => AmaterasuDates.day(context, d)).join(', ');
    const gold = TextStyle(color: AmaterasuColors.accentGold);
    if (!amaterasuTripDataV2Enabled) {
      return Padding(
        padding: const EdgeInsets.only(bottom: AmaterasuSpacing.legacy10),
        child: Text(
          l10n.itineraryEmptyDays(dates),
          key: const Key('itinerary-empty-days'),
          style: gold,
        ),
      );
    }
    return Padding(
      padding: const EdgeInsets.only(bottom: AmaterasuSpacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            key: const Key('itinerary-empty-days'),
            onTap: () => setState(() => _open = !_open),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  amaterasuParoleItinerarioEnabled
                      ? l10n.itineraryEmptyDaysShortG(empty.length)
                      : l10n.itineraryEmptyDaysShort(empty.length),
                  style: gold,
                ),
                Icon(
                  _open ? Icons.expand_less_rounded : Icons.expand_more_rounded,
                  color: AmaterasuColors.accentGold,
                ),
              ],
            ),
          ),
          if (_open)
            Text(
              dates,
              key: const Key('itinerary-empty-days-list'),
              style: const TextStyle(color: AmaterasuColors.textSecondary),
            ),
        ],
      ),
    );
  }
}

class TripItineraryTimeline extends StatelessWidget {
  const TripItineraryTimeline({
    super.key,
    required this.all,
    required this.shown,
    required this.days,
    required this.actions,
  });

  final List<TripItineraryItem> all, shown;
  final List<DateTime> days;
  final TripItineraryActions actions;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final withItems = [
      for (final d in days)
        if (TripItineraryLogic.ofDay(shown, d).isNotEmpty) d,
    ];
    final outside = TripItineraryLogic.outside(shown, days);
    return ListView(
      key: const Key('itinerary-timeline'),
      padding: const EdgeInsets.fromLTRB(
        AmaterasuSpacing.md,
        AmaterasuSpacing.xs,
        AmaterasuSpacing.md,
        AmaterasuSpacing.xl,
      ),
      children: [
        TripItineraryEmptyDays(all: all, days: days),
        if (withItems.isEmpty && outside.isEmpty)
          Text(
            l10n.itineraryEmpty,
            style: const TextStyle(color: AmaterasuColors.textSecondary),
          ),
        for (final d in withItems) ...[
          Padding(
            padding: const EdgeInsets.only(
              top: AmaterasuSpacing.sm,
              bottom: AmaterasuSpacing.sm,
            ),
            child: Text(
              tripItineraryDayTitle(context, days, d),
              key: Key('itinerary-day-${days.indexOf(d) + 1}'),
              style: const TextStyle(
                color: AmaterasuColors.accentGold,
                fontSize: AmaterasuTextSize.section,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          TripItineraryDayContent(
            items: TripItineraryLogic.ofDay(shown, d),
            actions: actions,
          ),
        ],
        TripItineraryOutside(items: outside, actions: actions),
      ],
    );
  }
}
