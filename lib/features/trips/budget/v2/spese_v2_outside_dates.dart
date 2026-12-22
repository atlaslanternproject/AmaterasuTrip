// Nono giro, blocco A (G18): le spese fuori dalle date del viaggio (succede
// quando si accorciano le date) contano lo stesso nei totali; in Spese una
// riga leggera lo dice, così non sembrano sparite né sbagliate.

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_expense_day.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

/// How many of [days] fall before [start] or after [end] (days only).
int speseV2OutsideCount(
  Iterable<DateTime?> days,
  DateTime start,
  DateTime end,
) {
  final first = DateUtils.dateOnly(start), last = DateUtils.dateOnly(end);
  return days
      .whereType<DateTime>()
      .map(DateUtils.dateOnly)
      .where((d) => d.isBefore(first) || d.isAfter(last))
      .length;
}

class SpeseV2OutsideDates extends StatelessWidget {
  const SpeseV2OutsideDates({
    super.key,
    required this.docs,
    required this.range,
  });

  final List<QueryDocumentSnapshot<Map<String, dynamic>>> docs;

  /// First and last day of the trip; null = nothing to say.
  final Future<(DateTime, DateTime)?> range;

  @override
  Widget build(BuildContext context) => FutureBuilder<(DateTime, DateTime)?>(
    future: range,
    builder: (context, snap) {
      final r = snap.data;
      if (r == null) return const SizedBox.shrink();
      final count = speseV2OutsideCount(
        docs.map((d) => budgetExpenseDay(d.data())),
        r.$1,
        r.$2,
      );
      if (count == 0) return const SizedBox.shrink();
      return Padding(
        key: const Key('spese-outside-dates'),
        padding: const EdgeInsets.only(bottom: AmaterasuSpacing.sm),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(
              Icons.event_busy_rounded,
              size: 18,
              color: AmaterasuColors.textMuted,
            ),
            const SizedBox(width: AmaterasuSpacing.sm),
            Expanded(
              child: Text(
                AppLocalizations.of(context)!.speseOutsideDatesA(count),
                style: const TextStyle(color: AmaterasuColors.textSecondary),
              ),
            ),
          ],
        ),
      );
    },
  );
}
