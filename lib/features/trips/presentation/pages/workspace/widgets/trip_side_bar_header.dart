// Parte alta della barra laterale del viaggio come la tavola Desktop
// (fondamenta 2.0.0): selettore del viaggio (copertina piccola, nome e
// date; tocco = I miei viaggi) e il campo "Cerca nel viaggio" con Ctrl K.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/appearance/amaterasu_dates.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/features/trips/models/trip.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';

class TripSideBarTripPicker extends StatelessWidget {
  const TripSideBarTripPicker({
    super.key,
    required this.trip,
    required this.onTap,
  });

  final Trip? trip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = trip;
    final dates = t == null
        ? ''
        // Nono giro, blocco D: on two lines when long, never cut.
        : '${AmaterasuDates.day(context, t.startDate)} –'
              '${amaterasuBordiLancioEnabled ? '\n' : ' '}'
              '${AmaterasuDates.day(context, t.endDate)}';
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AmaterasuSpacing.sm),
      child: Material(
        color: AmaterasuColors.surfaceCard,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AmaterasuRadius.sm2),
          side: const BorderSide(color: AmaterasuColors.border),
        ),
        child: InkWell(
          key: const Key('trip-side-bar-trip'),
          borderRadius: BorderRadius.circular(AmaterasuRadius.sm2),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(AmaterasuSpacing.sm),
            child: Row(
              children: [
                Container(
                  width: AmaterasuSpacing.xl,
                  height: AmaterasuSpacing.xl,
                  decoration: BoxDecoration(
                    color: AmaterasuColors.surfaceRaised,
                    borderRadius: BorderRadius.circular(AmaterasuRadius.sm),
                  ),
                  child: const Icon(
                    Icons.luggage_rounded,
                    size: AmaterasuTextSize.title,
                    color: AmaterasuColors.accentAmber,
                  ),
                ),
                const SizedBox(width: AmaterasuSpacing.sm2),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        t?.name ?? '',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: AmaterasuColors.textPrimary,
                          fontSize: AmaterasuTextSize.body,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        dates,
                        maxLines: amaterasuBordiLancioEnabled ? 2 : 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: AmaterasuColors.textSecondary,
                          fontSize: AmaterasuTextSize.label,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.unfold_more_rounded,
                  color: AmaterasuColors.textSecondary,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class TripSideBarSearch extends StatelessWidget {
  const TripSideBarSearch({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AmaterasuSpacing.sm,
        AmaterasuSpacing.sm2,
        AmaterasuSpacing.sm,
        AmaterasuSpacing.sm,
      ),
      child: Material(
        color: AmaterasuColors.surfaceWarm,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AmaterasuRadius.sm2),
          side: const BorderSide(color: AmaterasuColors.border),
        ),
        child: InkWell(
          key: const Key('trip-side-bar-search'),
          borderRadius: BorderRadius.circular(AmaterasuRadius.sm2),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AmaterasuSpacing.sm2,
              vertical: AmaterasuSpacing.sm2,
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.search_rounded,
                  size: AmaterasuTextSize.title,
                  color: AmaterasuColors.textSecondary,
                ),
                const SizedBox(width: AmaterasuSpacing.sm),
                Expanded(
                  child: Text(
                    l10n.tripSideBarSearch,
                    style: const TextStyle(
                      color: AmaterasuColors.textSecondary,
                      fontSize: AmaterasuTextSize.bodySmall,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AmaterasuSpacing.xs,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(color: AmaterasuColors.border),
                    borderRadius: BorderRadius.circular(AmaterasuRadius.sm),
                  ),
                  child: Text(
                    l10n.tripSideBarSearchKey,
                    style: const TextStyle(
                      color: AmaterasuColors.textSecondary,
                      fontSize: AmaterasuTextSize.label,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
