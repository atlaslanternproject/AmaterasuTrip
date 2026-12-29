// Giro 20 (punto 35): da una tratta incollata ricava anche la città e il
// fuso degli aeroporti che conosciamo e il giorno di arrivo (lo stesso o
// il dopo, per un volo sotto le 24 ore). Niente chiamate esterne.

import 'package:amaterasutrip/core/time_zones/amaterasu_zone_clock.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport_extras.dart';
import 'trip_airport_zones.dart';
import 'trip_confirmation_parser.dart';

/// Città e fusi degli aeroporti di [leg] che si riconoscono.
TripTransportExtras tripPasteFlightExtras(TripConfirmationLeg leg) {
  final from = tripAirport(leg.from);
  final to = tripAirport(leg.to);
  return TripTransportExtras(
    departureZone: from?.zone,
    departureCity: from?.city,
    arrivalZone: to?.zone,
    arrivalCity: to?.city,
  );
}

/// Il giorno di arrivo di [leg] partito il [day], o null senza orari.
DateTime? tripPasteFlightArrival(TripConfirmationLeg leg, DateTime day) {
  final dep = _minutes(leg.departureTime);
  final arr = _minutes(leg.arrivalTime);
  if (dep == null || arr == null) return null;
  final from = tripAirport(leg.from)?.zone;
  final to = tripAirport(leg.to)?.zone;
  final depShift = from == null ? null : _offset(from, day);
  final arrShift = to == null ? null : _offset(to, day);
  // In UTC when both zones are known, otherwise on the local clocks.
  final depAt = dep - (depShift ?? 0);
  final arrAt = arr - (depShift == null || arrShift == null ? 0 : arrShift);
  final next = arrAt <= depAt;
  return DateTime(day.year, day.month, day.day + (next ? 1 : 0));
}

int? _minutes(String? time) {
  if (time == null) return null;
  final parts = time.split(':');
  return int.parse(parts[0]) * 60 + int.parse(parts[1]);
}

/// The UTC offset of [zone] on [day] in minutes, or null.
int? _offset(String zone, DateTime day) {
  final text = AmaterasuZoneClock.offsetOn(zone, day);
  if (text == null) return null;
  final sign = text.startsWith('-') ? -1 : 1;
  return sign *
      (int.parse(text.substring(1, 3)) * 60 + int.parse(text.substring(4)));
}
