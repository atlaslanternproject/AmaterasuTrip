// Notti passate in viaggio (correzioni del 16/12, blocco E): un trasporto
// che parte un giorno e arriva in un giorno successivo copre le notti dalla
// partenza al giorno prima dell'arrivo (es. volo notturno Roma-Dubai).
// Quelle notti non sono "senza alloggio".

import 'trip_transport.dart';

/// Nights (as days) spent on an active transport.
Set<DateTime> tripTransportNights(Iterable<TripTransport> transports) {
  final nights = <DateTime>{};
  for (final t in transports) {
    final end = t.arrivalDate;
    if (!t.isActive || end == null) continue;
    final from = DateTime(
      t.departureDate.year,
      t.departureDate.month,
      t.departureDate.day,
    );
    final to = DateTime(end.year, end.month, end.day);
    for (
      var d = from;
      d.isBefore(to);
      d = DateTime(d.year, d.month, d.day + 1)
    ) {
      nights.add(d);
      if (nights.length > 366) break;
    }
  }
  return nights;
}
