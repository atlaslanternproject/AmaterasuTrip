// Vista "Giorno per giorno": striscia dei giorni in alto (scelto oggi, o il
// primo giorno se il viaggio è nel futuro), contenuto del giorno con i
// gruppi per zona, "Riordina" (solo senza filtri) e "Condividi il giorno".

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';

import 'package:amaterasutrip/core/appearance/amaterasu_dates.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_horizontal_strip.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import '../models/trip_itinerary_item.dart';
import '../models/trip_itinerary_logic.dart';
import '../models/trip_itinerary_day_memory.dart';
import 'trip_itinerary_day_content.dart';
import 'trip_itinerary_reorder.dart';
import 'trip_itinerary_outside.dart';
import 'trip_itinerary_share.dart';
import 'trip_itinerary_timeline.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'trip_day_pills.dart';

/// Today when inside the trip, otherwise the first day.
DateTime tripItineraryStartDay(List<DateTime> days, DateTime now) {
  final today = TripItineraryLogic.dateOnly(now);
  return days.contains(today) ? today : days.first;
}

class TripItineraryDayView extends StatefulWidget {
  const TripItineraryDayView({
    super.key,
    required this.all,
    required this.shown,
    required this.days,
    required this.actions,
    required this.filtered,
    required this.onReorder,
    this.tripId = '',
    this.strip = true,
  });

  /// Nono giro, blocco E: false next to the column of days (computer).
  final bool strip;

  final List<TripItineraryItem> all, shown;
  final List<DateTime> days;
  final TripItineraryActions actions;

  /// Trip of the remembered day (1.106.1).
  final String tripId;

  /// Filters are active: reordering is off.
  final bool filtered;
  final ValueChanged<List<TripItineraryItem>> onReorder;

  @override
  State<TripItineraryDayView> createState() => _TripItineraryDayViewState();
}

class _TripItineraryDayViewState extends State<TripItineraryDayView> {
  late DateTime _day = TripItineraryDayMemory.pick(
    widget.tripId,
    widget.days,
    DateTime.now(),
  );
  bool _reordering = false;

