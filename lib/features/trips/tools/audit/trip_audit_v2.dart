// Audit Trail come la tavola (blocco F): riga sotto il titolo, scelta
// "Tutto / Spese" (lo stesso filtro Sezione di oggi) e voci raggruppate per
// giorno con "Oggi", "Ieri" o la data.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/appearance/amaterasu_dates.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_segments.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_audit_data.dart';
import 'trip_audit_expenses.dart';

DateTime? _dayOf(DateTime? at) =>
    at == null ? null : DateTime(at.year, at.month, at.day);

/// The entry [n] starts a new day (the first one always does).
bool tripAuditNewDay(List<TripAuditEntry> entries, int n) =>
    n == 0 || _dayOf(entries[n - 1].at) != _dayOf(entries[n].at);

/// "Oggi", "Ieri" or the date of [at] (relative to [now]).
String tripAuditDayLabel(BuildContext context, DateTime? at, {DateTime? now}) {
  final l10n = AppLocalizations.of(context)!;
  final day = _dayOf(at);
  if (day == null) return '—';
  final today = _dayOf(now ?? DateTime.now())!;
  if (day == today) return l10n.auditToday;
  if (day == today.subtract(const Duration(days: 1))) {
    return l10n.auditYesterday;
  }
  return AmaterasuDates.day(context, day);
}

class TripAuditDayHeader extends StatelessWidget {
  const TripAuditDayHeader({super.key, required this.at});

  final DateTime? at;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(
      top: AmaterasuSpacing.sm2,
      bottom: AmaterasuSpacing.xs,
    ),
    child: Text(
      tripAuditDayLabel(context, at),
      style: const TextStyle(
        color: AmaterasuColors.accentGold,
        fontWeight: FontWeight.w700,
      ),
    ),
  );
}

/// "Tutto / Spese": sets the Section filter to nothing or to Expenses.
class TripAuditViews extends StatelessWidget {
  const TripAuditViews({
    super.key,
    required this.filters,
    required this.onChanged,
  });

  final TripAuditFilters filters;
  final ValueChanged<TripAuditFilters> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final expenses = filters.section == tripAuditExpenses;
    return TripSectionSegments<bool>(
      keyPrefix: 'audit-view',
      values: const [false, true],
      codeOf: (v) => v ? 'expenses' : 'all',
      labelOf: (v) => v ? l10n.auditViewExpenses : l10n.auditViewAll,
      iconOf: (v) => v ? Icons.payments_rounded : Icons.history_rounded,
      selected: expenses,
      onChanged: (v) =>
          onChanged(filters.copy(section: () => v ? tripAuditExpenses : null)),
    );
  }
}
