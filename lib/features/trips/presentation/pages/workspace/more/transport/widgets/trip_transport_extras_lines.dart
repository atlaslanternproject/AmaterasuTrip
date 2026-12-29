// Righe e link aggiunti alla card di un trasporto: scali scritti (1.75.0)
// con l'ora di arrivo e ripartenza, scalo calcolato, posti
// per passeggero, apertura del check-in online, ora per arrivare in
// aeroporto, noleggio (carburante e franchigia) e "Stato del volo".
// Blocco E: il check-in oltre le 48 ore si legge come data.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_entry.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport_schedule.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport_stop.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport_type.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_transport_labels.dart';

/// When the online check-in opens, in the wall time of the departure.
DateTime? _localOpens(TripTransport item) {
  final time = item.departureTime?.split(':').map(int.tryParse).toList();
  final hours =
      item.extras.checkInHoursBefore ??
      (item.type == TripTransportType.flight
          ? TripTransportSchedule.flightCheckInHours
          : null);
  if (time == null ||
      time.length != 2 ||
      time.contains(null) ||
      hours == null) {
    return null;
  }
  final d = item.departureDate;
  return DateTime(
    d.year,
    d.month,
    d.day,
    time[0]!,
    time[1]!,
  ).subtract(Duration(hours: hours));
}

/// Giro 11 (F5): "Il check-in apre il 10 apr" says it is still closed.
String _opensOn(AppLocalizations l10n, String date) => amaterasuUltimiSeiEnabled
    ? l10n.transportCheckInOpensOnV2(date)
    : l10n.transportCheckInOpensOn(date);

List<TripSectionLine> tripTransportExtraLines(
  AppLocalizations l10n,
  TripTransport item, {
  required DateTime now,
  required TripTransportLayover? layover,
  required String Function(String uid) nameOf,
}) {
  final extras = item.extras;
  final opens = TripTransportSchedule.checkInOpens(item);
  final airport = TripTransportSchedule.airportBy(item);
  final seats = [
    for (final e in extras.seats.entries)
      if (!e.value.isEmpty)
        TripTransportLabels.seats('${nameOf(e.key)} ${e.value.label}'),
  ];
  String stop(TripTransportStop s) => [
    s.name ?? '',
    [s.arrivalTime, s.departureTime].whereType<String>().join('–'),
  ].where((p) => p.isNotEmpty).join(' ');
  return [
    if (extras.stops.isNotEmpty)
      TripSectionLine(
        Icons.more_horiz_rounded,
        l10n.transportStopsValue(extras.stops.map(stop).join(' · ')),
        key: Key('transport-stops-${item.id}'),
      ),
    if (layover != null)
      TripSectionLine(
        Icons.connecting_airports_rounded,
        // Giro 20 (S65): the airport of the stop is written once.
        layover.place == null ||
                (amaterasuPuntiMinoriEnabled &&
                    extras.stops.any((s) => s.name == layover.place))
            ? l10n.transportLayover(
                TripTransportLabels.duration(layover.minutes),
              )
            : l10n.transportLayoverAt(
                TripTransportLabels.duration(layover.minutes),
                layover.place!,
              ),
        key: Key('transport-layover-${item.id}'),
      ),
    if (seats.isNotEmpty)
      TripSectionLine(
        (amaterasuRoundedIconsEnabled
            ? Icons.event_seat_rounded
            : Icons.event_seat_outlined),
        l10n.transportSeatsValue(seats.join(' · ')),
      ),
    if (opens != null && item.isActive)
      TripSectionLine(
        (amaterasuRoundedIconsEnabled
            ? Icons.how_to_reg_rounded
            : Icons.how_to_reg_outlined),
        // Blocco E: oltre le 48 ore la data (ora del luogo di partenza).
        opens.isAfter(now) &&
                amaterasuTripDataV2Enabled &&
                opens.difference(now).inHours >= 48 &&
                _localOpens(item) != null
            ? _opensOn(
                l10n,
                DateFormat(
                  'd MMM, HH:mm',
                  l10n.localeName,
                ).format(_localOpens(item)!),
              )
            : opens.isAfter(now)
            ? l10n.transportCheckInOpensIn(
                TripTransportLabels.duration(opens.difference(now).inMinutes),
              )
            : l10n.transportCheckInOpen,
        key: Key('transport-checkin-${item.id}'),
      ),
    if (airport != null && item.isActive)
      TripSectionLine(
        Icons.flight_takeoff_rounded,
        amaterasuPiccoli210Enabled
            ? l10n.transportAirportBy210(airport)
            : l10n.transportAirportBy(airport),
      ),
    if (extras.fuelPolicy case final fuel?)
      TripSectionLine(
        (amaterasuRoundedIconsEnabled
            ? Icons.local_gas_station_rounded
            : Icons.local_gas_station_outlined),
        l10n.transportFuelValue(fuel),
      ),
    if (extras.deductible case final deductible?)
      TripSectionLine(
        (amaterasuRoundedIconsEnabled
            ? Icons.shield_rounded
            : Icons.shield_outlined),
        l10n.transportDeductibleValue(deductible),
      ),
  ];
}

List<(String, String)> tripTransportExtraLinks(
  AppLocalizations l10n,
  TripTransport item,
) => [
  if (item.extras.checkInUrl case final url?) (l10n.transportCheckInLink, url),
  if (TripTransportSchedule.trackingUrl(item) case final url?)
    (l10n.transportFlightStatus, url),
];
