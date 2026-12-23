// Blocco "Previsto e speso" delle Statistiche (Budget 2, punto 7): una
// riga per sezione con previsto, speso e differenza nella valuta del budget;
// "parziale" quando un importo non si è potuto convertire.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/features/trips/budget/calculations/budget_money_formatter.dart';
import 'package:amaterasutrip/features/trips/sections/editor/trip_section_block.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_stats_data.dart';
import 'trip_stats_planned.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';

class TripStatsPlannedBlock extends StatelessWidget {
  const TripStatsPlannedBlock({super.key, required this.data});

  final TripStatsData data;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final rows = TripStatsPlanned.rows(data);
    final currency = data.expenses?.currency;
    if (rows.isEmpty || currency == null) return const SizedBox.shrink();
    String money(int v) => BudgetMoneyFormatter.format(v, currency);
    String name(String section) => switch (section) {
      'stays' => l10n.statsPlannedStays,
      'transports' => l10n.statsPlannedTransports,
      'reservations' => l10n.statsPlannedBookings,
      _ => l10n.statsPlannedRestaurants,
    };
    return TripSectionBlock(
      key: const Key('stats-planned'),
      title: l10n.statsPlannedTitle,
      icon: Icons.compare_arrows_rounded,
      children: [
        for (final r in rows)
          Padding(
            key: Key('stats-planned-${r.section}'),
            padding: const EdgeInsets.symmetric(
              vertical: AmaterasuSpacing.legacy6,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name(r.section),
                  style: const TextStyle(
                    color: AmaterasuColors.textPrimary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  l10n.statsPlannedLine(
                    money(r.planned),
                    money(r.spent),
                    money(r.spent - r.planned),
                  ),
                  style: TextStyle(
                    color: r.spent > r.planned && r.planned > 0
                        ? AmaterasuColors.accentGold
                        : AmaterasuColors.textSecondary,
                  ),
                ),
                if (r.partial)
                  Text(
                    l10n.statsPlannedPartial,
                    style: const TextStyle(
                      color: AmaterasuColors.textMuted,
                      fontSize: AmaterasuTextSize.label,
                    ),
                  ),
              ],
            ),
          ),
        Text(
          l10n.statsPlannedNote,
          style: const TextStyle(
            color: AmaterasuColors.textMuted,
            fontSize: AmaterasuTextSize.label,
          ),
        ),
      ],
    );
  }
}
