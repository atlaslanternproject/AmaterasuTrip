// Alloggi nella vista "Elenco" (giro 11, D2): la riga comune delle sezioni
// (TripSectionListRow) con tipo, nome, "12 – 16 apr · 4 notti · zona",
// stato e freccia ›.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_list_row.dart';
import 'package:amaterasutrip/features/trips/stays/models/trip_stay.dart';
import 'package:amaterasutrip/features/trips/stays/models/trip_stay_display.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_stay_card_v2.dart';
import 'trip_stay_labels.dart';

Widget tripStayListRow(
  BuildContext context,
  TripStay stay, {
  VoidCallback? onOpen,
}) {
  final l10n = AppLocalizations.of(context)!;
  return TripSectionListRow(
    keyPrefix: 'stay',
    id: stay.id,
    leading: Icon(
      TripStayLabels.typeIcon(stay.type),
      size: 20,
      color: AmaterasuColors.accentBudget,
    ),
    title: stay.shownName,
    subtitle: tripStayLineV2(context, stay),
    status: (
      TripStayLabels.status(stay.status, l10n),
      TripStayLabels.statusColor(stay.status),
    ),
    inactive: !stay.isActive,
    onOpen: onOpen,
  );
}
