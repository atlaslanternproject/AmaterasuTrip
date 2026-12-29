// Card di un viaggio pronta da mostrare (stato, etichetta, date, avanzamento
// e riga in fondo), estratta senza cambiamenti da "I miei viaggi" (1.95.0)
// per usarla identica anche nella Home globale.

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:amaterasutrip/core/appearance/amaterasu_dates.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/models/trip.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_card.dart';

DateTime _dateOnly(DateTime date) => DateTime(date.year, date.month, date.day);

/// Closed trips are completed, trips not started yet upcoming, the others
/// in progress (same rule as "I miei viaggi").
TripCardStatus tripCardStatusOf(Trip trip, DateTime today) {
  if (trip.status == TripStatus.closed) return TripCardStatus.completed;
  if (today.isBefore(_dateOnly(trip.startDate))) {
    return TripCardStatus.upcoming;
  }
  return TripCardStatus.inProgress;
}

/// The card of [trip]; a tap opens the trip.
TripCard tripCardFor(
  BuildContext context,
  Trip trip, {
  required TripCardStatus status,
  required DateTime today,
}) {
  final l10n = AppLocalizations.of(context)!;
  final start = _dateOnly(trip.startDate);
  final totalDays = _dateOnly(trip.endDate).difference(start).inDays + 1;
  final currentDay = today.difference(start).inDays + 1;
  return TripCard(
    status: status,
    coverUrl: trip.coverUrl,
    statusLabel: switch (status) {
      TripCardStatus.inProgress => l10n.tripsInProgress,
      TripCardStatus.upcoming => l10n.tripsUpcoming,
      TripCardStatus.completed => l10n.tripsCompleted,
    },
    title: trip.name,
    // Giro 20 (S109): the common period, never on two lines.
    date: amaterasuPuntiMinoriEnabled
        ? AmaterasuDates.period(context, trip.startDate, trip.endDate)
        : '${AmaterasuDates.day(context, trip.startDate)} — '
              '${AmaterasuDates.day(context, trip.endDate)}',
    destination: trip.destination,
    footer: switch (status) {
      TripCardStatus.inProgress => l10n.tripsDayProgress(
        currentDay.clamp(1, totalDays),
        totalDays,
      ),
      TripCardStatus.upcoming => l10n.tripsUpcomingStatus,
      TripCardStatus.completed => l10n.tripsCompletedStatus,
    },
    progress: switch (status) {
      TripCardStatus.inProgress =>
        totalDays <= 0 ? 0 : (currentDay / totalDays).clamp(0.0, 1.0),
      TripCardStatus.upcoming => 0,
      TripCardStatus.completed => 1,
    },
    onTap: () => context.go('/trips/${trip.id}'),
  );
}
