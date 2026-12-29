// Come appare un trasporto nelle viste: titolo (tipo, compagnia, numero),
// percorso, partenza → arrivo con fuso orario, etichette di stato e tipo,
// durata, posti, codice, prenotato su, passeggeri, costo, note e link.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';

import 'package:amaterasutrip/features/trips/sections/editor/trip_section_pickers.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_entry.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_labels.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport_timeline.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport_schedule.dart';
import 'trip_transport_extras_lines.dart';
import 'trip_transport_labels.dart';
import 'package:amaterasutrip/core/format/amaterasu_format.dart';

TripSectionEntry tripTransportEntry(
  BuildContext context,
  TripTransport item,
  String Function(String uid) nameOf, {
  DateTime? now,
  TripTransportLayover? layover,
  bool sharedExpense = false,
}) {
  final l10n = AppLocalizations.of(context)!;
  // Without a city (older transports) the text is the same as before.
  String when(
    DateTime? day,
    String? time,
    String? offset,
    String? city, [
    String? from,
  ]) {
    final text = tripSectionWhen(context, day, time);
    if (offset == null || time == null) return text;
    // Ottavo giro, blocco K: the city, and on arrival "2 ore avanti".
    if (amaterasuPiccoli2Enabled) {
      final gap = TripTransportLabels.gap(from, offset, l10n);
      final place = [?city, ?gap].join(', ');
      return place.isEmpty ? text : '$text ($place)';
    }
    final zone = TripTransportLabels.offset(offset, l10n);
    return '$text (${city == null ? zone : '$city, $zone'})';
  }

  final departure = when(
    item.departureDate,
    item.departureTime,
    item.departureOffset,
    item.extras.departureCity,
  );
  final hasArrival = item.arrivalDate != null || item.arrivalTime != null;
  final arrival = when(
    item.arrivalDate ?? item.departureDate,
    item.arrivalTime,
    item.arrivalOffset,
    item.extras.arrivalCity,
    item.departureOffset,
  );
  final minutes = TripTransportTimeline.durationMinutes(item);
  final cost = TripSectionLabels.cost(
    item.estimatedCostMinorUnits,
    item.estimatedCostCurrency,
    l10n,
  );
  final url = item.bookingUrl;
  return TripSectionEntry(
    id: item.id,
    icon: TripTransportLabels.icon(item.type),
    title: TripTransportLabels.title(item, l10n),
    subtitle: item.route.isEmpty ? null : item.route,
    highlight: hasArrival ? '$departure → $arrival' : departure,
    inactive: !item.isActive,
    chips: [TripSectionLabels.statusChip(item.status, l10n)],
    lines: [
      if (minutes != null && minutes >= 0)
        TripSectionLine(
          Icons.timelapse_rounded,
          l10n.transportDuration(TripTransportLabels.duration(minutes)),
        ),
      if (item.seats case final seats?)
        TripSectionLine(
          (amaterasuRoundedIconsEnabled
              ? Icons.event_seat_rounded
              : Icons.event_seat_outlined),
          l10n.transportSeatsValue(TripTransportLabels.seats(seats)),
        ),
      if (item.bookingCode case final code?)
        TripSectionLine(
          (amaterasuRoundedIconsEnabled
              ? Icons.confirmation_number_rounded
              : Icons.confirmation_number_outlined),
          l10n.sectionsBookingCodeValue(code),
        ),
      if (item.bookedVia case final via?)
        TripSectionLine(
          (amaterasuRoundedIconsEnabled
              ? Icons.storefront_rounded
              : Icons.storefront_outlined),
          amaterasuUnaVoltaEnabled
              ? l10n.sectionsBookedThroughH(via)
              : l10n.transportBookedViaValue(via),
        ),
      if (item.passengerUids.isNotEmpty)
        TripSectionLine(
          (amaterasuRoundedIconsEnabled
              ? Icons.people_rounded
              : Icons.people_outline),
          l10n.transportPassengersValue(
            (amaterasuFormattatoriEnabled
                    ? amaterasuNomiViaggiatori(item.passengerUids.map(nameOf))
                    : item.passengerUids.map(nameOf))
                .join(', '),
          ),
        ),
      if (cost != null)
        TripSectionLine(
          (amaterasuRoundedIconsEnabled
              ? Icons.payments_rounded
              : Icons.payments_outlined),
          cost,
          key: Key('transport-cost-${item.id}'),
          money: (item.estimatedCostMinorUnits!, item.estimatedCostCurrency!),
          moneyText: l10n.sectionsCostEstimated,
        ),
      // Giro 20 (S67): one expense for the outbound and the return.
      if (amaterasuPuntiMinoriEnabled && sharedExpense)
        TripSectionLine(
          Icons.receipt_long_rounded,
          l10n.transportSharedExpense,
          key: Key('transport-shared-expense-${item.id}'),
        ),
      ...tripTransportExtraLines(
        l10n,
        item,
        now: now ?? DateTime.now(),
        layover: layover,
        nameOf: nameOf,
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
      if (url != null) (l10n.transportBookingLink, url),
      ...tripTransportExtraLinks(l10n, item),
      ...TripSectionLabels.usefulLinks(item.usefulLinks, l10n),
    ],
    maps: item.from.maps ?? item.to.maps,
  );
}
