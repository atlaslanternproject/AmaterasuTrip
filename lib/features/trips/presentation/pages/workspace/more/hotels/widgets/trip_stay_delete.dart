// Eliminazione di un soggiorno con la doppia conferma comune (rossa,
// COERENZA D4): spiega che "annullato" è uno stato e che l'eliminazione vale
// per tutti; mostra l'esito.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_confirm.dart';
import 'package:amaterasutrip/features/trips/stays/data/trip_stays_repository.dart';
import 'package:amaterasutrip/features/trips/stays/models/trip_stay.dart';
import 'package:amaterasutrip/features/trips/stays/models/trip_stay_display.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_message.dart';

Future<void> confirmAndDeleteTripStay(
  BuildContext context,
  TripStaysRepository repository,
  TripStay stay,
) async {
  final l10n = AppLocalizations.of(context)!;
  final messenger = ScaffoldMessenger.of(context);
  // Red destructive action with the shared double confirmation (D4).
  final confirmed = await confirmAmaterasuAction(
    context,
    title: l10n.staysDeleteTitle,
    body: l10n.staysDeleteBody(stay.shownName),
    confirmLabel: l10n.staysDelete,
    destructive: true,
    icon: Icons.delete_outline_rounded,
    keyPrefix: 'stay-delete',
  );
  if (!confirmed) return;

  try {
    await repository.delete(tripId: stay.tripId, stayId: stay.id);
    showAmaterasuMessageOn(messenger, l10n.staysDeleted);
  } catch (_) {
    showAmaterasuMessageOn(messenger, l10n.staysDeleteError);
  }
}
