// Prenotazioni nelle viste: nome e icona della categoria e come appare una
// prenotazione (luogo, data e ora, stato e categoria, scadenza per
// prenotare in evidenza, codice, intestatario, biglietti, partecipanti,
// regole di cancellazione, costo, note, link e foto del luogo Google).

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/appearance/amaterasu_dates.dart';

import 'package:amaterasutrip/features/trips/reservations/models/trip_reservation.dart';
import 'package:amaterasutrip/features/trips/reservations/models/trip_reservation_category.dart';
import 'package:amaterasutrip/features/trips/sections/editor/trip_section_pickers.dart';
import 'package:amaterasutrip/features/trips/sections/models/trip_booking_status.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_chip.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_entry.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_labels.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/format/amaterasu_format.dart';

abstract final class TripReservationLabels {
  static String category(TripReservationCategory c, AppLocalizations l10n) =>
      switch (c) {
        TripReservationCategory.ticket => l10n.reservationCategoryTicket,
        TripReservationCategory.entry => l10n.reservationCategoryEntry,
        TripReservationCategory.tour => l10n.reservationCategoryTour,
        TripReservationCategory.excursion => l10n.reservationCategoryExcursion,
        TripReservationCategory.other => l10n.reservationCategoryOther,
      };

  static IconData icon(TripReservationCategory c) => switch (c) {
    TripReservationCategory.ticket =>
      (amaterasuRoundedIconsEnabled
          ? Icons.local_activity_rounded
          : Icons.local_activity_outlined),
    TripReservationCategory.entry =>
      (amaterasuRoundedIconsEnabled
          ? Icons.museum_rounded
          : Icons.museum_outlined),
    TripReservationCategory.tour =>
      (amaterasuRoundedIconsEnabled ? Icons.tour_rounded : Icons.tour_outlined),
    TripReservationCategory.excursion => Icons.hiking_rounded,
    TripReservationCategory.other =>
      (amaterasuRoundedIconsEnabled
          ? Icons.confirmation_number_rounded
          : Icons.confirmation_number_outlined),
  };
}

TripSectionEntry tripReservationEntry(
  BuildContext context,
  TripReservation item,
  String Function(String uid) nameOf, {
  DateTime? today,
}) {
  final l10n = AppLocalizations.of(context)!;
  final day = tripSectionWhen(context, item.date, item.time);
  final city = item.zoneCity;
  final when = city == null || day.isEmpty ? day : '$day ($city)';
  final cost = TripSectionLabels.cost(
    item.estimatedCostMinorUnits,
    item.estimatedCostCurrency,
    l10n,
  );
  final url = item.bookingUrl;
  final bookBy = item.status == TripBookingStatus.toBook ? item.bookBy : null;
  final now = today ?? DateTime.now();
  final daysLeft = bookBy?.difference(DateTime(now.year, now.month, now.day));
  final place = [
    item.place.name,
    item.place.address,
  ].whereType<String>().toSet().join(' · ');
  return TripSectionEntry(
    id: item.id,
    icon: TripReservationLabels.icon(item.category),
    title: item.name,
    subtitle: place.isEmpty ? null : place,
    highlight: when.isEmpty ? null : when,
    inactive: !item.isActive,
    chips: [
      TripSectionLabels.statusChip(item.status, l10n),
      // P36: "Altro" is not shown next to a label of your own.
      if (!amaterasuPiccoliEnabled ||
          item.category != TripReservationCategory.other ||
          item.customCategories.isEmpty)
        TripSectionChip(
          label: TripReservationLabels.category(item.category, l10n),
          color: AmaterasuColors.accentGold,
          icon: TripReservationLabels.icon(item.category),
        ),
      if (bookBy != null)
        TripSectionChip(
          key: Key('reservation-book-by-${item.id}'),
          label: l10n.reservationBookByValue(
            AmaterasuDates.day(context, bookBy),
          ),
          // Warning color in the last 3 days (or when the day has passed).
          color: daysLeft!.inDays <= 3
              ? AmaterasuColors.error
              : AmaterasuColors.accentGold,
          icon: Icons.alarm_rounded,
        ),
      for (final label in item.customCategories)
        TripSectionChip(
          label: label,
          color: AmaterasuColors.textSecondary,
          icon: Icons.label_outline_rounded,
        ),
    ],
    lines: [
      if (item.bookingCode case final code?)
        TripSectionLine(
          (amaterasuRoundedIconsEnabled
              ? Icons.confirmation_number_rounded
              : Icons.confirmation_number_outlined),
          l10n.sectionsBookingCodeValue(code),
        ),
      if (item.holder case final holder?)
        TripSectionLine(
          (amaterasuRoundedIconsEnabled
              ? Icons.badge_rounded
              : Icons.badge_outlined),
          l10n.reservationHolderValue(holder),
        ),
      if (item.ticketCount case final count?)
        TripSectionLine(
          (amaterasuRoundedIconsEnabled
              ? Icons.local_activity_rounded
              : Icons.local_activity_outlined),
          l10n.reservationTicketsValue(count),
        ),
      if (item.participantUids.isNotEmpty)
        TripSectionLine(
          (amaterasuRoundedIconsEnabled
              ? Icons.people_rounded
              : Icons.people_outline),
          l10n.reservationParticipantsValue(
            (amaterasuFormattatoriEnabled
                    ? amaterasuNomiViaggiatori(item.participantUids.map(nameOf))
                    : item.participantUids.map(nameOf))
                .join(', '),
          ),
        ),
      if (item.cancellationPolicy case final policy?)
        TripSectionLine(
          (amaterasuRoundedIconsEnabled
              ? Icons.event_busy_rounded
              : Icons.event_busy_outlined),
          l10n.reservationPolicyValue(policy),
        ),
      if (cost != null)
        TripSectionLine(
          (amaterasuRoundedIconsEnabled
              ? Icons.payments_rounded
              : Icons.payments_outlined),
          cost,
          money: (item.estimatedCostMinorUnits!, item.estimatedCostCurrency!),
          moneyText: l10n.sectionsCostEstimated,
        ),
      if (item.notes case final notes?)
        TripSectionLine(
          (amaterasuRoundedIconsEnabled
              ? Icons.notes_rounded
              : Icons.notes_outlined),
          notes,
        ),
    ],
    links: [
      if (url != null) (l10n.reservationLink, url),
      ...TripSectionLabels.usefulLinks(item.usefulLinks, l10n),
    ],
    photoPlaceId: item.place.placeId,
    maps: item.place.maps,
  );
}
