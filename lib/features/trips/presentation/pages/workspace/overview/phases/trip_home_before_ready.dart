// Prontezza della fase Prima come la tavola TripHome ("3 di 5"): quante
// delle cinque voci sono a posto (alloggi per ogni notte, andata, ritorno,
// valigia completa, budget personale). Solo calcoli sui dati già letti.

import 'package:amaterasutrip/features/trips/models/trip.dart';
import 'trip_home_before_data.dart';

/// The 5 checks of the readiness list.
const int tripHomeReadyTotal = 5;

extension TripHomeBeforeReady on TripHomeBefore {
  int readyCount(Trip trip) {
    final (done, total) = packing;
    return [
      uncoveredNights(trip) == 0,
      hasOutbound(trip),
      hasReturn(trip),
      total > 0 && done == total,
      hasPersonalBudget,
    ].where((ok) => ok).length;
  }
}
