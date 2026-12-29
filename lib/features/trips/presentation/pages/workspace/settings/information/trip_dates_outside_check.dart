// Nono giro, blocco A (G18): prima di cambiare le date del viaggio, Hikari
// avvisa se tappe dell'Itinerario o spese restano fuori dalle nuove date.
// Non si cancella e non si sposta niente: le spese contano lo stesso.
// Senza niente fuori (o se la lettura non riesce) si salva come prima.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/reservations/providers/trip_reservations_provider.dart';
import 'package:amaterasutrip/features/trips/stays/providers/trip_stays_provider.dart';
import 'package:amaterasutrip/features/trips/transports/providers/trip_transports_provider.dart';

import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_confirm.dart';
import 'package:amaterasutrip/core/widgets/mascot/hikari_mood.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_expense_day.dart';
import 'package:amaterasutrip/features/trips/budget/v2/spese_v2_outside_dates.dart';
import 'package:amaterasutrip/features/trips/itinerary/data/trip_itinerary_repository.dart';
import 'package:amaterasutrip/features/trips/stays/providers/trip_stays_context_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

/// What of [tripId] falls outside [start]..[end]; 0 for what cannot be
/// read now. Giro 20 (punto 38): also stays, transports and bookings.
typedef TripDatesOutside = ({
  int stops,
  int expenses,
  int stays,
  int transports,
  int bookings,
});

Future<TripDatesOutside> tripDatesOutsideCount(
  WidgetRef ref,
  String tripId,
  DateTime start,
  DateTime end,
) async {
  var stops = 0, expenses = 0, stays = 0, transports = 0, bookings = 0;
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
  if (amaterasuModuliChiariEnabled) {
    try {
      final list = await ref
          .read(tripStaysRepositoryProvider)
          .watch(tripId)
          .first;
      // A stay counts once even with both days outside.
      stays = list
          .where(
            (s) =>
                speseV2OutsideCount(
                  [s.checkInDate, s.checkOutDate],
                  start,
                  end,
                ) >
                0,
          )
          .length;
    } catch (_) {}
    try {
      final list = await ref
          .read(tripTransportsStoreProvider)
          .watch(tripId)
          .first;
      transports = speseV2OutsideCount(
        list.map((t) => t.departureDate),
        start,
        end,
      );
    } catch (_) {}
    try {
      final list = await ref
          .read(tripReservationsStoreProvider)
          .watch(tripId)
          .first;
      bookings = speseV2OutsideCount(list.map((r) => r.date), start, end);
    } catch (_) {}
  }
  return (
    stops: stops,
    expenses: expenses,
    stays: stays,
    transports: transports,
    bookings: bookings,
  );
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
  final out = await tripDatesOutsideCount(ref, tripId, start, end);
  final parts = [
    if (out.stops > 0) l10n.tripDatesOutsideStopsA(out.stops),
    if (out.stays > 0) l10n.tripDatesOutsideStays(out.stays),
    if (out.transports > 0) l10n.tripDatesOutsideTransports(out.transports),
    if (out.bookings > 0) l10n.tripDatesOutsideBookings(out.bookings),
    if (out.expenses > 0) l10n.tripDatesOutsideExpensesA(out.expenses),
  ];
  if (parts.isEmpty) return true;
  if (!context.mounted) return false;
  return confirmAmaterasuAction(
    context,
    keyPrefix: 'trip-dates-outside',
    title: l10n.tripDatesOutsideTitleA,
    body: l10n.tripDatesOutsideA(
      parts.length == 1
          ? parts.single
          : l10n.tripDatesOutsideAndA(
              parts.sublist(0, parts.length - 1).join(', '),
              parts.last,
            ),
    ),
    confirmLabel: l10n.tripDatesOutsideSaveA,
    mascot: HikariMoods.tip,
  );
}
