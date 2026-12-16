// Card comune di un viaggio con la copertina grande (decisione 3 del sesto
// giro): fase, nome, "date · viaggiatori" senza a capo a metà e, prima
// della partenza, il numero grande dei giorni. La stessa in Home ("Prossimo
// viaggio") e in "I miei viaggi" (vista Card). Un tocco apre il viaggio.

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:amaterasutrip/core/appearance/amaterasu_dates.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_cover_presets.dart';
import 'package:amaterasutrip/core/theme/amaterasu_fonts.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/widgets/cards/amaterasu_card_surface.dart';
import 'package:amaterasutrip/features/trips/models/trip.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/trips_v2/trips_v2_groups.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

/// "start – end · travellers": with [keep] the spaces inside each part do
/// not break, so the line wraps only between the parts.
String tripCoverLine(
  String start,
  String end,
  String travellers, {
  bool keep = amaterasuViaggiCardEnabled,
}) {
  String k(String s) => keep ? s.replaceAll(' ', ' ') : s;
  return '${k(start)} – ${k(end)} · ${k(travellers)}';
}

/// The phase written on top of the card.
String tripCoverLabel(AppLocalizations l10n, Trip trip, DateTime today) =>
    switch (tripsV2GroupOf(trip, today)) {
      TripsV2Group.archive => l10n.tripsArchived,
      TripsV2Group.done => l10n.tripsDone,
      TripsV2Group.now when tripsV2DaysTo(trip, today) > 0 =>
        l10n.homeBeforeDeparture,
      TripsV2Group.now => l10n.homeNowTrip,
    };

class TripCoverCard extends StatelessWidget {
  const TripCoverCard({
    super.key,
    required this.trip,
    required this.today,
    this.daysKey,
  });

  final Trip trip;
  final DateTime today;

  /// Key of the big number of days (the Home keeps its own).
  final Key? daysKey;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final days = tripsV2GroupOf(trip, today) == TripsV2Group.now
        ? tripsV2DaysTo(trip, today)
        : 0;
    final cover = trip.coverUrl;
    final fallback = DecoratedBox(
      decoration: BoxDecoration(gradient: AmaterasuCoverPreset.sunset.gradient),
    );
    return AmaterasuCardSurface(
      common: true,
      photo: true,
      today: AmaterasuCardLook.common(photo: true),
      onTap: () => context.go('/trips/${trip.id}'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            height: 150,
            child: cover == null || cover.isEmpty
                ? fallback
                : Image.network(
                    cover,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => fallback,
                  ),
          ),
          Padding(
            padding: const EdgeInsets.all(AmaterasuSpacing.md),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        tripCoverLabel(l10n, trip, today),
                        style: const TextStyle(
                          color: AmaterasuColors.accentAmber,
                          fontSize: AmaterasuTextSize.label,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: AmaterasuSpacing.xs),
                      Text(
                        trip.name,
                        style: const TextStyle(
                          color: AmaterasuColors.textPrimary,
                          fontFamily: AmaterasuFonts.title,
                          fontSize: AmaterasuTextSize.title,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        tripCoverLine(
                          AmaterasuDates.day(context, trip.startDate),
                          AmaterasuDates.day(context, trip.endDate),
                          l10n.tripsTravellers(trip.memberUids.length),
                        ),
                        style: const TextStyle(
                          color: AmaterasuColors.textSecondary,
                          fontSize: AmaterasuTextSize.bodySmall,
                        ),
                      ),
                    ],
                  ),
                ),
                if (days > 0)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        '$days',
                        key: daysKey ?? Key('trip-cover-days-${trip.id}'),
                        style: const TextStyle(
                          color: AmaterasuColors.accentBudget,
                          fontFamily: AmaterasuFonts.title,
                          fontSize: AmaterasuTextSize.display,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        l10n.homeDaysToGo(days),
                        style: const TextStyle(
                          color: AmaterasuColors.textSecondary,
                          fontSize: AmaterasuTextSize.label,
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
