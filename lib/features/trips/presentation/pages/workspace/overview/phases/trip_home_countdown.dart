// Primo riquadro della Home del viaggio, secondo la fase: Prima il conto
// alla rovescia con l'icona del sole ("Mancano 12 giorni"), Durante il
// giorno del viaggio ("Giorno 3 di 10"), Dopo "Viaggio concluso".

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/appearance/amaterasu_dates.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/features/trips/models/trip.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_home_phase.dart';
import 'trip_home_tile.dart';

class TripHomeCountdown extends StatelessWidget {
  const TripHomeCountdown({
    super.key,
    required this.trip,
    required this.phase,
    required this.now,
  });

  final Trip trip;
  final TripHomePhase phase;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final (day, total) = tripHomeDayOf(trip, now);
    final (icon, title, text) = switch (phase) {
      TripHomePhase.before => (
        Icons.wb_sunny_rounded,
        l10n.tripHomeCountdownTitle,
        l10n.tripHomeDaysLeft(tripHomeDaysToStart(trip, now)),
      ),
      TripHomePhase.during => (
        Icons.today_rounded,
        l10n.tripHomeDuringTitle,
        l10n.tripsDayProgress(day, total),
      ),
      TripHomePhase.after => (
        Icons.flag_rounded,
        l10n.tripHomeAfterTitle,
        l10n.tripHomeEnded(AmaterasuDates.day(context, trip.endDate)),
      ),
    };
    return TripHomeTile(
      key: const Key('trip-home-countdown'),
      icon: icon,
      title: title,
      children: [
        Text(
          text,
          style: const TextStyle(
            color: AmaterasuColors.accentGold,
            fontSize: 22,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}
