// "Info" di un alloggio (1.86.0, Giro 5): la stessa finestra comune delle
// sezioni (showTripSectionInfo) con i dati importanti dell'alloggio: date
// di check-in e check-out con le notti, indirizzo, stato, codice, note e
// link. Sola lettura, nessun dato dell'alloggio cambiato.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';
import 'package:amaterasutrip/features/trips/itinerary/presentation/trip_itinerary_add_button.dart';
import 'package:amaterasutrip/features/trips/tools/search/trip_search_sources.dart';

import 'package:amaterasutrip/core/appearance/amaterasu_dates.dart';
import 'package:amaterasutrip/core/links/amaterasu_web_link.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_chip.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_entry.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_info.dart';
import 'package:amaterasutrip/features/trips/stays/models/trip_stay.dart';
import 'package:amaterasutrip/features/trips/stays/models/trip_stay_display.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_stay_info_lines.dart';
import 'trip_stay_labels.dart';

/// The Info card of [stay], built like the cards of the new sections.
TripSectionEntry tripStayInfoEntry(
  BuildContext context,
  TripStay stay, {
  List<String> guestNames = const [],
}) {
  final l10n = AppLocalizations.of(context)!;
  String when(DateTime day, String? time) => [
    AmaterasuDates.day(context, day),
    if (time != null) AmaterasuDates.time(context, time),
  ].join(' ');
  return TripSectionEntry(
    id: stay.id,
    icon: TripStayLabels.typeIcon(stay.type),
    title: stay.shownName,
    subtitle: [
      ?stay.address,
      if (stay.address == null) ?stay.city,
      // Lancio 2.0.0: "Kyoto, Giappone" as on the card of before.
      if (stay.address == null && amaterasuModuliAllineatiEnabled)
        ?stay.country,
    ].join(', ').ifEmpty,
    highlight:
        '${l10n.staysCheckIn} ${when(stay.checkInDate, stay.checkInTime)} · '
        '${l10n.staysCheckOut} ${when(stay.checkOutDate, stay.checkOutTime)} · '
        '${l10n.staysNights(stay.nights)}',
    chips: [
      TripSectionChip(
        label: TripStayLabels.status(stay.status, l10n),
        color: TripStayLabels.statusColor(stay.status),
      ),
      if (stay.type != null)
        TripSectionChip(
          label: TripStayLabels.type(stay.type!, l10n),
          color: AmaterasuColors.accentGold,
        ),
    ],
    // Lancio 2.0.0: the short card no longer shows these, so the sheet does.
    lines: amaterasuModuliAllineatiEnabled
        ? [
            ...tripStayInfoLines(stay, l10n, guestNames),
            if (stay.notes case final notes?)
              TripSectionLine(Icons.notes_rounded, notes),
          ]
        : [
            if (stay.confirmationCode case final code?)
              TripSectionLine(
                (amaterasuRoundedIconsEnabled
                    ? Icons.confirmation_number_rounded
                    : Icons.confirmation_number_outlined),
                l10n.staysConfirmationCode(code),
              ),
            if (stay.notes case final notes?)
              TripSectionLine(Icons.notes_rounded, notes),
          ],
    links: [
      if (stay.bookingUrl case final url?) (l10n.staysInfoBooking, url),
      // Settimo giro (P51): the same name as on the card.
      if (stay.propertyUrl case final url?)
        (
          amaterasuModuliAllineatiEnabled ? l10n.staysLinkProperty : stay.name,
          url,
        ),
    ],
    photoPlaceId: stay.googlePlaceId,
    // Giro 11 (D2): Elenco has no buttons, so the sheet has Mappa and
    // Contatta (the same ones as the card).
    maps: amaterasuFiltriRigaEnabled
        ? AmaterasuWebLink.googleMaps(
            name: stay.name,
            placeId: stay.googlePlaceId,
            latitude: stay.latitude,
            longitude: stay.longitude,
          )
        : null,
    phone: amaterasuFiltriRigaEnabled ? stay.phone : null,
    email: amaterasuFiltriRigaEnabled ? stay.email : null,
    website: amaterasuFiltriRigaEnabled ? stay.propertyUrl : null,
  );
}

Future<void> showTripStayInfo(BuildContext context, TripStay stay) =>
    showTripSectionInfo(
      context,
      keyPrefix: 'stay',
      entry: tripStayInfoEntry(context, stay),
      actions: [tripStayItineraryButton(stay).asLabeled()],
    );

/// "Aggiungi all'itinerario" of a stay (1.107.0).
TripItineraryAddButton tripStayItineraryButton(TripStay stay) =>
    TripItineraryAddButton(
      tripId: stay.tripId,
      section: TripSearchSection.stays,
      refId: stay.id,
      buttonKey: Key('stay-quick-itinerary-${stay.id}'),
    );

extension on String {
  String? get ifEmpty => isEmpty ? null : this;
}
