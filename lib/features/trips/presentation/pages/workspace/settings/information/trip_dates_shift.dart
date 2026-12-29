// Giro 20 (punto 38): se la nuova partenza va dopo il ritorno, anche il
// ritorno si sposta tenendo la durata del viaggio, e lo si dice prima di
// salvare (prima diventava lo stesso giorno senza avvisare).

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_confirm.dart';
import 'package:amaterasutrip/core/widgets/mascot/hikari_mood.dart';
import 'package:amaterasutrip/features/trips/presentation/utils/trip_date_formatter.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

/// The return day after moving the departure to [start]: the same length
/// of the trip (from [oldStart] to [oldEnd]).
DateTime tripShiftedEnd(DateTime oldStart, DateTime oldEnd, DateTime start) {
  final a = DateUtils.dateOnly(oldStart), b = DateUtils.dateOnly(oldEnd);
  final days = b.isBefore(a) ? 0 : b.difference(a).inDays;
  return DateTime(start.year, start.month, start.day + days);
}

/// Says that the return moves to [end] too; true to save.
Future<bool> tripDatesShiftConfirm(
  BuildContext context,
  DateTime start,
  DateTime end,
) {
  final l10n = AppLocalizations.of(context)!;
  final days =
      DateUtils.dateOnly(end).difference(DateUtils.dateOnly(start)).inDays + 1;
  return confirmAmaterasuAction(
    context,
    keyPrefix: 'trip-dates-shift',
    title: l10n.tripDatesShiftTitle,
    body: l10n.tripDatesShiftBody(
      formatTripDateWithYear(end, Localizations.localeOf(context)),
      days,
    ),
    confirmLabel: l10n.tripDatesOutsideSaveA,
    mascot: HikariMoods.tip,
  );
}
