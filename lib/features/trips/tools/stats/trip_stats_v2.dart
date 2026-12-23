// Parte alta delle Statistiche come la tavola (blocco F): quattro numeri
// (giorni, città, luoghi visitati, distanza tra le tappe), grafico della
// distanza per giorno e "In breve" (ristoranti e spese, con Vedi Spese).

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/itinerary/presentation/trip_itinerary_distance.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:amaterasutrip/core/appearance/amaterasu_appearance_provider.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/features/trips/budget/calculations/budget_money_formatter.dart';
import 'package:amaterasutrip/features/trips/itinerary/models/trip_itinerary_logic.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/features/trips/sections/editor/trip_section_block.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_stats.dart';
import 'trip_stats_data.dart';
import 'trip_stats_walk.dart';

const _muted = TextStyle(
  color: AmaterasuColors.textMuted,
  fontSize: AmaterasuTextSize.label,
);

/// One number of the top row (shared with the page of today).
Widget tripStatsNumber(String key, String value, String label) => Container(
  key: Key('stats-$key'),
  width: 150,
  padding: const EdgeInsets.all(AmaterasuSpacing.legacy14),
  decoration: BoxDecoration(
    color: AmaterasuColors.surfaceRaised,
    borderRadius: BorderRadius.circular(AmaterasuRadius.md2),
    border: Border.all(color: AmaterasuColors.borderWarm),
  ),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        value,
        style: const TextStyle(
          color: AmaterasuColors.accentGold,
          fontSize: AmaterasuTextSize.number,
          fontWeight: FontWeight.w700,
        ),
      ),
      Text(label, style: _muted),
    ],
  ),
);

class TripStatsTop extends ConsumerWidget {
  const TripStatsTop({super.key, required this.tripId, required this.data});

  final String tripId;
  final TripStatsData data;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final s = TripStats.from(data);
    final e = data.expenses;
    final trip = ref.watch(tripProvider(tripId)).asData?.value;
    final days = trip == null
        ? const <DateTime>[]
        : TripItineraryLogic.days(trip.startDate, trip.endDate);
    final items = ref.watch(tripStatsItineraryProvider(tripId)).asData?.value;
    final km = tripStatsKmPerDay(items ?? const [], days);
    final units = ref.watch(amaterasuAppearanceProvider).units;
    final total = km.fold(0.0, (a, b) => a + b);
    final most = km.fold(0.0, (a, b) => b > a ? b : a);
    const text = TextStyle(color: AmaterasuColors.textPrimary);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            tripStatsNumber('days', '${days.length}', l10n.statsDays),
            tripStatsNumber('cities', '${s.cities.length}', l10n.statsCities),
            tripStatsNumber('visited', '${s.visited}', l10n.statsVisitedPlaces),
            tripStatsNumber(
              'km',
              tripItineraryDistance(context, total, units),
              l10n.statsKm,
            ),
          ],
        ),
        const SizedBox(height: AmaterasuSpacing.sm2),
        if (days.isNotEmpty)
          TripSectionBlock(
            title: l10n.statsKmPerDay,
            icon: Icons.bar_chart_rounded,
            children: [
              SizedBox(
                key: const Key('stats-km-chart'),
                height: 120,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    for (final (n, k) in km.indexed)
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Container(
                              height: most == 0 ? 2 : 2 + 90 * k / most,
                              margin: const EdgeInsets.symmetric(
                                horizontal: AmaterasuSpacing.legacy2,
                              ),
                              decoration: BoxDecoration(
                                color: AmaterasuColors.accentOrange,
                                borderRadius: BorderRadius.circular(
                                  AmaterasuRadius.sm2,
                                ),
                              ),
                            ),
                            // M42: the day number on one line, smaller if
                            // the bar is narrow (no digits one under another).
                            if (amaterasuPiccoliEnabled)
                              FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(
                                  '${n + 1}',
                                  maxLines: 1,
                                  softWrap: false,
                                  style: _muted,
                                ),
                              )
                            else
                              Text('${n + 1}', style: _muted),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
              Text(l10n.statsKmNote, style: _muted),
            ],
          ),
        TripSectionBlock(
          title: l10n.statsInShort,
          icon: Icons.auto_awesome_rounded,
          children: [
            Text(l10n.statsTried(s.tried, s.restaurants), style: text),
            if (s.averageRating != null)
              Text(
                l10n.statsRating(s.averageRating!.toStringAsFixed(1)),
                style: text,
              ),
            Text(
              '${l10n.statsSpent}: ${e == null ? '—' : BudgetMoneyFormatter.format(e.totals.total, e.currency)}',
              key: const Key('stats-spent'),
              style: text,
            ),
            Align(
              alignment: Alignment.centerLeft,
              child: AmaterasuButton.tertiary(
                key: const Key('stats-see-expenses'),
                label: l10n.statsSeeExpenses,
                onPressed: () => context.push('/trips/$tripId/more/expenses'),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
