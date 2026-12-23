// Spese v2 (tavola SpeseHome): le spese dell'elenco raggruppate per giorno,
// con la stessa intestazione dell'Audit Trail ("Oggi", "Ieri" o la data).
// Solo quando l'ordine è per data: ordinate per importo i giorni si
// mescolano e le intestazioni si ripeterebbero.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/features/trips/budget/presentation/budget_expense_day.dart';
import 'package:amaterasutrip/features/trips/tools/audit/trip_audit_v2.dart';

// Calendar day only: the createdAt fallback also has the time.
DateTime? _day(Map<String, dynamic> row) {
  final at = budgetExpenseDay(row);
  return at == null ? null : DateUtils.dateOnly(at);
}

/// Whether row [i] of [rows] (already sorted with [sort]) opens a new day.
bool speseV2NewDay(List<Map<String, dynamic>> rows, int i, String sort) {
  if (sort == 'amount-desc' || sort == 'amount-asc') return false;
  return i == 0 || _day(rows[i - 1]) != _day(rows[i]);
}

/// The day heading above the first expense of a day.
class SpeseV2DayHeader extends StatelessWidget {
  const SpeseV2DayHeader({super.key, required this.expense});

  final Map<String, dynamic> expense;

  @override
  Widget build(BuildContext context) => Align(
    alignment: AlignmentDirectional.centerStart,
    child: TripAuditDayHeader(at: budgetExpenseDay(expense)),
  );
}
