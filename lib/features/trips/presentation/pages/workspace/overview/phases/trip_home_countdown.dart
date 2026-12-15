// Primo riquadro della Home del viaggio, secondo la fase: Prima il conto
// alla rovescia con l'icona del sole ("Mancano 12 giorni"), Durante il
// giorno del viaggio ("Giorno 3 di 10"), Dopo "Viaggio concluso". Con la
// mascotte accesa, accanto al numero Hikari "pronta" (Prima) o
// "festeggia" (Dopo), piccola; dati e calcoli non cambiano.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/appearance/amaterasu_dates.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/widgets/mascot/amaterasu_mascot.dart';
import 'package:amaterasutrip/core/widgets/mascot/hikari_mood.dart';
import 'package:amaterasutrip/features/trips/models/trip.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_home_phase.dart';
import 'trip_home_tile.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';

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
    final mood = switch (phase) {
      TripHomePhase.before => HikariMoods.countdown,
      TripHomePhase.after => HikariMoods.celebrate,
      TripHomePhase.during => null,
    };
    return TripHomeTile(
      key: const Key('trip-home-countdown'),
      icon: icon,
      title: title,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                text,
                style: const TextStyle(
                  color: AmaterasuColors.accentGold,
                  fontSize: AmaterasuTextSize.number,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            if (amaterasuMascotEnabled && mood != null)
              AmaterasuMascot(
                key: const Key('trip-home-hikari'),
                mood: mood,
                size: 56,
              ),
          ],
        ),
      ],
    );
  }
}
