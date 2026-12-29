// Spese v2, passo 4 (budget "Il mio / Del gruppo"): la media al giorno.
// Giorni = dal primo all'ultimo giorno con spese, estremi inclusi; con
// amaterasuSoldiEnabled (quinto giro) i giorni del viaggio. Solo
// lettura dei totali già calcolati per i grafici: nessun calcolo nuovo dei
// debiti, la divisione serve solo a mostrare la cifra.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/widgets/common/amaterasu_status_pill.dart';
import 'package:amaterasutrip/features/trips/budget/calculations/budget_money_formatter.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

/// Numero di giorni tra il primo e l'ultimo giorno di [daily] (inclusi).
int speseV2DaySpan(Map<DateTime, int> daily) {
  if (daily.isEmpty) return 0;
  final days = daily.keys.map(DateUtils.dateOnly).toList()..sort();
  // Differenza in ore arrotondata: resiste al cambio dell'ora legale.
  final hours = days.last.difference(days.first).inHours;
  return (hours / 24).round() + 1;
}

class SpeseV2DailyAverage extends StatelessWidget {
  const SpeseV2DailyAverage({
    super.key,
    required this.daily,
    required this.total,
    required this.myShare,
    required this.currency,
    required this.personal,
    this.tripDays,
    this.alone = false,
  });

  /// Giro 20 (D29): one traveller only, so only "Tu … al giorno".
  final bool alone;

  /// Days of the trip (start to end); used when amaterasuSoldiEnabled.
  final int? tripDays;

  final Map<DateTime, int> daily;
  final int total;
  final int myShare;
  final String currency;

  /// Vista "Il mio" (spese personali): una sola media.
  final bool personal;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final trip = tripDays;
    final onTrip = amaterasuSoldiEnabled && trip != null && trip > 0;
    final days = onTrip ? trip : speseV2DaySpan(daily);
    if (days == 0 || total <= 0) return const SizedBox.shrink();
    String perDay(int value) =>
        BudgetMoneyFormatter.format((value / days).round(), currency);
    return Padding(
      key: const Key('spese-v2-daily-average'),
      padding: const EdgeInsets.only(bottom: AmaterasuSpacing.md),
      child: Wrap(
        spacing: AmaterasuSpacing.sm,
        runSpacing: AmaterasuSpacing.sm,
        children: [
          if (personal || alone)
            AmaterasuStatusPill.tone(
              label: l10n.speseDailyMine(perDay(total)),
              tone: AmaterasuStatusTone.neutral,
            )
          else ...[
            AmaterasuStatusPill.tone(
              label: l10n.speseDailyGroup(perDay(total)),
              tone: AmaterasuStatusTone.neutral,
            ),
            AmaterasuStatusPill.tone(
              label: l10n.speseDailyMine(perDay(myShare)),
              tone: AmaterasuStatusTone.neutral,
            ),
          ],
          // Giro 20 (S37): the days are a fact, not a chip like a filter.
          if (amaterasuPuntiMinoriEnabled)
            Padding(
              key: const Key('spese-v2-daily-days'),
              padding: const EdgeInsets.only(top: AmaterasuSpacing.xs),
              child: Text(
                onTrip
                    ? l10n.soldiDailyTripDays(days)
                    : l10n.speseDailyDays(days),
                style: const TextStyle(color: AmaterasuColors.textSecondary),
              ),
            )
          else
            AmaterasuStatusPill.tone(
              label: onTrip
                  ? l10n.soldiDailyTripDays(days)
                  : l10n.speseDailyDays(days),
              tone: AmaterasuStatusTone.neutral,
            ),
        ],
      ),
    );
  }
}
