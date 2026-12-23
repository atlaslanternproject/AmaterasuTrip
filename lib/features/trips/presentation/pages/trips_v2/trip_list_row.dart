// Riga di un viaggio nella vista Elenco di "I miei viaggi" (tavola Viaggi):
// nome, date e viaggiatori, a destra "tra N giorni", "In corso",
// "Concluso" o "Archiviato". Card comune; un tocco apre il viaggio.

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:amaterasutrip/core/appearance/amaterasu_dates.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/widgets/cards/amaterasu_card_surface.dart';
import 'package:amaterasutrip/features/trips/models/trip.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import '../../widgets/trip_cover_card.dart';
import 'trips_v2_groups.dart';

class TripListRow extends StatelessWidget {
  const TripListRow({super.key, required this.trip, required this.today});

  final Trip trip;
  final DateTime today;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final days = tripsV2DaysTo(trip, today);
    final status = switch (tripsV2GroupOf(trip, today)) {
      TripsV2Group.archive => l10n.tripsArchived,
      TripsV2Group.done => l10n.tripsDone,
      TripsV2Group.now when days > 0 => l10n.tripsInDays(days),
      TripsV2Group.now => l10n.tripsInProgress,
    };
    return AmaterasuCardSurface(
      key: Key('trips-row-${trip.id}'),
      common: true,
      today: AmaterasuCardLook.common(),
      padding: const EdgeInsets.symmetric(
        horizontal: AmaterasuSpacing.md,
        vertical: AmaterasuSpacing.sm2,
      ),
      onTap: () => context.go('/trips/${trip.id}'),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  trip.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AmaterasuColors.textPrimary,
                    fontSize: AmaterasuTextSize.body,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: AmaterasuSpacing.xs),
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
          const SizedBox(width: AmaterasuSpacing.sm),
          Text(
            status,
            style: const TextStyle(
              color: AmaterasuColors.accentAmber,
              fontSize: AmaterasuTextSize.label,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
