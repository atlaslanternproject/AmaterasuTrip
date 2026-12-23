// Home come la tavola Main: la card "Prossimo viaggio". Dal sesto giro
// (blocco E) è la card comune TripCoverCard, la stessa di "I miei viaggi":
// copertina, fase, nome, date e viaggiatori, giorni mancanti.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/features/trips/models/trip.dart';
import 'package:amaterasutrip/features/trips/presentation/widgets/trip_cover_card.dart';

class HomeNextTrip extends StatelessWidget {
  const HomeNextTrip({super.key, required this.trip, required this.today});

  final Trip trip;
  final DateTime today;

  @override
  Widget build(BuildContext context) => KeyedSubtree(
    key: const Key('home-next-trip'),
    child: TripCoverCard(
      trip: trip,
      today: today,
      daysKey: const Key('home-countdown'),
    ),
  );
}
