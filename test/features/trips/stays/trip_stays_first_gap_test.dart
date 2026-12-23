// Ottavo giro, blocco D: le date proposte per un nuovo alloggio sono la
// prima serie di notti del viaggio senza alloggio (non la data di oggi).

import 'package:amaterasutrip/features/trips/stays/models/trip_stays_gaps.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/fake_trip_stays.dart';

DateTime d(int day) => DateTime(2027, 4, day);

void main() {
  test('first nights without a stay, then null when all are covered', () {
    // testStay('s1') covers the nights of 12, 13 and 14.
    expect(TripStaysGaps.firstGap([testStay('s1')], d(12), d(18)), (
      d(15),
      d(18),
    ));
    expect(TripStaysGaps.firstGap(const [], d(10), d(13)), (d(10), d(13)));
    expect(TripStaysGaps.firstGap([testStay('s1')], d(12), d(15)), isNull);
  });
}
