// Test del "Vai a" comune (1.119.0): ogni sezione con elenco evidenzia
// (anche alloggi e bucket list, che riceve ?focus=); la checklist apre la
// sua lista; le spese del budget non hanno ancora l'evidenziazione.

import 'package:amaterasutrip/features/trips/tools/search/trip_search_sources.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('which pages highlight and where they open', () {
    for (final s in TripSearchSection.values) {
      expect(
        s.highlights,
        s != TripSearchSection.checklists && s != TripSearchSection.expenses,
        reason: s.name,
      );
    }
    expect(
      TripSearchSection.bucketList.route('t1', 'b 1'),
      '/trips/t1/bucket-list?focus=b%201',
    );
    expect(
      TripSearchSection.stays.route('t1', 's1'),
      '/trips/t1/more/hotels',
    );
  });
}