  /// The "Fuori dalle date" group is shown instead of a day.
  bool _outside = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final outside = TripItineraryLogic.outside(widget.shown, widget.days);
    final showOutside = _outside && outside.isNotEmpty;
    final items = showOutside
        ? const <TripItineraryItem>[]
        : TripItineraryLogic.ofDay(widget.shown, _day);
    return Column(
      children: [
        // Nono giro, blocco E: the column of days is enough (the strip
        // stays only for the elements outside the dates).
        if (!widget.strip && outside.isEmpty)
          const SizedBox.shrink()
        // Ottavo giro, blocco K2: the common pills with the dates.
        else if (amaterasuGiorniDataEnabled)
          TripDayPills(
            keyPrefix: 'itinerary-strip',
            days: widget.days,
            selected: showOutside ? null : _day,
            onSelected: (d) => setState(() {
              if (d == null) return;
              _day = d;
              TripItineraryDayMemory.remember(widget.tripId, d);
              _outside = false;
              _reordering = false;
            }),
            extra: [
              if (outside.isNotEmpty)
                ChoiceChip(
                  key: const Key('itinerary-strip-outside'),
                  label: Text(l10n.itineraryOutsideDates),
                  selected: showOutside,
                  selectedColor: AmaterasuColors.accentBudget.withValues(
                    alpha: 0.25,
                  ),
                  onSelected: (_) => setState(() {
                    _outside = true;
                    _reordering = false;
                  }),
                ),
            ],
          )
        else
          // Shared strip: arrows, mouse drag and wheel, chosen day in view.
          AmaterasuHorizontalStrip(
            keyPrefix: 'itinerary-day',
            height: 48,
            selected: showOutside
                ? widget.days.length
                : widget.days.indexOf(_day),
            previousLabel: l10n.stripPrevious,
            nextLabel: l10n.stripNext,
            children: [
              for (final (n, d) in widget.days.indexed)
                Padding(
                  padding: const EdgeInsets.only(right: AmaterasuSpacing.sm),
                  child: ChoiceChip(
                    key: Key('itinerary-strip-${n + 1}'),
                    label: Text(AmaterasuDates.day(context, d)),
                    selected: !showOutside && d == _day,
                    selectedColor: AmaterasuColors.accentBudget.withValues(
                      alpha: 0.25,
                    ),
                    onSelected: (_) => setState(() {
                      _day = d;
                      TripItineraryDayMemory.remember(widget.tripId, d);
                      _outside = false;
                      _reordering = false;
                    }),
                  ),
                ),
              if (outside.isNotEmpty)
                ChoiceChip(
                  key: const Key('itinerary-strip-outside'),
                  label: Text(l10n.itineraryOutsideDates),
                  selected: showOutside,
                  selectedColor: AmaterasuColors.accentBudget.withValues(
                    alpha: 0.25,
                  ),
                  onSelected: (_) => setState(() {
                    _outside = true;
                    _reordering = false;
                  }),
                ),
            ],
          ),
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AmaterasuSpacing.md,
            AmaterasuSpacing.xs,
            AmaterasuSpacing.md,
            AmaterasuSpacing.xs,
          ),
          child: Wrap(
            spacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                showOutside
                    ? l10n.itineraryOutsideDates
                    : tripItineraryDayTitle(
                        context,
                        widget.days,
                        _day,
                        withDate: false,
                      ),
                style: const TextStyle(
                  color: AmaterasuColors.accentGold,
                  fontSize: AmaterasuTextSize.legacy16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              AmaterasuButton.tertiary(
                key: const Key('itinerary-reorder'),
                icon: Icons.swap_vert_rounded,
                label: _reordering
                    ? l10n.itineraryReorderDone
                    : l10n.itineraryReorder,
                onPressed:
                    widget.filtered ||
                        items.where((i) => i.time == null).length < 2
                    ? null
                    : () => setState(() => _reordering = !_reordering),
              ),
              AmaterasuButton.tertiary(
                key: const Key('itinerary-share'),
                icon: Icons.ios_share_rounded,
                label: l10n.itineraryShare,
                onPressed: items.isEmpty
                    ? null
                    : () => tripItineraryShareDay(context, _day, items),
              ),
            ],
          ),
        ),
        if (widget.filtered ||
            (amaterasuPulsantiVeriEnabled &&
                items.isNotEmpty &&
                items.where((i) => i.time == null).length < 2))
          Text(
            // Giro 20 (punto 27): why "Riordina" is grey.
            widget.filtered
                ? l10n.itineraryReorderFilters
                : l10n.itineraryReorderFew,
            style: const TextStyle(
              color: AmaterasuColors.textMuted,
              fontSize: AmaterasuTextSize.label,
            ),
          ),
        Expanded(
          child: _reordering
              ? TripItineraryReorderList(items: items, onDone: widget.onReorder)
              : ListView(
                  key: const Key('itinerary-day-list'),
                  padding: const EdgeInsets.fromLTRB(
                    AmaterasuSpacing.md,
                    AmaterasuSpacing.xs,
                    AmaterasuSpacing.md,
                    AmaterasuSpacing.xl,
                  ),
                  children: [
                    TripItineraryEmptyDays(all: widget.all, days: widget.days),
                    if (showOutside)
                      TripItineraryOutside(
                        items: outside,
                        actions: widget.actions,
                      )
                    else if (items.isEmpty)
                      Text(
                        // Giro 20 (punto 42): no filters, the day is empty.
                        amaterasuDatiTestiEnabled && !widget.filtered
                            ? l10n.itineraryDayStillEmpty
                            : l10n.itineraryEmpty,
                        key: const Key('itinerary-day-empty'),
                        style: const TextStyle(
                          color: AmaterasuColors.textSecondary,
                        ),
                      )
                    else
                      TripItineraryDayContent(
                        items: items,
                        actions: widget.actions,
                      ),
                  ],
                ),
        ),
      ],
    );
  }
}
