// Spese v2, blocco H: l'ordine della tabella delle spese quando si tocca
// l'intestazione di una colonna, e il testo di ogni cella. Gli importi in
// valute diverse non si mescolano: prima la valuta, poi l'importo in unità
// minime intere.

import 'package:flutter/widgets.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';

import 'package:amaterasutrip/core/appearance/amaterasu_dates.dart';
import 'package:amaterasutrip/features/trips/budget/calculations/budget_money_formatter.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_expense_day.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_l10n.dart';

/// Columns of the expense table, in display order.
enum SpeseV2Column { date, title, category, payer, status, amount }

Map<String, dynamic> _snap(Map<String, dynamic> data) => data['snapshot'] is Map
    ? Map<String, dynamic>.from(data['snapshot'] as Map)
    : const <String, dynamic>{};

/// The shown status of an expense (paid, planned, outstanding).
String speseV2StatusLabel(Map<String, dynamic> data, bool it) =>
    switch (_snap(data)['status']?.toString() ?? '') {
      'paid' => budgetL10n(it).btListPaid,
      'planned' => budgetL10n(it).btStatusPlanned,
      'outstanding' => budgetL10n(it).btStatusOutstanding,
      _ => budgetL10n(it).btListStatusUnavailable,
    };

/// Who advanced the money (usernames, comma separated; '' if unknown).
String speseV2PayersOf(Map<String, dynamic> data, Map<String, String> names) {
  final advances = _snap(data)['advances'];
  if (advances is! Map) return '';
  return [
    for (final e in advances.entries)
      if (e.value is Map &&
          (e.value as Map)['minorUnits'] is int &&
          ((e.value as Map)['minorUnits'] as int) > 0)
        names[e.key.toString()] ?? '—',
  ].join(', ');
}

/// Currency and minor units of the expense total ('' and null if missing).
(String, int?) speseV2TotalOf(Map<String, dynamic> data) {
  final total = _snap(data)['total'];
  if (total is! Map) return ('', null);
  final units = total['minorUnits'];
  return (total['currency']?.toString() ?? '', units is int ? units : null);
}

// Only called when at least one side is missing.
int _nullsLast(Object? a, Object? b) =>
    a == null && b == null ? 0 : (a == null ? 1 : -1);

/// Compares two expenses by [column]; [labelOf] gives the shown text for
/// the category and the status. Missing values always go last.
int speseV2CompareBy(
  SpeseV2Column column,
  Map<String, dynamic> a,
  Map<String, dynamic> b, {
  required String Function(SpeseV2Column, Map<String, dynamic>) labelOf,
  bool ascending = true,
}) {
  int dir(int v) => ascending ? v : -v;
  switch (column) {
    case SpeseV2Column.date:
      final da = budgetExpenseDay(a), db = budgetExpenseDay(b);
      if (da == null || db == null) return _nullsLast(da, db);
      return dir(da.compareTo(db));
    case SpeseV2Column.amount:
      final (ca, ua) = speseV2TotalOf(a);
      final (cb, ub) = speseV2TotalOf(b);
      if (ua == null || ub == null) return _nullsLast(ua, ub);
      final byCurrency = ca.compareTo(cb);
      if (byCurrency != 0) return byCurrency;
      return dir(ua.compareTo(ub));
    case SpeseV2Column.title:
    case SpeseV2Column.category:
    case SpeseV2Column.payer:
    case SpeseV2Column.status:
      return dir(
        labelOf(
          column,
          a,
        ).toLowerCase().compareTo(labelOf(column, b).toLowerCase()),
      );
  }
}

/// The text shown in a cell: [label] for the text columns, the formatted
/// day and amount for the others.
String speseV2Shown(
  BuildContext context,
  SpeseV2Column c,
  Map<String, dynamic> data,
  String label,
  bool it,
) {
  switch (c) {
    case SpeseV2Column.date:
      final day = budgetExpenseDay(data);
      return day == null ? '—' : AmaterasuDates.day(context, day);
    case SpeseV2Column.amount:
      final (currency, units) = speseV2TotalOf(data);
      return units == null ? '—' : BudgetMoneyFormatter.format(units, currency);
    case SpeseV2Column.title:
      return label.isEmpty ? budgetL10n(it).btUntitledExpense : label;
    // Giro 20 (S42): nobody paid yet is said, never "Pagato da —".
    case SpeseV2Column.payer when label.isEmpty && amaterasuPuntiMinoriEnabled:
      return budgetL10n(it).speseNotPaidYet;
    default:
      return label.isEmpty ? '—' : label;
  }
}
