// Nome mostrato nelle scadenze della Home del viaggio (sesto giro, blocco
// F): un nome scritto tutto in MAIUSCOLO si legge con le iniziali
// maiuscole. Dal settimo giro la regola sta nel nucleo
// (amaterasuDisplayName), uguale per gli hotel in tutte le pagine.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/format/amaterasu_display_name.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport.dart';

String tripHomeDisplayName(
  String name, {
  bool soften = amaterasuAncoraDaFareEnabled,
}) => amaterasuDisplayName(name, soften: soften);

/// Name of a transport in the trip home: the cities ("Venezia → Tokyo",
/// M21), else the route or the carrier. The same in Prontezza and in
/// Scadenze (giro 20, S4).
String tripHomeLegName(TripTransport t) {
  final cities = [
    t.extras.departureCity ?? t.from.name,
    t.extras.arrivalCity ?? t.to.name,
  ].whereType<String>().join(' → ');
  if (amaterasuPiccoliEnabled && cities.isNotEmpty) return cities;
  return t.route.isNotEmpty ? t.route : (t.carrier ?? '');
}
