// Etichetta colorata dello stato di un soggiorno (prenotato, da confermare,
// annullato), nello stile delle etichette di stato del resto dell'app.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/features/trips/stays/models/trip_stay_status.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_stay_labels.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';

class TripStayStatusChip extends StatelessWidget {
  const TripStayStatusChip({super.key, required this.status});

  final TripStayStatus status;

  @override
  Widget build(BuildContext context) {
    final color = TripStayLabels.statusColor(status);
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AmaterasuSpacing.legacy10,
        vertical: AmaterasuSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(AmaterasuRadius.pill),
        border: Border.all(color: color.withValues(alpha: 0.55)),
      ),
      child: Text(
        TripStayLabels.status(status, AppLocalizations.of(context)!),
        style: TextStyle(
          color: color,
          fontSize: AmaterasuTextSize.label,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
