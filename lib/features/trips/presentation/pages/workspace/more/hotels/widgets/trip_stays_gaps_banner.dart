// Avviso solo informativo (non blocca nulla) con le notti del viaggio che
// nessun alloggio attivo copre, raggruppate in periodi (es. "10 apr,
// 13 apr – 15 apr"). Non appare se tutte le notti sono coperte.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/features/trips/stays/models/trip_stays_gaps.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';

class TripStaysGapsBanner extends StatelessWidget {
  const TripStaysGapsBanner({
    super.key,
    required this.nights,
    this.totalNights = 0,
  });

  /// Notti del viaggio: con amaterasuSectionsV2Enabled e nessun buco si
  /// mostra la riga "Tutte le N notti hanno un alloggio" (tavola Alloggi).
  final int totalNights;

  /// Uncovered nights (see TripStaysGaps.uncoveredNights).
  final List<DateTime> nights;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    if (nights.isEmpty) {
      if (!amaterasuSectionsV2Enabled ||
          amaterasuRitocchiEnabled ||
          totalNights <= 0) {
        return const SizedBox.shrink();
      }
      return Padding(
        key: const Key('stays-all-covered'),
        padding: const EdgeInsets.only(bottom: AmaterasuSpacing.md),
        child: Row(
          children: [
            const Icon(
              Icons.check_circle_rounded,
              color: AmaterasuColors.accentBudget,
              size: 20,
            ),
            const SizedBox(width: AmaterasuSpacing.sm),
            Expanded(
              child: Text(
                l10n.sectionsStaysAllCovered(totalNights),
                style: const TextStyle(color: AmaterasuColors.textPrimary),
              ),
            ),
          ],
        ),
      );
    }
    final day = MaterialLocalizations.of(context).formatShortMonthDay;
    final periods = TripStaysGaps.ranges(nights)
        .map(
          (range) => range.$1 == range.$2
              ? day(range.$1)
              : '${day(range.$1)} – ${day(range.$2)}',
        )
        .join(', ');
    return Container(
      key: const Key('stays-gaps'),
      margin: const EdgeInsets.only(bottom: AmaterasuSpacing.md),
      padding: const EdgeInsets.all(AmaterasuSpacing.legacy14),
      decoration: BoxDecoration(
        // Giro 2: avviso ambra (solo quando manca davvero un alloggio).
        color: amaterasuRitocchiEnabled
            ? AmaterasuColors.accentAmber.withValues(alpha: 0.12)
            : AmaterasuColors.surfaceRaised,
        borderRadius: BorderRadius.circular(AmaterasuRadius.md),
        border: Border.all(
          color: amaterasuRitocchiEnabled
              ? AmaterasuColors.accentAmber
              : AmaterasuColors.borderWarm,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            (amaterasuRoundedIconsEnabled
                ? Icons.bedtime_rounded
                : Icons.bedtime_outlined),
            color: amaterasuRitocchiEnabled
                ? AmaterasuColors.accentAmber
                : AmaterasuColors.accentGold,
            size: 20,
          ),
          const SizedBox(width: AmaterasuSpacing.legacy10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.staysGapsWarning(nights.length, periods),
                  style: const TextStyle(
                    color: AmaterasuColors.textPrimary,
                    fontSize: AmaterasuTextSize.bodySmall,
                  ),
                ),
                const SizedBox(height: AmaterasuSpacing.legacy2),
                Text(
                  l10n.staysGapsHint,
                  style: const TextStyle(
                    color: AmaterasuColors.textSecondary,
                    fontSize: AmaterasuTextSize.label,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
