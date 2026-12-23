// Nono giro, blocco A (G18): prima di cambiare le date del viaggio, Hikari
// avvisa se tappe dell'Itinerario o spese restano fuori dalle nuove date.
// Non si cancella e non si sposta niente: le spese contano lo stesso.
// Senza niente fuori (o se la lettura non riesce) si salva come prima.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_confirm.dart';
import 'package:amaterasutrip/core/widgets/mascot/hikari_mood.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_expense_day.dart';
import 'package:amaterasutrip/features/trips/budget/v2/spese_v2_outside_dates.dart';
import 'package:amaterasutrip/features/trips/itinerary/data/trip_itinerary_repository.dart';
import 'package:amaterasutrip/features/trips/stays/providers/trip_stays_context_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

/// Stops and expenses of [tripId] outside [start]..[end]; (0, 0) when
/// they cannot be read now.
Future<(int, int)> tripDatesOutsideCount(
  WidgetRef ref,
  String tripId,
  DateTime start,
  DateTime end,
) async {
  var stops = 0, expenses = 0;
  try {
    final items = await ref
        .read(tripItineraryRepositoryProvider)
        .watch(tripId)
        .first;
    stops = speseV2OutsideCount(items.map((i) => i.day), start, end);
  } catch (_) {}
  try {
    final api = ref.read(tripStaysBudgetApiProvider(tripId));
    final docs = [
      ...(await api.sharedExpenses().first).docs,
      ...(await api.privateExpenses().first).docs,
    ].where((d) => d.data()['lifecycle'] != 'cancelled');
    expenses = speseV2OutsideCount(
      docs.map((d) => budgetExpenseDay(d.data())),
      start,
      end,
    );
  } catch (_) {}
  return (stops, expenses);
}

/// True to go on with the new dates: nothing outside, or the traveler
/// confirms after Hikari's warning.
Future<bool> tripDatesOutsideConfirm(
  BuildContext context,
  WidgetRef ref,
  String tripId,
  DateTime start,
  DateTime end,
) async {
  final l10n = AppLocalizations.of(context)!;
  final (stops, expenses) = await tripDatesOutsideCount(
    ref,
    tripId,
    start,
    end,
  );
  if (stops == 0 && expenses == 0) return true;
  if (!context.mounted) return false;
  final parts = [
    if (stops > 0) l10n.tripDatesOutsideStopsA(stops),
    if (expenses > 0) l10n.tripDatesOutsideExpensesA(expenses),
  ];
  return confirmAmaterasuAction(
    context,
    keyPrefix: 'trip-dates-outside',
    title: l10n.tripDatesOutsideTitleA,
    body: l10n.tripDatesOutsideA(
      parts.length == 2
          ? l10n.tripDatesOutsideAndA(parts[0], parts[1])
          : parts.single,
    ),
    confirmLabel: l10n.tripDatesOutsideSaveA,
    mascot: HikariMoods.tip,
  );
}
