// Scelta "Per mese | Per giorno" dell'andamento delle spese (settimo giro,
// blocco A, punto P42): un solo controllo che dice cosa si sta guardando,
// al posto della riga "Totale per mese" con sotto il pulsante "Per giorno".

import 'package:flutter/material.dart';

import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_segments.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

class BudgetTrendSwitchV2 extends StatelessWidget {
  const BudgetTrendSwitchV2({
    super.key,
    required this.monthly,
    required this.onChanged,
  });

  final bool monthly;

  /// True: by month.
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return TripSectionSegments<bool>(
      keyPrefix: 'budget-trend',
      values: const [true, false],
      codeOf: (v) => v ? 'month' : 'day',
      labelOf: (v) => v ? l10n.budgetTrendByMonth : l10n.budgetTrendByDay,
      iconOf: (v) =>
          v ? Icons.calendar_month_rounded : Icons.calendar_view_day_rounded,
      selected: monthly,
      onChanged: onChanged,
    );
  }
}
