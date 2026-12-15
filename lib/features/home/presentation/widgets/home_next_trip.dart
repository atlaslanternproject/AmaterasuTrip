// Home come la tavola Main: la card "Prossimo viaggio" con la copertina,
// la fase ("Prima della partenza" o "In viaggio adesso"), nome, date e
// viaggiatori e, prima della partenza, il numero grande dei giorni.
// Card comune con la foto in testa; un tocco apre il viaggio.

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:amaterasutrip/core/appearance/amaterasu_dates.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_cover_presets.dart';
import 'package:amaterasutrip/core/theme/amaterasu_fonts.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/widgets/cards/amaterasu_card_surface.dart';
import 'package:amaterasutrip/features/trips/models/trip.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/trips_v2/trips_v2_groups.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

class HomeNextTrip extends StatelessWidget {
  const HomeNextTrip({super.key, required this.trip, required this.today});

  final Trip trip;
  final DateTime today;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final days = tripsV2DaysTo(trip, today);
    final cover = trip.coverUrl;
    final fallback = DecoratedBox(
      decoration: BoxDecoration(gradient: AmaterasuCoverPreset.sunset.gradient),
    );
    return AmaterasuCardSurface(
      key: const Key('home-next-trip'),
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
                        days > 0 ? l10n.homeBeforeDeparture : l10n.homeNowTrip,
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
                        '${AmaterasuDates.day(context, trip.startDate)} – '
                        '${AmaterasuDates.day(context, trip.endDate)} · '
                        '${l10n.tripsTravellers(trip.memberUids.length)}',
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
                        key: const Key('home-countdown'),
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
